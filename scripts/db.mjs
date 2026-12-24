// Ejecuta SQL contra el proyecto Supabase usando el pooler IPv4.
// La password se pasa por variable de entorno SUPABASE_DB_PASSWORD (nunca se guarda en el repo).
import { readFileSync } from 'node:fs';
import pg from 'pg';

const password = process.env.SUPABASE_DB_PASSWORD;
if (!password) {
  console.error('Falta SUPABASE_DB_PASSWORD en el entorno');
  process.exit(1);
}

const client = new pg.Client({
  host: process.env.SUPABASE_DB_HOST || 'aws-1-us-west-2.pooler.supabase.com',
  port: Number(process.env.SUPABASE_DB_PORT || 5432),
  user: process.env.SUPABASE_DB_USER || 'postgres.hghuzrgaetpbrdmhgoez',
  password,
  database: 'postgres',
  ssl: { rejectUnauthorized: false },
});

let sql = '';
const fileIdx = process.argv.indexOf('--file');
const sqlIdx = process.argv.indexOf('--sql');
if (fileIdx !== -1) {
  sql = readFileSync(process.argv[fileIdx + 1], 'utf8');
} else if (sqlIdx !== -1) {
  sql = process.argv[sqlIdx + 1];
} else {
  sql = readFileSync(0, 'utf8');
}

await client.connect();
try {
  const result = await client.query(sql);
  const results = Array.isArray(result) ? result : [result];
  for (const r of results) {
    if (r.rows?.length) console.table(r.rows);
    if (r.command && !r.rows?.length) console.log(`${r.command} ${r.rowCount ?? ''}`);
  }
} finally {
  await client.end();
}
