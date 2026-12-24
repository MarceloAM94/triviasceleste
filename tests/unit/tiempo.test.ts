import { describe, expect, it } from 'vitest';
import {
  DURACION_RESULTADO_MS,
  RelojSincronizado,
  formatearSegundos,
  msRestantesHasta,
  msRestantesPregunta,
  msRestantesResultado,
} from '../../src/lib/tiempo';

describe('RelojSincronizado', () => {
  it('estima el offset usando la mediana de las muestras', () => {
    const reloj = new RelojSincronizado();
    const local = 1_000_000;
    reloj.sincronizar(new Date(local + 1200).toISOString(), local);
    reloj.sincronizar(new Date(local + 1250).toISOString(), local);
    reloj.sincronizar(new Date(local + 99999).toISOString(), local); // outlier
    expect(reloj.offset).toBe(1250);
    expect(reloj.ahoraMs(local)).toBe(local + 1250);
  });
});

describe('cuentas regresivas sincronizadas', () => {
  const inicio = '2026-12-24T15:00:00.000Z';

  it('descuenta el tiempo transcurrido desde inicio_pregunta_at', () => {
    const ahora = Date.parse('2026-12-24T15:00:07.500Z');
    expect(msRestantesPregunta(inicio, 20, ahora)).toBe(12_500);
    expect(formatearSegundos(msRestantesPregunta(inicio, 20, ahora))).toBe(13);
  });

  it('nunca devuelve valores negativos', () => {
    const ahora = Date.parse('2026-12-24T15:01:00.000Z');
    expect(msRestantesPregunta(inicio, 20, ahora)).toBe(0);
    expect(msRestantesHasta(inicio, ahora)).toBe(0);
  });

  it('RESULTADO dura exactamente 8 s desde resultado_desde_at', () => {
    const ahora = Date.parse('2026-12-24T15:00:03.000Z');
    expect(DURACION_RESULTADO_MS).toBe(8000);
    expect(msRestantesResultado(inicio, ahora)).toBe(5000);
    expect(formatearSegundos(msRestantesResultado(inicio, ahora))).toBe(5);
    expect(msRestantesResultado(inicio, Date.parse('2026-12-24T15:00:08.001Z'))).toBe(0);
  });
});
