export const DURACION_RESULTADO_MS = 8000;

/** Diferencia estimada (reloj del servidor - reloj local) en ms. */
export class RelojSincronizado {
  private muestras: number[] = [];
  private offsetMs = 0;

  sincronizar(serverNowIso: string, localNowMs = Date.now()): void {
    const muestra = Date.parse(serverNowIso) - localNowMs;
    if (!Number.isFinite(muestra)) return;
    this.muestras = [...this.muestras, muestra].slice(-5);
    const ordenadas = [...this.muestras].sort((a, b) => a - b);
    this.offsetMs = ordenadas[Math.floor(ordenadas.length / 2)];
  }

  ahoraMs(localNowMs = Date.now()): number {
    return localNowMs + this.offsetMs;
  }

  get offset(): number {
    return this.offsetMs;
  }
}

export const reloj = new RelojSincronizado();

export function msRestantesHasta(hastaIso: string, ahoraServidorMs: number): number {
  return Math.max(0, Date.parse(hastaIso) - ahoraServidorMs);
}

export function msRestantesPregunta(
  inicioIso: string,
  tiempoSeg: number,
  ahoraServidorMs: number,
): number {
  return Math.max(0, Date.parse(inicioIso) + tiempoSeg * 1000 - ahoraServidorMs);
}

export function msRestantesResultado(
  resultadoDesdeIso: string,
  ahoraServidorMs: number,
): number {
  return msRestantesHasta(
    new Date(Date.parse(resultadoDesdeIso) + DURACION_RESULTADO_MS).toISOString(),
    ahoraServidorMs,
  );
}

export function formatearSegundos(ms: number): number {
  return Math.ceil(ms / 1000);
}
