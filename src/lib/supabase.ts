import { createClient } from '@supabase/supabase-js';
import type { EstadoSala, Quiz, RespuestaRpc } from './types';

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const anonKey = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined;

let cliente: ReturnType<typeof createClient> | null = null;

export function getSupabase() {
  if (!cliente) {
    if (!url || !anonKey) {
      throw new Error('Faltan VITE_SUPABASE_URL o VITE_SUPABASE_ANON_KEY en .env.local');
    }
    cliente = createClient(url, anonKey, {
      auth: { persistSession: false, autoRefreshToken: false },
    });
  }
  return cliente;
}

export class RpcError extends Error {
  readonly code: string;

  constructor(code: string, message?: string) {
    super(message || code);
    this.name = 'RpcError';
    this.code = code;
  }
}

function extraerCodigo(mensaje: string): string {
  const coincidence = mensaje.match(/^([A-Z_]+)(?::|\s|$)/);
  return coincidence ? coincidence[1] : mensaje;
}

type RpcRespuesta<T> = { data: T | null; error: { message: string } | null };

export async function rpc<T>(nombre: string, args: Record<string, unknown> = {}): Promise<T> {
  // Sin tipos generados de Database, el overload de supabase-js infiere Args = never.
  const cliente = getSupabase() as unknown as {
    rpc: (fn: string, args?: Record<string, unknown>) => Promise<RpcRespuesta<T>>;
  };
  const { data, error } = await cliente.rpc(nombre, args);
  if (error) {
    throw new RpcError(extraerCodigo(error.message), error.message);
  }
  return data as T;
}

export const api = {
  listarQuizzes: () => rpc<Quiz[]>('listar_quizzes'),
  crearSala: (quizId: string) =>
    rpc<{ sala_id: string; codigo: string; admin_token: string; estado: 'LOBBY' }>('crear_sala', {
      p_quiz_id: quizId,
    }),
  obtenerSalaPorCodigo: (codigo: string) =>
    rpc<{ sala_id: string; codigo: string; estado: string; jugadores_count: number }>(
      'obtener_sala_por_codigo',
      { p_codigo: codigo },
    ),
  unirseASala: (codigo: string, apodo: string, pin?: string | null) =>
    rpc<{
      jugador_id: string;
      jugador_token: string;
      sala_id: string;
      codigo: string;
      apodo: string;
      pin: string;
      puntaje_total: number;
      estado: string;
      reclamado: boolean;
    }>('unirse_a_sala', { p_codigo: codigo, p_apodo: apodo, p_pin: pin ?? null }),
  salirDeSala: (salaId: string, jugadorId: string, jugadorToken: string) =>
    rpc<{ eliminado: boolean; jugadores_restantes?: number; estado?: string }>('salir_de_sala', {
      p_sala_id: salaId,
      p_jugador_id: jugadorId,
      p_jugador_token: jugadorToken,
    }),
  iniciarPartida: (salaId: string, adminToken: string) =>
    rpc<EstadoSala>('iniciar_partida', {
      p_sala_id: salaId,
      p_admin_token: adminToken,
    }),
  enviarRespuesta: (
    salaId: string,
    jugadorId: string,
    preguntaId: string,
    opcionIdx: number,
  ) =>
    rpc<RespuestaRpc>('enviar_respuesta', {
      p_sala_id: salaId,
      p_jugador_id: jugadorId,
      p_pregunta_id: preguntaId,
      p_opcion_idx: opcionIdx,
    }),
  obtenerEstado: (salaId: string, jugadorId?: string | null, jugadorToken?: string | null) =>
    rpc<EstadoSala>('obtener_estado', {
      p_sala_id: salaId,
      p_jugador_id: jugadorId ?? null,
      p_jugador_token: jugadorToken ?? null,
    }),
};

/**
 * Suscribe el cliente al canal privado de la sala. Los triggers de la BD emiten
 * `broadcast_changes` con el estado sanitizado en `record.data`.
 */
export function suscribirSala(
  salaId: string,
  onEstado: (estado: EstadoSala) => void,
): () => void {
  const cliente = getSupabase();
  void cliente.realtime.setAuth();

  const canal = cliente
    .channel(`sala:${salaId}`, { config: { private: true } })
    .on('broadcast', { event: 'estado' }, ({ payload }) => {
      const estado = (payload as { record?: { data?: EstadoSala } })?.record?.data;
      if (estado?.sala_id === salaId) onEstado(estado);
    })
    .subscribe();

  return () => {
    void cliente.removeChannel(canal);
  };
}
