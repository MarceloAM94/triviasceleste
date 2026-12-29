export type EstadoTipo = 'LOBBY' | 'PREGUNTA' | 'RESULTADO' | 'FINAL' | 'EXPIRADA';

export interface JugadorPublico {
  id: string;
  apodo: string;
  puntaje_total: number;
  puesto?: number;
}

export interface MiRespuesta {
  opcion_idx: number;
  es_correcta: boolean;
  puntaje_obtenido: number;
}

export interface EstadoSala {
  tipo: EstadoTipo;
  estado: EstadoTipo;
  sala_id: string;
  codigo: string;
  server_now: string;
  max_jugadores: number;
  total_jugadores: number;
  jugadores?: JugadorPublico[];
  vacia_desde_at?: string | null;
  pregunta_idx?: number;
  total_preguntas?: number;
  pregunta_id?: string;
  enunciado?: string;
  opciones?: string[];
  tiempo_seg?: number;
  inicio_pregunta_at?: string;
  resultado_desde_at?: string;
  respondidos?: number;
  correcta_index?: number;
  conteo_opciones?: number[];
  leaderboard?: JugadorPublico[];
  podio?: JugadorPublico[];
  resto?: JugadorPublico[];
  mi_respuesta?: MiRespuesta;
}

export interface Quiz {
  id: string;
  titulo: string;
  descripcion: string;
  total_preguntas: number;
}

export interface SesionAdmin {
  sala_id: string;
  codigo: string;
  admin_token: string;
  quiz_id: string;
}

export interface SesionJugador {
  sala_id: string;
  codigo: string;
  jugador_id: string;
  jugador_token: string;
  apodo: string;
  pin: string;
}

export interface RespuestaRpc {
  es_correcta: boolean;
  puntaje_obtenido: number;
  tiempo_ms: number;
  estado: EstadoTipo;
}
