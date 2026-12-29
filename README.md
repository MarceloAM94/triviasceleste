# TriviaSCeleste

Trivia web multijugador en tiempo real, **100% sobre Sporting Cristal**. SPA estática (Vite + React + TypeScript) conectada directamente a **Supabase** (PostgreSQL + Realtime Broadcast), sin servidor propio.

## Reglas del juego

- **Admin (Anfitrión):** crea la sala, muestra código alfanumérico de 6 caracteres sin ambigüedades (sin `0`, `1`, `I`, `O`) + QR, y **solo inicia la partida y proyecta**. No puede saltar preguntas ni finalizar anticipadamente.
- **Jugadores:** ingresan con código + apodo (letras, números y espacios; 2–16 caracteres; único por sala, sin distinguir mayúsculas), máximo **15 jugadores**.
- **Temáticas:** 6 temáticas (`quizzes`) con 25 preguntas cada una (150 en total): Partidos Históricos, Jugadores Memorables, Goles Históricos, Títulos y Campañas, Libertadores / Torneos Internacionales y Adivina el "¿Quién Soy?".
- **Partida:** 10 preguntas por sala elegidas al azar del pool de 25 de la temática (sin repetir dentro de la partida). Si se juega otra partida consecutiva de la misma temática, se priorizan las 15 preguntas que no salieron en la anterior para no repetirlas de inmediato. **20 s** por pregunta; 4 opciones (A–D); una vez respondida, la opción queda bloqueada y se muestra *«Respuesta enviada»*.
- **Puntaje (calculado en BD):** si es correcta, `round(500 + (tiempo_restante / 20) * 500)`; si es incorrecta o no responde, `0`.
- **Cierre de ronda:** al llegar el temporizador a `0` **o** cuando todos responden. `RESULTADO` revela la correcta, el conteo por opción y el ranking acumulado; **avanza automáticamente tras 8 s** (gobernado por la BD).
- **Cierre final:** podio Top 3 + lista separada del resto de participantes con sus puntajes.
- **Reconexión:** `localStorage` en el mismo dispositivo y **PIN de 6 dígitos** para reclamar apodo y puntaje desde otro dispositivo sin duplicar apodos.
- **Salir:** el botón *Salir* del jugador lo elimina de la sala (y del lobby en vivo del Admin) mientras la partida no haya terminado; en `FINAL` se conserva el resultado histórico.
- **Expiración:** salas en `LOBBY` sin iniciar expiran a las 24 h, y también a los **5 min sin jugadores dentro** (se anula el código de ingreso; estado `EXPIRADA`, sin borrar filas). El Admin ve la cuenta regresiva cuando la sala está vacía.
- **Anti-trampas:** todas las tablas bloqueadas para `anon` (solo RPC `SECURITY DEFINER`), `correcta_index` oculto hasta `RESULTADO`, `admin_token` y `pin_hash` guardados hasheados, eventos Realtime emitidos desde triggers con payloads sanitizados a un canal privado `sala:<id>`.

## Puntos de entrada

| Ruta | Descripción |
| --- | --- |
| `/` | Portada (elegir rol) |
| `/admin` | Panel del Anfitrión (proyección) |
| `/jugar` | Ingreso y vista del jugador (`/jugar?codigo=XXXXXX` precarga el código del QR) |

El QR apunta a `/jugar?codigo=XXXXXX` (URL limpia sin `#`) y `vercel.json` reescribe `/jugar` y `/admin` a `index.html`. También se admiten las rutas legacy `#/admin` y `#/jugar`.

## Configuración local

1. Copiar `.env.example` a `.env.local` y completar `VITE_SUPABASE_ANON_KEY` con la clave pública anon del proyecto.
2. Aplicar el esquema y el seed en Supabase (requiere `SUPABASE_DB_PASSWORD` como variable de entorno; el script usa el pooler IPv4):

```powershell
$env:SUPABASE_DB_PASSWORD='...'
node scripts/db.mjs --file supabase/schema.sql
node scripts/db.mjs --file supabase/seed.sql
```

3. Ejecutar la app:

```powershell
& "C:\Program Files\nodejs\npm.cmd" run dev
```

## Pruebas

```powershell
& "C:\Program Files\nodejs\npm.cmd" run test          # unitarias (Vitest)
& "C:\Program Files\nodejs\npm.cmd" run test:db       # RPCs + Realtime contra Supabase
& "C:\Program Files\nodejs\npm.cmd" run test:completo # 10 rondas hasta el podio + fórmula exacta
& "C:\Program Files\nodejs\npm.cmd" run test:e2e      # Playwright (Admin + 2 jugadores)
```

## Despliegue en Vercel

- Framework preset: **Vite**; Build command `npm run build`; Output directory `dist`.
- Variables de entorno: `VITE_SUPABASE_URL` y `VITE_SUPABASE_ANON_KEY`.
- `vercel.json` ya incluye los rewrites de `/jugar` y `/admin` a `index.html`.

## Banco de preguntas

`supabase/seed.sql` se genera a partir de `banco_de_preguntas_y_especificaci_n_de_seeds_triviasceleste.md`: 6 temáticas × 25 preguntas = 150 preguntas.
