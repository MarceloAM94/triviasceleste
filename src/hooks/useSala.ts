import { useCallback, useEffect, useRef, useState } from 'react';
import { api, suscribirSala } from '../lib/supabase';
import { reloj } from '../lib/tiempo';
import { codigoError, mensajeError } from '../lib/errores';
import type { EstadoSala } from '../lib/types';

interface Opciones {
  jugadorId?: string | null;
  jugadorToken?: string | null;
  intervaloMs?: number;
}

export function useSala(salaId: string | null, opciones: Opciones = {}) {
  const { jugadorId = null, jugadorToken = null, intervaloMs = 2500 } = opciones;
  const [estado, setEstado] = useState<EstadoSala | null>(null);
  const [cargando, setCargando] = useState(Boolean(salaId));
  const [error, setError] = useState<string | null>(null);
  const [errorCodigo, setErrorCodigo] = useState<string | null>(null);
  const estadoRef = useRef<EstadoSala | null>(null);
  estadoRef.current = estado;

  const aplicar = useCallback((siguiente: EstadoSala) => {
    reloj.sincronizar(siguiente.server_now);
    const anterior = estadoRef.current;
    // El broadcast no incluye mi_respuesta (es por jugador); se preserva la respuesta
    // local mientras se mantenga la misma pregunta.
    const miRespuesta =
      siguiente.mi_respuesta ??
      (anterior?.mi_respuesta && anterior.pregunta_id === siguiente.pregunta_id
        ? anterior.mi_respuesta
        : undefined);
    setEstado({ ...siguiente, ...(miRespuesta ? { mi_respuesta: miRespuesta } : {}) });
    setError(null);
    setErrorCodigo(null);
  }, []);

  const recargar = useCallback(async () => {
    if (!salaId) return;
    try {
      const siguiente = await api.obtenerEstado(salaId, jugadorId, jugadorToken);
      aplicar(siguiente);
    } catch (e) {
      const codigo = codigoError(e);
      if (codigo === 'SALA_NO_ENCONTRADA' || codigo === 'SALA_EXPIRADA') {
        setError(mensajeError(e));
        setErrorCodigo(codigo);
      }
    } finally {
      setCargando(false);
    }
  }, [salaId, jugadorId, jugadorToken, aplicar]);

  useEffect(() => {
    if (!salaId) {
      setEstado(null);
      setCargando(false);
      setError(null);
      setErrorCodigo(null);
      return;
    }
    setCargando(true);
    void recargar();

    const desuscribir = suscribirSala(salaId, aplicar);
    const timer = window.setInterval(() => void recargar(), intervaloMs);
    const alVolver = () => {
      if (document.visibilityState === 'visible') void recargar();
    };
    document.addEventListener('visibilitychange', alVolver);

    return () => {
      desuscribir();
      window.clearInterval(timer);
      document.removeEventListener('visibilitychange', alVolver);
    };
  }, [salaId, jugadorId, jugadorToken, intervaloMs, recargar, aplicar]);

  return { estado, cargando, error, errorCodigo, recargar, setEstado, aplicar };
}
