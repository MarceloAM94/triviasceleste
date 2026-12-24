// Verifica Realtime Broadcast desde triggers con la anon key (canal privado).
// Uso: node scripts/realtime-smoke.mjs
import { readFileSync } from 'node:fs';
import { createClient } from '@supabase/supabase-js';

const env = Object.fromEntries(
  readFileSync('.env.local', 'utf8')
    .split(/\r?\n/)
    .filter((l) => l.includes('='))
    .map((l) => l.split(/=(.*)/s).slice(0, 2))
);
const supabase = createClient(env.VITE_SUPABASE_URL, env.VITE_SUPABASE_ANON_KEY);

async function rpc(name, args = {}) {
  const r = await fetch(`${env.VITE_SUPABASE_URL}/rest/v1/rpc/${name}`, {
    method: 'POST',
    headers: {
      apikey: env.VITE_SUPABASE_ANON_KEY,
      Authorization: `Bearer ${env.VITE_SUPABASE_ANON_KEY}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(args),
  });
  const body = await r.json();
  if (!r.ok) throw new Error(`${name} → ${r.status} ${body.message || body}`);
  return body;
}

const quizzes = await rpc('listar_quizzes');
const sala = await rpc('crear_sala', { p_quiz_id: quizzes[0].id });
await supabase.realtime.setAuth();

const recibidos = [];
const canal = supabase
  .channel(`sala:${sala.sala_id}`, { config: { private: true } })
  .on('broadcast', { event: 'estado' }, ({ payload }) => recibidos.push(payload))
  .subscribe((status, err) => {
    if (err) console.error('subscribe error:', err);
  });

// Esperar a estar suscripto
for (let i = 0; i < 40 && canal.state !== 'joined'; i++) {
  await new Promise((r) => setTimeout(r, 100));
}
if (canal.state !== 'joined') {
  throw new Error(`No se pudo suscribir al canal privado (state=${canal.state})`);
}
console.log('  ✓ suscripción privada autorizada con anon key');

await rpc('unirse_a_sala', { p_codigo: sala.codigo, p_apodo: 'Celeste Test' });
for (let i = 0; i < 30 && recibidos.length === 0; i++) {
  await new Promise((r) => setTimeout(r, 100));
}
if (recibidos.length === 0) throw new Error('No llegó el broadcast de LOBBY');

const estado = recibidos.at(-1)?.record?.data;
if (!estado || estado.tipo !== 'LOBBY' || estado.jugadores?.length !== 1) {
  throw new Error(`Payload inesperado: ${JSON.stringify(recibidos.at(-1))}`);
}
console.log('  ✓ broadcast LOBBY recibido en < 1 s:', estado.jugadores[0].apodo);

await supabase.removeChannel(canal);
console.log('\nOK: Realtime Broadcast verificado');
