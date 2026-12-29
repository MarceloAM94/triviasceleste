-- =============================================================================
-- TriviaSCeleste — Schema de Supabase / PostgreSQL (MVP)
-- Constantes: 20 s por pregunta | Base 500 + Bono 500 | 8 s de RESULTADO
--             máx. 15 jugadores | 10 preguntas por partida (elegidas al azar del
--             pool de 25 de cada temática, con rotación respecto a la partida anterior)
--             | expiración LOBBY 24 h o 5 min sin jugadores dentro (código anulado)
-- Seguridad: tablas bloqueadas para anon/authenticated, acceso solo por RPC
--            SECURITY DEFINER; correcta_index y admin_token nunca legibles.
-- Realtime: Broadcast desde triggers al topic 'sala:<sala_id>' (canal privado).
-- =============================================================================

create extension if not exists pgcrypto;

create schema if not exists app_private;
revoke all on schema app_private from public, anon, authenticated;

do $$
begin
  if not exists (
    select 1 from pg_type
    where typname = 'sala_evento' and typnamespace = 'app_private'::regnamespace
  ) then
    create type app_private.sala_evento as (data jsonb);
  end if;
end $$;

-- -----------------------------------------------------------------------------
-- Tablas
-- -----------------------------------------------------------------------------

create table if not exists public.quizzes (
  id uuid primary key default gen_random_uuid(),
  titulo text not null unique,
  descripcion text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists public.preguntas (
  id uuid primary key default gen_random_uuid(),
  quiz_id uuid not null references public.quizzes(id) on delete cascade,
  orden int not null check (orden > 0),
  enunciado text not null,
  opciones jsonb not null
    check (jsonb_typeof(opciones) = 'array' and jsonb_array_length(opciones) = 4),
  tiempo_seg int not null default 20 check (tiempo_seg between 5 and 60),
  created_at timestamptz not null default now(),
  unique (quiz_id, orden)
);

-- Tabla privada: anon NO tiene SELECT. Solo los RPC/triggers SECURITY DEFINER la leen.
create table if not exists public.preguntas_claves (
  pregunta_id uuid primary key references public.preguntas(id) on delete cascade,
  correcta_index int not null check (correcta_index between 0 and 3)
);

create table if not exists public.salas (
  id uuid primary key default gen_random_uuid(),
  codigo text not null unique
    check (codigo ~ '^[ABCDEFGHJKMNPQRSTUVWXYZ23456789]{6}$'),
  quiz_id uuid not null references public.quizzes(id),
  estado text not null default 'LOBBY'
    check (estado in ('LOBBY', 'PREGUNTA', 'RESULTADO', 'FINAL', 'EXPIRADA')),
  pregunta_actual_idx int not null default 0 check (pregunta_actual_idx >= 0),
  inicio_pregunta_at timestamptz,
  resultado_desde_at timestamptz,
  admin_token_hash text not null,
  creada_at timestamptz not null default now(),
  iniciada_at timestamptz,
  -- Momento desde el que la sala (en LOBBY) está sin jugadores; null si hay alguien.
  vacia_desde_at timestamptz default now()
);

-- Migración idempotente para bases ya creadas (solo se ejecuta una vez)
do $$
begin
  if not exists (
    select 1 from information_schema.columns
    where table_schema = 'public' and table_name = 'salas' and column_name = 'vacia_desde_at'
  ) then
    alter table public.salas add column vacia_desde_at timestamptz default now();
    -- Salas LOBBY existentes: con jugadores → null; vacías → su fecha de creación
    update public.salas s
       set vacia_desde_at = case
         when exists (select 1 from public.jugadores j where j.sala_id = s.id) then null
         else s.creada_at
       end
     where s.estado = 'LOBBY';
  end if;
end $$;

create table if not exists public.jugadores (
  id uuid primary key default gen_random_uuid(),
  sala_id uuid not null references public.salas(id) on delete cascade,
  apodo text not null
    check (char_length(apodo) between 2 and 16
           and apodo ~ '^[A-Za-z0-9 ]+$'
           and btrim(apodo) = apodo
           and apodo !~ '  '),
  apodo_normalizado text not null,
  pin_hash text not null,
  jugador_token uuid not null default gen_random_uuid(),
  puntaje_total int not null default 0 check (puntaje_total >= 0),
  created_at timestamptz not null default now(),
  ultima_conexion_at timestamptz not null default now(),
  unique (sala_id, apodo_normalizado)
);

create table if not exists public.respuestas (
  id uuid primary key default gen_random_uuid(),
  sala_id uuid not null references public.salas(id) on delete cascade,
  jugador_id uuid not null references public.jugadores(id) on delete cascade,
  pregunta_id uuid not null references public.preguntas(id),
  opcion_idx int not null check (opcion_idx between 0 and 3),
  es_correcta boolean not null,
  puntaje_obtenido int not null check (puntaje_obtenido >= 0),
  tiempo_ms int not null check (tiempo_ms >= 0),
  created_at timestamptz not null default now(),
  unique (sala_id, jugador_id, pregunta_id)
);

-- Preguntas elegidas (10) para cada sala al iniciar la partida, en orden de juego.
create table if not exists public.sala_preguntas (
  sala_id uuid not null references public.salas(id) on delete cascade,
  orden int not null check (orden between 0 and 9),
  pregunta_id uuid not null references public.preguntas(id) on delete cascade,
  primary key (sala_id, orden),
  unique (sala_id, pregunta_id)
);

create index if not exists idx_jugadores_sala on public.jugadores (sala_id);
create index if not exists idx_respuestas_sala_pregunta
  on public.respuestas (sala_id, pregunta_id);
create index if not exists idx_preguntas_quiz on public.preguntas (quiz_id, orden);
create index if not exists idx_sala_preguntas_sala on public.sala_preguntas (sala_id);
create index if not exists idx_sala_preguntas_pregunta on public.sala_preguntas (pregunta_id);

-- Migración idempotente: salas antiguas ya iniciadas sin selección guardada.
do $$
declare
  r record;
begin
  for r in
    select s.id, s.quiz_id
      from public.salas s
     where s.estado in ('PREGUNTA', 'RESULTADO', 'FINAL')
       and not exists (
         select 1 from public.sala_preguntas sp where sp.sala_id = s.id
       )
  loop
    insert into public.sala_preguntas (sala_id, orden, pregunta_id)
    select r.id, (row_number() over (order by md5(r.id::text || p.id::text))) - 1, p.id
      from public.preguntas p
     where p.quiz_id = r.quiz_id
     order by md5(r.id::text || p.id::text)
     limit 10;
  end loop;
end $$;

-- -----------------------------------------------------------------------------
-- Helpers privados
-- -----------------------------------------------------------------------------

create or replace function app_private.hash_text(p_texto text)
returns text language sql immutable set search_path = public, extensions, pg_temp as $$
  select encode(digest(p_texto, 'sha256'), 'hex');
$$;

create or replace function app_private.normalizar_apodo(p_apodo text)
returns text language sql immutable set search_path = pg_temp as $$
  select lower(btrim(regexp_replace(p_apodo, '\s+', ' ', 'g')));
$$;

create or replace function app_private.limpiar_apodo(p_apodo text)
returns text language sql immutable set search_path = pg_temp as $$
  select btrim(regexp_replace(p_apodo, '\s+', ' ', 'g'));
$$;

create or replace function app_private.generar_pin()
returns text language plpgsql volatile set search_path = public, extensions, pg_temp as $$
declare
  b bytea := gen_random_bytes(4);
  n bigint;
begin
  n := (get_byte(b, 0)::bigint * 16777216)
     + (get_byte(b, 1)::bigint * 65536)
     + (get_byte(b, 2)::bigint * 256)
     + get_byte(b, 3)::bigint;
  return lpad((n % 1000000)::text, 6, '0');
end;
$$;

create or replace function app_private.generar_codigo()
returns text language plpgsql volatile set search_path = public, extensions, pg_temp as $$
declare
  alfabeto text[] := regexp_split_to_array('ABCDEFGHJKMNPQRSTUVWXYZ23456789', '');
  v_codigo text;
  i int;
begin
  loop
    v_codigo := '';
    for i in 1..6 loop
      v_codigo := v_codigo || alfabeto[1 + floor(random() * array_length(alfabeto, 1))::int];
    end loop;
    exit when not exists (select 1 from public.salas where codigo = v_codigo);
  end loop;
  return v_codigo;
end;
$$;

-- Preguntas elegidas para una sala, en el orden guardado al iniciar la partida.
create or replace function app_private.preguntas_de_sala(p_sala_id uuid)
returns setof public.preguntas
language sql stable set search_path = public, extensions, pg_temp as $$
  select p.*
  from public.sala_preguntas sp
  join public.preguntas p on p.id = sp.pregunta_id
  where sp.sala_id = p_sala_id
  order by sp.orden;
$$;

-- Elige 10 preguntas al azar del pool de 25 de la temática de la sala.
-- Rotación: si hay una partida iniciada anteriormente en la misma temática,
-- primero se usan las 15 preguntas que no salieron en esa partida (así no se
-- repite ninguna pregunta de forma inmediata) y luego se completa al azar.
create or replace function app_private.seleccionar_preguntas_de_sala(p_sala_id uuid)
returns void language plpgsql volatile
set search_path = public, extensions, app_private, pg_temp as $$
declare
  v_quiz_id uuid;
  v_anterior uuid;
begin
  select quiz_id into v_quiz_id from public.salas where id = p_sala_id;
  if v_quiz_id is null then return; end if;

  if exists (select 1 from public.sala_preguntas where sala_id = p_sala_id) then
    return;
  end if;

  select s.id into v_anterior
    from public.salas s
   where s.quiz_id = v_quiz_id
     and s.id <> p_sala_id
     and s.iniciada_at is not null
   order by s.iniciada_at desc
   limit 1;

  with candidatas as (
    select p.id,
           case
             when v_anterior is not null and exists (
               select 1 from public.sala_preguntas sp
                where sp.sala_id = v_anterior
                  and sp.pregunta_id = p.id
             ) then 1
             else 0
           end as prioridad,
           random() as azar
      from public.preguntas p
     where p.quiz_id = v_quiz_id
  ),
  elegidas as (
    select id,
           (row_number() over (order by prioridad, azar)) - 1 as orden
      from candidatas
     order by prioridad, azar
     limit 10
  )
  insert into public.sala_preguntas (sala_id, orden, pregunta_id)
  select p_sala_id, orden::int, id from elegidas;
end;
$$;

-- Una sala en LOBBY expira si supera las 24 h desde su creación o si lleva
-- 5 minutos seguidos sin jugadores (su código de ingreso queda anulado).
create or replace function app_private.expirar_si_corresponde(p_sala_id uuid)
returns void language plpgsql set search_path = public, extensions, pg_temp as $$
begin
  update public.salas
     set estado = 'EXPIRADA'
   where id = p_sala_id
     and estado = 'LOBBY'
     and (
       creada_at + interval '24 hours' < now()
       or (vacia_desde_at is not null and vacia_desde_at + interval '5 minutes' < now())
     );
end;
$$;

-- Barrido global de salas expiradas (lo ejecuta pg_cron cada minuto).
create or replace function public.expirar_salas()
returns int language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  v_count int;
begin
  update public.salas
     set estado = 'EXPIRADA'
   where estado = 'LOBBY'
     and (
       creada_at + interval '24 hours' < now()
       or (vacia_desde_at is not null and vacia_desde_at + interval '5 minutes' < now())
     );
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

-- Emite un evento de Realtime Broadcast (canal privado) con payload sanitizado
create or replace function app_private.emitir(
  p_sala_id uuid, p_evento text, p_datos jsonb
) returns void language plpgsql set search_path = public, extensions, app_private, pg_temp as $$
declare
  v_rec app_private.sala_evento :=
    jsonb_populate_record(null::app_private.sala_evento, jsonb_build_object('data', p_datos));
  v_old app_private.sala_evento :=
    jsonb_populate_record(null::app_private.sala_evento, '{}'::jsonb);
begin
  perform realtime.broadcast_changes(
    'sala:' || p_sala_id::text, p_evento, 'INSERT', 'salas', 'public', v_rec, v_old
  );
end;
$$;

-- Construye el estado público de una sala según su estado actual.
-- Nunca incluye admin_token_hash, pin_hash, jugador_token ni correcta_index
-- salvo cuando estado = 'RESULTADO'.
create or replace function app_private.payload_estado(
  p_sala_id uuid, p_jugador_id uuid default null
) returns jsonb
language plpgsql stable set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_preg public.preguntas;
  v_total int;
  v_respondidos int;
  v_correcta int;
  v_conteo int[];
  v_leaderboard jsonb := '[]'::jsonb;
  v_resp jsonb;
  v_lobby jsonb := '[]'::jsonb;
  v_podio jsonb := '[]'::jsonb;
  v_resto jsonb := '[]'::jsonb;
  v_total_preguntas int;
begin
  select * into s from public.salas where id = p_sala_id;
  if not found then return null; end if;

  select count(*) into v_total from public.jugadores where sala_id = p_sala_id;

  if s.estado in ('PREGUNTA', 'RESULTADO') then
    select * into v_preg
      from app_private.preguntas_de_sala(p_sala_id)
     offset s.pregunta_actual_idx limit 1;
    select count(*) into v_respondidos
      from public.respuestas
     where sala_id = p_sala_id and pregunta_id = v_preg.id;
    select count(*) into v_total_preguntas
      from app_private.preguntas_de_sala(p_sala_id);
  end if;

  if s.estado = 'LOBBY' then
    select coalesce(jsonb_agg(jsonb_build_object(
      'id', j.id, 'apodo', j.apodo, 'puntaje_total', j.puntaje_total
    )), '[]'::jsonb) into v_lobby
    from (select id, apodo, puntaje_total
            from public.jugadores
           where sala_id = p_sala_id
           order by created_at) j;
  end if;

  if s.estado = 'RESULTADO' then
    select correcta_index into v_correcta
      from public.preguntas_claves where pregunta_id = v_preg.id;
    select array_agg(c order by i) into v_conteo
    from (
      select i, count(r.id) as c
        from generate_series(0, 3) i
        left join public.respuestas r
          on r.sala_id = p_sala_id
         and r.pregunta_id = v_preg.id
         and r.opcion_idx = i
       group by i
    ) x;
  end if;

  if s.estado in ('RESULTADO', 'FINAL') then
    select coalesce(jsonb_agg(jsonb_build_object(
      'puesto', j.puesto, 'id', j.id,
      'apodo', j.apodo, 'puntaje_total', j.puntaje_total
    ) order by j.puesto), '[]'::jsonb) into v_leaderboard
    from (
      select id, apodo, puntaje_total,
             row_number() over (order by puntaje_total desc, created_at asc)::int as puesto
        from public.jugadores
       where sala_id = p_sala_id
    ) j;
  end if;

  if s.estado = 'FINAL' then
    select coalesce(jsonb_agg(jsonb_build_object(
      'puesto', j.puesto, 'id', j.id,
      'apodo', j.apodo, 'puntaje_total', j.puntaje_total
    ) order by j.puesto), '[]'::jsonb) into v_podio
    from (
      select id, apodo, puntaje_total,
             row_number() over (order by puntaje_total desc, created_at asc)::int as puesto
        from public.jugadores
       where sala_id = p_sala_id
       order by puntaje_total desc, created_at asc
       limit 3
    ) j;

    select coalesce(jsonb_agg(jsonb_build_object(
      'puesto', j.puesto, 'id', j.id,
      'apodo', j.apodo, 'puntaje_total', j.puntaje_total
    ) order by j.puesto), '[]'::jsonb) into v_resto
    from (
      select id, apodo, puntaje_total,
             row_number() over (order by puntaje_total desc, created_at asc)::int as puesto
        from public.jugadores
       where sala_id = p_sala_id
       order by puntaje_total desc, created_at asc
       offset 3
    ) j;
  end if;

  if p_jugador_id is not null and v_preg.id is not null then
    select jsonb_build_object(
      'opcion_idx', r.opcion_idx,
      'es_correcta', r.es_correcta,
      'puntaje_obtenido', r.puntaje_obtenido
    ) into v_resp
      from public.respuestas r
     where r.sala_id = p_sala_id
       and r.jugador_id = p_jugador_id
       and r.pregunta_id = v_preg.id;
  end if;

  return jsonb_build_object(
    'tipo', s.estado,
    'estado', s.estado,
    'sala_id', s.id,
    'codigo', s.codigo,
    'server_now', now(),
    'max_jugadores', 15,
    'total_jugadores', v_total
  )
  || case when s.estado = 'LOBBY' then jsonb_build_object(
       'jugadores', v_lobby,
       'vacia_desde_at', s.vacia_desde_at
     ) else '{}'::jsonb end
  || case when s.estado in ('PREGUNTA', 'RESULTADO') then jsonb_build_object(
       'pregunta_idx', s.pregunta_actual_idx,
       'total_preguntas', v_total_preguntas,
       'pregunta_id', v_preg.id,
       'enunciado', v_preg.enunciado,
       'opciones', v_preg.opciones,
       'tiempo_seg', v_preg.tiempo_seg,
       'respondidos', v_respondidos
     ) else '{}'::jsonb end
  || case when s.estado = 'PREGUNTA' then jsonb_build_object(
       'inicio_pregunta_at', s.inicio_pregunta_at
     ) else '{}'::jsonb end
  || case when s.estado = 'RESULTADO' then jsonb_build_object(
       'resultado_desde_at', s.resultado_desde_at,
       'correcta_index', v_correcta,
       'conteo_opciones', to_jsonb(v_conteo),
       'leaderboard', v_leaderboard
     ) else '{}'::jsonb end
  || case when s.estado = 'FINAL' then jsonb_build_object(
       'leaderboard', v_leaderboard,
       'podio', v_podio,
       'resto', v_resto
     ) else '{}'::jsonb end
  || case when v_resp is not null then jsonb_build_object('mi_respuesta', v_resp)
     else '{}'::jsonb end;
end;
$$;

-- -----------------------------------------------------------------------------
-- Triggers de notificación (Realtime Broadcast)
-- -----------------------------------------------------------------------------

create or replace function public.on_sala_cambio()
returns trigger language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
begin
  perform app_private.emitir(NEW.id, 'estado', app_private.payload_estado(NEW.id));
  return null;
end;
$$;

drop trigger if exists trg_sala_cambio on public.salas;
create trigger trg_sala_cambio
  after insert or update on public.salas
  for each row execute function public.on_sala_cambio();

create or replace function public.on_jugador_cambio()
returns trigger language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  v_sala_id uuid;
  v_payload jsonb;
begin
  v_sala_id := case when TG_OP = 'DELETE' then OLD.sala_id else NEW.sala_id end;
  v_payload := app_private.payload_estado(v_sala_id);
  if v_payload is not null then
    perform app_private.emitir(v_sala_id, 'estado', v_payload);
  end if;
  return null;
end;
$$;

drop trigger if exists trg_jugador_cambio on public.jugadores;
create trigger trg_jugador_cambio
  after insert or update of puntaje_total or delete on public.jugadores
  for each row execute function public.on_jugador_cambio();

create or replace function public.on_respuesta_insert()
returns trigger language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
begin
  perform app_private.emitir(NEW.sala_id, 'estado', app_private.payload_estado(NEW.sala_id));
  return null;
end;
$$;

drop trigger if exists trg_respuesta_insert on public.respuestas;
create trigger trg_respuesta_insert
  after insert on public.respuestas
  for each row execute function public.on_respuesta_insert();

-- -----------------------------------------------------------------------------
-- RPCs públicos (SECURITY DEFINER)
-- -----------------------------------------------------------------------------

create or replace function public.listar_quizzes()
returns jsonb language sql stable security definer set search_path = public, extensions, pg_temp as $$
  select coalesce(jsonb_agg(jsonb_build_object(
    'id', q.id,
    'titulo', q.titulo,
    'descripcion', q.descripcion,
    'total_preguntas', (select count(*) from public.preguntas p where p.quiz_id = q.id)
  ) order by q.id), '[]'::jsonb)
  from public.quizzes q;
$$;

create or replace function public.crear_sala(p_quiz_id uuid)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  v_codigo text;
  v_token text;
  v_id uuid;
  v_total int;
begin
  select count(*) into v_total from public.preguntas where quiz_id = p_quiz_id;
  if v_total < 10 then
    raise exception 'QUIZ_INSUFICIENTE: se requieren al menos 10 preguntas' using errcode = 'P0001';
  end if;
  v_codigo := app_private.generar_codigo();
  v_token := encode(gen_random_bytes(24), 'hex');
  insert into public.salas (codigo, quiz_id, admin_token_hash)
  values (v_codigo, p_quiz_id, app_private.hash_text(v_token))
  returning id into v_id;
  return jsonb_build_object(
    'sala_id', v_id, 'codigo', v_codigo, 'admin_token', v_token, 'estado', 'LOBBY'
  );
end;
$$;

create or replace function public.obtener_sala_por_codigo(p_codigo text)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_sala_id uuid;
  v_count int;
begin
  select * into s from public.salas where codigo = upper(btrim(p_codigo));
  if not found then raise exception 'SALA_NO_ENCONTRADA' using errcode = 'P0001'; end if;
  v_sala_id := s.id;
  perform app_private.expirar_si_corresponde(v_sala_id);
  select * into s from public.salas where id = v_sala_id;
  if s.estado = 'EXPIRADA' then
    raise exception 'SALA_EXPIRADA' using errcode = 'P0001';
  end if;
  if s.estado = 'FINAL' then
    raise exception 'PARTIDA_FINALIZADA' using errcode = 'P0001';
  end if;
  select count(*) into v_count from public.jugadores where sala_id = s.id;
  return jsonb_build_object(
    'sala_id', s.id, 'codigo', s.codigo, 'estado', s.estado, 'jugadores_count', v_count
  );
end;
$$;

create or replace function public.unirse_a_sala(
  p_codigo text, p_apodo text, p_pin text default null
)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_sala_id uuid;
  v_apodo text := app_private.limpiar_apodo(p_apodo);
  v_norm text := app_private.normalizar_apodo(p_apodo);
  v_pin text;
  v_j public.jugadores;
  v_count int;
begin
  select * into s from public.salas where codigo = upper(btrim(p_codigo)) for update;
  if not found then raise exception 'SALA_NO_ENCONTRADA' using errcode = 'P0001'; end if;
  v_sala_id := s.id;

  perform app_private.expirar_si_corresponde(v_sala_id);
  select * into s from public.salas where id = v_sala_id;
  if s.estado = 'EXPIRADA' then raise exception 'SALA_EXPIRADA' using errcode = 'P0001'; end if;
  if s.estado <> 'LOBBY' then raise exception 'PARTIDA_EN_CURSO' using errcode = 'P0001'; end if;

  if v_norm !~ '^[a-z0-9 ]+$' or char_length(v_norm) not between 2 and 16 then
    raise exception 'APODO_INVALIDO' using errcode = 'P0001';
  end if;

  select * into v_j
    from public.jugadores
   where sala_id = s.id and apodo_normalizado = v_norm
     for update;

  if found then
    if p_pin is null
       or v_j.pin_hash <> app_private.hash_text(s.id::text || ':' || v_norm || ':' || p_pin) then
      raise exception 'APODO_EN_USO' using errcode = 'P0001';
    end if;
    v_pin := p_pin;
    update public.jugadores
       set jugador_token = gen_random_uuid(), ultima_conexion_at = now()
     where id = v_j.id
     returning * into v_j;
  else
    select count(*) into v_count from public.jugadores where sala_id = s.id;
    if v_count >= 15 then raise exception 'SALA_LLENA' using errcode = 'P0001'; end if;
    v_pin := app_private.generar_pin();
    insert into public.jugadores (sala_id, apodo, apodo_normalizado, pin_hash)
    values (
      s.id, v_apodo, v_norm,
      app_private.hash_text(s.id::text || ':' || v_norm || ':' || v_pin)
    )
    returning * into v_j;
  end if;

  -- La sala deja de estar vacía: se cancela la cuenta de 5 minutos
  update public.salas
     set vacia_desde_at = null
   where id = v_sala_id
     and vacia_desde_at is not null;

  return jsonb_build_object(
    'jugador_id', v_j.id,
    'jugador_token', v_j.jugador_token,
    'sala_id', s.id,
    'codigo', s.codigo,
    'apodo', v_j.apodo,
    'pin', v_pin,
    'puntaje_total', v_j.puntaje_total,
    'estado', s.estado,
    'reclamado', (p_pin is not null)
  );
end;
$$;

-- El jugador abandona la sala (botón "Salir"): se elimina de la sala y del
-- lobby en vivo del Admin. Si era el último en una sala en LOBBY, empieza la
-- cuenta de 5 minutos para anular el código. Si la ronda está en PREGUNTA, se
-- re-evalúa el cierre (puede que ya hayan respondido todos los que quedan).
create or replace function public.salir_de_sala(
  p_sala_id uuid,
  p_jugador_id uuid,
  p_jugador_token uuid
)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_j public.jugadores;
  v_quedan int;
begin
  select * into s from public.salas where id = p_sala_id for update;
  if not found then
    return jsonb_build_object('eliminado', false);
  end if;

  select * into v_j
    from public.jugadores
   where id = p_jugador_id
     and sala_id = p_sala_id
     and jugador_token = p_jugador_token
     for update;
  if not found then
    return jsonb_build_object('eliminado', false);
  end if;

  -- En FINAL se conserva el resultado histórico (podio/ranking) en la sala.
  if s.estado in ('FINAL', 'EXPIRADA') then
    return jsonb_build_object('eliminado', false, 'estado', s.estado);
  end if;

  delete from public.jugadores where id = v_j.id;

  select count(*) into v_quedan from public.jugadores where sala_id = p_sala_id;

  if v_quedan = 0 and s.estado = 'LOBBY' then
    update public.salas
       set vacia_desde_at = now()
     where id = p_sala_id;
  end if;

  if s.estado = 'PREGUNTA' then
    perform public.cerrar_ronda(p_sala_id);
  end if;

  return jsonb_build_object(
    'eliminado', true,
    'jugadores_restantes', v_quedan,
    'estado', (select estado from public.salas where id = p_sala_id)
  );
end;
$$;

create or replace function public.iniciar_partida(p_sala_id uuid, p_admin_token text)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_count int;
begin
  select * into s from public.salas where id = p_sala_id for update;
  if not found then raise exception 'SALA_NO_ENCONTRADA' using errcode = 'P0001'; end if;
  if p_admin_token is null
     or s.admin_token_hash <> app_private.hash_text(p_admin_token) then
    raise exception 'TOKEN_INVALIDO' using errcode = 'P0001';
  end if;
  perform app_private.expirar_si_corresponde(s.id);
  select * into s from public.salas where id = p_sala_id;
  if s.estado = 'EXPIRADA' then raise exception 'SALA_EXPIRADA' using errcode = 'P0001'; end if;
  if s.estado <> 'LOBBY' then raise exception 'ESTADO_INVALIDO' using errcode = 'P0001'; end if;

  select count(*) into v_count from public.jugadores where sala_id = s.id;
  if v_count < 1 then raise exception 'SIN_JUGADORES' using errcode = 'P0001'; end if;

  perform app_private.seleccionar_preguntas_de_sala(s.id);

  update public.salas
     set estado = 'PREGUNTA',
         pregunta_actual_idx = 0,
         inicio_pregunta_at = now(),
         resultado_desde_at = null,
         iniciada_at = now(),
         vacia_desde_at = null
   where id = s.id;

  return app_private.payload_estado(s.id);
end;
$$;

create or replace function public.enviar_respuesta(
  p_sala_id uuid,
  p_jugador_id uuid,
  p_pregunta_id uuid,
  p_opcion_idx int
)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_preg public.preguntas;
  v_correcta int;
  v_es_correcta boolean;
  v_tiempo_ms int;
  v_puntos int;
begin
  if p_opcion_idx is null or p_opcion_idx not between 0 and 3 then
    raise exception 'OPCION_INVALIDA' using errcode = 'P0001';
  end if;

  select * into s from public.salas where id = p_sala_id for update;
  if not found then raise exception 'SALA_NO_ENCONTRADA' using errcode = 'P0001'; end if;
  if s.estado <> 'PREGUNTA' then raise exception 'RONDA_CERRADA' using errcode = 'P0001'; end if;

  select * into v_preg
    from app_private.preguntas_de_sala(p_sala_id)
   offset s.pregunta_actual_idx limit 1;
  if v_preg.id is distinct from p_pregunta_id then
    raise exception 'PREGUNTA_INCORRECTA' using errcode = 'P0001';
  end if;

  if not exists (select 1 from public.jugadores where id = p_jugador_id and sala_id = p_sala_id) then
    raise exception 'JUGADOR_NO_EN_SALA' using errcode = 'P0001';
  end if;
  if exists (
    select 1 from public.respuestas
     where sala_id = p_sala_id and jugador_id = p_jugador_id and pregunta_id = p_pregunta_id
  ) then
    raise exception 'YA_RESPONDIO' using errcode = 'P0001';
  end if;

  v_tiempo_ms := greatest(
    0, floor(extract(epoch from (now() - s.inicio_pregunta_at)) * 1000)::int
  );
  if v_tiempo_ms > v_preg.tiempo_seg * 1000 then
    raise exception 'TIEMPO_AGOTADO' using errcode = 'P0001';
  end if;

  select correcta_index into v_correcta
    from public.preguntas_claves where pregunta_id = v_preg.id;
  v_es_correcta := (p_opcion_idx = v_correcta);

  if v_es_correcta then
    v_puntos := round(
      500 + ((v_preg.tiempo_seg * 1000 - v_tiempo_ms)::numeric
             / (v_preg.tiempo_seg * 1000)) * 500
    )::int;
  else
    v_puntos := 0;
  end if;

  insert into public.respuestas (
    sala_id, jugador_id, pregunta_id, opcion_idx,
    es_correcta, puntaje_obtenido, tiempo_ms
  ) values (
    p_sala_id, p_jugador_id, p_pregunta_id, p_opcion_idx,
    v_es_correcta, v_puntos, v_tiempo_ms
  );

  update public.jugadores
     set puntaje_total = puntaje_total + v_puntos
   where id = p_jugador_id;

  perform public.cerrar_ronda(p_sala_id);

  return jsonb_build_object(
    'es_correcta', v_es_correcta,
    'puntaje_obtenido', v_puntos,
    'tiempo_ms', v_tiempo_ms,
    'estado', (select estado from public.salas where id = p_sala_id)
  );
end;
$$;

create or replace function public.cerrar_ronda(p_sala_id uuid)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_preg public.preguntas;
  v_vencio boolean;
  v_todos boolean;
begin
  select * into s from public.salas where id = p_sala_id for update;
  if not found then raise exception 'SALA_NO_ENCONTRADA' using errcode = 'P0001'; end if;
  if s.estado <> 'PREGUNTA' then
    return app_private.payload_estado(p_sala_id);
  end if;

  select * into v_preg
    from app_private.preguntas_de_sala(p_sala_id)
   offset s.pregunta_actual_idx limit 1;

  v_vencio := now() >= s.inicio_pregunta_at + make_interval(secs => v_preg.tiempo_seg);

  select not exists (
    select 1 from public.jugadores j
     where j.sala_id = p_sala_id
       and not exists (
         select 1 from public.respuestas r
          where r.sala_id = p_sala_id
            and r.jugador_id = j.id
            and r.pregunta_id = v_preg.id
       )
  ) into v_todos;

  if v_vencio or v_todos then
    update public.salas
       set estado = 'RESULTADO', resultado_desde_at = now()
     where id = p_sala_id;
  end if;

  return app_private.payload_estado(p_sala_id);
end;
$$;

create or replace function public.avanzar_ronda(p_sala_id uuid)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_preg public.preguntas;
  v_total int;
begin
  select * into s from public.salas where id = p_sala_id for update;
  if not found then raise exception 'SALA_NO_ENCONTRADA' using errcode = 'P0001'; end if;

  if s.estado = 'PREGUNTA' then
    select * into v_preg
      from app_private.preguntas_de_sala(p_sala_id)
     offset s.pregunta_actual_idx limit 1;
    if now() >= s.inicio_pregunta_at + make_interval(secs => v_preg.tiempo_seg) then
      update public.salas
         set estado = 'RESULTADO', resultado_desde_at = now()
       where id = p_sala_id;
    end if;
    return app_private.payload_estado(p_sala_id);
  end if;

  if s.estado <> 'RESULTADO' then
    return app_private.payload_estado(p_sala_id);
  end if;
  if s.resultado_desde_at is null
     or now() < s.resultado_desde_at + interval '8 seconds' then
    return app_private.payload_estado(p_sala_id);
  end if;

  v_total := (select count(*) from app_private.preguntas_de_sala(p_sala_id));

  if s.pregunta_actual_idx + 1 < v_total then
    update public.salas
       set estado = 'PREGUNTA',
           pregunta_actual_idx = pregunta_actual_idx + 1,
           inicio_pregunta_at = now(),
           resultado_desde_at = null
     where id = p_sala_id;
  else
    update public.salas
       set estado = 'FINAL',
           inicio_pregunta_at = null,
           resultado_desde_at = null
     where id = p_sala_id;
  end if;

  return app_private.payload_estado(p_sala_id);
end;
$$;

-- Estado inicial / reconexión: además empuja el flujo si pasó el tiempo sin clientes
create or replace function public.obtener_estado(
  p_sala_id uuid,
  p_jugador_id uuid default null,
  p_jugador_token uuid default null
)
returns jsonb language plpgsql security definer
set search_path = public, extensions, app_private, pg_temp as $$
declare
  s public.salas;
  v_preg public.preguntas;
begin
  select * into s from public.salas where id = p_sala_id for update;
  if not found then raise exception 'SALA_NO_ENCONTRADA' using errcode = 'P0001'; end if;

  perform app_private.expirar_si_corresponde(p_sala_id);
  select * into s from public.salas where id = p_sala_id;

  if s.estado = 'PREGUNTA' then
    select * into v_preg
      from app_private.preguntas_de_sala(p_sala_id)
     offset s.pregunta_actual_idx limit 1;
    if s.inicio_pregunta_at is not null
       and now() >= s.inicio_pregunta_at + make_interval(secs => v_preg.tiempo_seg) then
      perform public.cerrar_ronda(p_sala_id);
    end if;
  elsif s.estado = 'RESULTADO'
        and s.resultado_desde_at is not null
        and now() >= s.resultado_desde_at + interval '8 seconds' then
    perform public.avanzar_ronda(p_sala_id);
  end if;

  if s.estado <> 'EXPIRADA' and p_jugador_id is not null and p_jugador_token is not null then
    update public.jugadores
       set ultima_conexion_at = now()
     where id = p_jugador_id
       and sala_id = p_sala_id
       and jugador_token = p_jugador_token;
  end if;

  return app_private.payload_estado(p_sala_id, p_jugador_id);
end;
$$;

-- -----------------------------------------------------------------------------
-- RLS, permisos y autorización de Realtime
-- -----------------------------------------------------------------------------

alter table public.quizzes enable row level security;
alter table public.preguntas enable row level security;
alter table public.preguntas_claves enable row level security;
alter table public.salas enable row level security;
alter table public.jugadores enable row level security;
alter table public.respuestas enable row level security;
alter table public.sala_preguntas enable row level security;

revoke all on all tables in schema public from public, anon, authenticated;
revoke all on all sequences in schema public from public, anon, authenticated;
revoke all on all functions in schema public from public, anon, authenticated;

grant usage on schema public to anon, authenticated;
grant execute on function public.listar_quizzes() to anon, authenticated;
grant execute on function public.crear_sala(uuid) to anon, authenticated;
grant execute on function public.obtener_sala_por_codigo(text) to anon, authenticated;
grant execute on function public.unirse_a_sala(text, text, text) to anon, authenticated;
grant execute on function public.salir_de_sala(uuid, uuid, uuid) to anon, authenticated;
grant execute on function public.iniciar_partida(uuid, text) to anon, authenticated;
grant execute on function public.enviar_respuesta(uuid, uuid, uuid, int) to anon, authenticated;
grant execute on function public.cerrar_ronda(uuid) to anon, authenticated;
grant execute on function public.avanzar_ronda(uuid) to anon, authenticated;
grant execute on function public.obtener_estado(uuid, uuid, uuid) to anon, authenticated;

-- Los clientes usan canales privados ('sala:<id>') con la anon key
drop policy if exists "Anon puede escuchar salas" on realtime.messages;
create policy "Anon puede escuchar salas"
  on realtime.messages
  for select
  to anon
  using (
    extension = 'broadcast'
    and (select realtime.topic()) like 'sala:%'
  );

-- Barrido automático cada minuto si la extensión pg_cron está instalada.
-- Si no está, la expiración se aplica igualmente en cada RPC que toca la sala.
do $$
begin
  if exists (select 1 from pg_extension where extname = 'pg_cron') then
    perform cron.schedule(
      'triviasceleste-expirar-salas',
      '* * * * *',
      'select public.expirar_salas();'
    );
  end if;
end $$;
