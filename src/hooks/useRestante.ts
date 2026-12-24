import { useEffect, useRef, useState } from 'react';

export function useRestante(calcular: () => number, intervaloMs = 100): number {
  const calcularRef = useRef(calcular);
  calcularRef.current = calcular;
  const [ms, setMs] = useState(() => calcular());

  useEffect(() => {
    setMs(calcularRef.current());
    const id = window.setInterval(() => setMs(calcularRef.current()), intervaloMs);
    return () => window.clearInterval(id);
  }, [intervaloMs]);

  return ms;
}
