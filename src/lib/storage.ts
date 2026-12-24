import type { SesionAdmin, SesionJugador } from './types';

const CLAVE_ADMIN = 'triviasceleste:admin:v1';
const CLAVE_JUGADOR = 'triviasceleste:jugador:v1';

function leer<T>(clave: string): T | null {
  try {
    const crudo = localStorage.getItem(clave);
    if (!crudo) return null;
    return JSON.parse(crudo) as T;
  } catch {
    localStorage.removeItem(clave);
    return null;
  }
}

function guardar<T>(clave: string, valor: T | null): void {
  try {
    if (valor === null) localStorage.removeItem(clave);
    else localStorage.setItem(clave, JSON.stringify(valor));
  } catch {
    // modo privado o almacenamiento lleno: se continúa sin persistencia
  }
}

export const storage = {
  admin: () => leer<SesionAdmin>(CLAVE_ADMIN),
  guardarAdmin: (sesion: SesionAdmin | null) => guardar(CLAVE_ADMIN, sesion),
  jugador: () => leer<SesionJugador>(CLAVE_JUGADOR),
  guardarJugador: (sesion: SesionJugador | null) => guardar(CLAVE_JUGADOR, sesion),
};
