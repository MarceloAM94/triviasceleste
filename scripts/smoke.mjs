// Verificación de extremo a extremo de los RPCs con la anon key (sin service_role).
// Uso: node scripts/smoke.mjs
import { readFileSync } from 'node:fs';

const env = Object.fromEntries(
  readFileSync('.env.local', 'utf8')
    .split(/\r?\n/)
    .filter((l) => l.includes('='))
    .map((l) => l.split(/=(.*)/s).slice(0, 2))
);
const URL_BASE = env.VITE_SUPABASE_URL;
const ANON = env.VITE_SUPABASE_ANON_KEY;

async function rpc(name, args = {}) {
  const r = await fetch(`${URL_BASE}/rest/v1/rpc/${name}`, {
    method: 'POST',
    headers: {
      apikey: ANON,
      Authorization: `Bearer ${ANON}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(args),
  });
  const body = await r.json();
  if (!r.ok) throw new Error(`${name} → ${r.status} ${body.message || body}`);
  return body;
}

function assert(cond, msg) {
  if (!cond) throw new Error(`ASSERT: ${msg}`);
  console.log('  ✓', msg);
}

console.log('1) listar_quizzes');
const quizzes = await rpc('listar_quizzes');
assert(quizzes.length === 1 && quizzes[0].total_preguntas === 25, '1 quiz con 25 preguntas');

console.log('2) crear_sala');
const sala = await rpc('crear_sala', { p_quiz_id: quizzes[0].id });
assert(/^[ABCDEFGHJKMNPQRSTUVWXYZ23456789]{6}$/.test(sala.codigo), `código válido ${sala.codigo}`);
assert(sala.admin_token?.length === 48, 'admin_token de 48 caracteres');

console.log('3) anon NO puede leer tablas directamente');
for (const tabla of ['preguntas_claves', 'jugadores', 'salas', 'respuestas']) {
  const r = await fetch(`${URL_BASE}/rest/v1/${tabla}?select=*&limit=1`, {
    headers: { apikey: ANON, Authorization: `Bearer ${ANON}` },
  });
  assert(r.status === 401 || r.status === 403, `${tabla} bloqueada (${r.status})`);
}

console.log('4) unirse_a_sala');
const j1 = await rpc('unirse_a_sala', { p_codigo: sala.codigo, p_apodo: 'Jorge Soto' });
assert(/^\d{6}$/.test(j1.pin), `PIN de 6 dígitos ${j1.pin}`);
const j2 = await rpc('unirse_a_sala', { p_codigo: sala.codigo, p_apodo: 'Cristal 1955' });
assert(j1.jugador_id !== j2.jugador_id, 'dos jugadores distintos');

console.log('5) apodo duplicado case-insensitive y reclamo con PIN');
let err;
try {
  await rpc('unirse_a_sala', { p_codigo: sala.codigo, p_apodo: '  jorge   soto  ' });
} catch (e) {
  err = e;
}
assert(err?.message?.includes('APODO_EN_USO'), 'rechaza apodo repetido sin PIN');
const reclamo = await rpc('unirse_a_sala', {
  p_codigo: sala.codigo, p_apodo: 'JORGE SOTO', p_pin: j1.pin,
});
assert(reclamo.jugador_id === j1.jugador_id && reclamo.reclamado, 'reclama identidad con PIN');

console.log('6) iniciar_partida');
try {
  await rpc('iniciar_partida', { p_sala_id: sala.sala_id, p_admin_token: 'invalido' });
  throw new Error('debió fallar');
} catch (e) {
  assert(e.message.includes('TOKEN_INVALIDO'), 'rechaza token inválido');
}
const inicio = await rpc('iniciar_partida', {
  p_sala_id: sala.sala_id, p_admin_token: sala.admin_token,
});
assert(inicio.estado === 'PREGUNTA', 'estado PREGUNTA');
assert(inicio.correcta_index === undefined, 'NO expone correcta_index durante PREGUNTA');
assert(inicio.total_preguntas === 10, '10 preguntas en la partida');
assert(!JSON.stringify(inicio).includes(sala.admin_token), 'NO expone admin_token');

console.log('7) enviar_respuesta y cierre automático por todos respondieron');
const r1 = await rpc('enviar_respuesta', {
  p_sala_id: sala.sala_id,
  p_jugador_id: j1.jugador_id,
  p_pregunta_id: inicio.pregunta_id,
  p_opcion_idx: 0,
});
assert(r1.tiempo_ms >= 0 && r1.puntaje_obtenido >= 0, `respuesta 1 registrada (${r1.puntaje_obtenido} pts)`);
const estadoIntermedio = await rpc('obtener_estado', { p_sala_id: sala.sala_id });
assert(estadoIntermedio.estado === 'PREGUNTA' && estadoIntermedio.respondidos === 1, 'sigue en PREGUNTA con 1/2 respondidos');

const r2 = await rpc('enviar_respuesta', {
  p_sala_id: sala.sala_id,
  p_jugador_id: j2.jugador_id,
  p_pregunta_id: inicio.pregunta_id,
  p_opcion_idx: 1,
});
void r2;
const resultado = await rpc('obtener_estado', { p_sala_id: sala.sala_id });
assert(resultado.estado === 'RESULTADO', 'cierra automáticamente al responder todos');
assert(typeof resultado.correcta_index === 'number', 'revela correcta_index en RESULTADO');
assert(resultado.leaderboard?.length === 2, 'leaderboard con 2 jugadores');
assert(resultado.conteo_opciones?.length === 4, 'conteo de las 4 opciones');

console.log('8) avance automático tras 8 s');
const antes = await rpc('avanzar_ronda', { p_sala_id: sala.sala_id });
assert(antes.estado === 'RESULTADO', 'no avanza antes de los 8 s');
await new Promise((r) => setTimeout(r, 8200));
const despues = await rpc('avanzar_ronda', { p_sala_id: sala.sala_id });
assert(despues.estado === 'PREGUNTA' && despues.pregunta_idx === 1, 'avanza a la pregunta 2');

console.log('9) expiración de salas LOBBY a las 24 h');
const salaVieja = await rpc('crear_sala', { p_quiz_id: quizzes[0].id });
try {
  await rpc('obtener_sala_por_codigo', { p_codigo: salaVieja.codigo });
  console.log('  (sala nueva no expirada)');
} catch (e) {
  throw new Error(`sala nueva no debería expirar: ${e.message}`);
}
console.log('  → para probar expiración, ejecutar en DB:');
console.log(`    update public.salas set creada_at = now() - interval '25 hours' where codigo = '${salaVieja.codigo}';`);
console.log(`    select public.obtener_sala_por_codigo('${salaVieja.codigo}');`);

console.log('\nOK: verificación completa');
