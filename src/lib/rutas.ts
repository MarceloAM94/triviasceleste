export type Ruta = 'inicio' | 'admin' | 'jugar';

/** Acepta rutas limpias (/jugar?codigo=...) y rutas por hash (#/jugar?codigo=...). */
export function leerRuta(): Ruta {
  const path = window.location.pathname.replace(/\/+$/, '');
  if (path === '/admin' || path === '/jugar') return path.slice(1) as Ruta;

  const hash = window.location.hash.replace(/^#\/?/, '').split('?')[0];
  if (hash === 'admin' || hash === 'jugar') return hash;
  return 'inicio';
}

export function codigoDeLink(): string {
  const consulta = window.location.search || (window.location.hash.split('?')[1] ?? '');
  const codigo = new URLSearchParams(consulta).get('codigo') ?? '';
  return codigo.toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 6);
}

/** URL sin fragmento '#' para que cualquier lector de QR abra la app directamente. */
export function linkUnion(codigo: string): string {
  return `${window.location.origin}/jugar?codigo=${codigo}`;
}
