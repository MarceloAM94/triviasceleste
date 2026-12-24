import { describe, expect, it } from 'vitest';
import { codigoError, mensajeError } from '../../src/lib/errores';
import { RpcError } from '../../src/lib/supabase';

describe('errores de RPC', () => {
  it('extrae el código de error del mensaje de Postgres', () => {
    expect(codigoError(new RpcError('APODO_EN_USO', 'APODO_EN_USO: ya existe'))).toBe(
      'APODO_EN_USO',
    );
  });

  it('traduce códigos conocidos a mensajes en español', () => {
    expect(mensajeError(new RpcError('SALA_LLENA'))).toContain('15 jugadores');
    expect(mensajeError(new RpcError('APODO_INVALIDO'))).toContain('16 caracteres');
    expect(mensajeError(new RpcError('TIEMPO_AGOTADO'))).toContain('tiempo');
  });

  it('conserva mensajes desconocidos', () => {
    expect(mensajeError(new RpcError('ERROR_RARO', 'ERROR_RARO: detalle'))).toBe(
      'ERROR_RARO: detalle',
    );
  });
});
