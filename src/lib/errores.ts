const MENSAJES: Record<string, string> = {
  SALA_NO_ENCONTRADA: 'No encontramos una sala con ese código. Verifícalo e inténtalo de nuevo.',
  SALA_EXPIRADA:
    'Esta sala expiró: estuvo 5 min sin jugadores o superó las 24 h sin iniciar. Pide al Anfitrión crear una nueva.',
  PARTIDA_FINALIZADA: 'La partida ya terminó. No se permite el ingreso de nuevos jugadores.',
  PARTIDA_EN_CURSO: 'La partida ya comenzó. Para recuperar tu identidad usa tu PIN de 6 dígitos.',
  APODO_INVALIDO: 'El apodo debe tener entre 2 y 16 caracteres y solo letras, números y espacios.',
  APODO_EN_USO: 'Ese apodo ya está en la sala. Elige otro o reclama el tuyo con tu PIN.',
  SALA_LLENA: 'La sala alcanzó el máximo de 15 jugadores.',
  TOKEN_INVALIDO: 'No tienes autorización para controlar esta sala.',
  ESTADO_INVALIDO: 'La partida ya fue iniciada.',
  SIN_JUGADORES: 'Se necesita al menos un jugador para iniciar la partida.',
  RONDA_CERRADA: 'El tiempo de esta pregunta terminó.',
  PREGUNTA_INCORRECTA: 'La pregunta cambió; actualizando…',
  YA_RESPONDIO: 'Ya enviaste tu respuesta en esta ronda.',
  TIEMPO_AGOTADO: 'Se agotó el tiempo para responder.',
  OPCION_INVALIDA: 'Selecciona una opción válida (A, B, C o D).',
  QUIZ_INSUFICIENTE: 'El cuestionario necesita al menos 10 preguntas.',
};

export function mensajeError(error: unknown): string {
  if (error instanceof Error) {
    const codigo = error.message.match(/^([A-Z_]+)/)?.[1];
    if (codigo && MENSAJES[codigo]) return MENSAJES[codigo];
    return error.message;
  }
  return 'Ocurrió un error inesperado. Inténtalo nuevamente.';
}

export function codigoError(error: unknown): string {
  if (error instanceof Error) return error.message.match(/^([A-Z_]+)/)?.[1] ?? '';
  return '';
}
