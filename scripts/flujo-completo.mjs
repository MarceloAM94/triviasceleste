// Prueba de integración completa: 10 preguntas hasta FINAL, podio Top 3 + resto
// y verificación exacta de la fórmula de puntaje. Usa solo la anon key.
// Uso: node scripts/flujo-completo.mjs
import { readFileSync } from 'node:fs';

const env = Object.fromEntries(
  readFileSync('.env.local', 'utf8')
    .split(/\r?\n/)
    .filter((l) => l.includes('='))
    .map((l) => l.split(/=(.*)/s).slice(0, 2)),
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

const quizzes = await rpc('listar_quizzes');
const sala = await rpc('crear_sala', { p_quiz_id: quizzes[0].id });
const nombres = ['Jorge Soto', 'Alberto Gallardo', 'Roberto Palacios', 'Cristal 1955'];
const jugadores = [];
for (const apodo of nombres) {
  jugadores.push(await rpc('unirse_a_sala', { p_codigo: sala.codigo, p_apodo: apodo }));
}

let estado = await rpc('iniciar_partida', {
  p_sala_id: sala.sala_id,
  p_admin_token: sala.admin_token,
});
assert(estado.estado === 'PREGUNTA' && estado.total_preguntas === 10, 'partida iniciada con 10 preguntas');

let rondas = 0;
let correctasVerificadas = 0;

while (estado.estado !== 'FINAL' && rondas < 10) {
  rondas++;
  assert(estado.estado === 'PREGUNTA', `ronda ${rondas}: PREGUNTA`);

  // Respuestas variadas (al menos una correcta cuando se revela la clave en RESULTADO)
  for (const j of jugadores) {
    const opcion = (rondas + jugadores.indexOf(j)) % 4;
    const res = await rpc('enviar_respuesta', {
      p_sala_id: sala.sala_id,
      p_jugador_id: j.jugador_id,
      p_pregunta_id: estado.pregunta_id,
      p_opcion_idx: opcion,
    });
    if (res.es_correcta) {
      const esperado = Math.round(500 + ((20000 - res.tiempo_ms) / 20000) * 500);
      assert(res.puntaje_obtenido === esperado, `fórmula exacta: ${res.puntaje_obtenido} pts (t=${res.tiempo_ms} ms)`);
      correctasVerificadas++;
    }
  }

  estado = await rpc('obtener_estado', { p_sala_id: sala.sala_id });
  assert(estado.estado === 'RESULTADO', `ronda ${rondas}: cierre automático a RESULTADO`);

  // Esperar los 8 s de RESULTADO y avanzar (la BD gobierna el avance)
  const antesDeTiempo = await rpc('avanzar_ronda', { p_sala_id: sala.sala_id });
  assert(antesDeTiempo.estado === 'RESULTADO', `ronda ${rondas}: no avanza antes de los 8 s`);
  const offsetServidor = Date.parse(estado.server_now) - Date.now();
  const espera =
    Math.max(0, Date.parse(estado.resultado_desde_at) + 8000 - (Date.now() + offsetServidor)) +
    300;
  await new Promise((r) => setTimeout(r, espera));
  for (let intento = 0; intento < 20; intento++) {
    estado = await rpc('avanzar_ronda', { p_sala_id: sala.sala_id });
    if (estado.estado !== 'RESULTADO') break;
    await new Promise((r) => setTimeout(r, 150));
  }
}

assert(estado.estado === 'FINAL', 'avanza automáticamente a FINAL tras la última pregunta');
assert(estado.podio?.length === 3, 'podio con exactamente 3 jugadores');
assert(estado.resto?.length === 1, 'lista separada del resto con 1 jugador');
assert(
  estado.podio[0].puntaje_total >= estado.podio[1].puntaje_total &&
    estado.podio[1].puntaje_total >= estado.podio[2].puntaje_total &&
    estado.podio[2].puntaje_total >= estado.resto[0].puntaje_total,
  'podio ordenado de mayor a menor puntaje',
);
assert(correctasVerificadas > 0, `fórmula verificada en ${correctasVerificadas} respuestas correctas`);

console.log('\nOK: flujo completo hasta el podio verificado');
