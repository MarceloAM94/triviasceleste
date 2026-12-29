import { useCallback, useEffect, useState } from 'react';
import { Emblema } from '../components/Emblema';
import { Temporizador } from '../components/Temporizador';
import { Ranking } from '../components/Ranking';
import { PodioFinal } from '../components/PodioFinal';
import { useSala } from '../hooks/useSala';
import { useRestante } from '../hooks/useRestante';
import { codigoError, mensajeError } from '../lib/errores';
import { codigoDeLink } from '../lib/rutas';
import { storage } from '../lib/storage';
import { api } from '../lib/supabase';
import { msRestantesPregunta, msRestantesResultado, reloj } from '../lib/tiempo';
import type { MiRespuesta, SesionJugador } from '../lib/types';

const LETRAS = ['A', 'B', 'C', 'D'];
const CODIGO_VALIDO = /^[ABCDEFGHJKMNPQRSTUVWXYZ23456789]{6}$/;
const APODO_VALIDO = /^[A-Za-z0-9 ]+$/;

interface RespuestaLocal {
  preguntaId: string;
  respuesta: MiRespuesta;
}

function limpiarApodo(valor: string): string {
  return valor.trim().replace(/\s+/g, ' ');
}

export function PlayerView() {
  const [sesion, setSesion] = useState<SesionJugador | null>(() => storage.jugador());
  const [codigo, setCodigo] = useState(codigoDeLink);
  const [apodo, setApodo] = useState('');
  const [usarPin, setUsarPin] = useState(false);
  const [pin, setPin] = useState('');
  const [enviando, setEnviando] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [respuestaLocal, setRespuestaLocal] = useState<RespuestaLocal | null>(null);
  const [mostrarPin, setMostrarPin] = useState(true);
  const [enviandoRespuesta, setEnviandoRespuesta] = useState(false);

  const { estado, cargando, error: errorSala, errorCodigo, recargar, aplicar } = useSala(
    sesion?.sala_id ?? null,
    { jugadorId: sesion?.jugador_id ?? null, jugadorToken: sesion?.jugador_token ?? null },
  );

  useEffect(() => {
    if (errorSala && sesion) {
      if (errorCodigo === 'SALA_NO_ENCONTRADA' || errorCodigo === 'SALA_EXPIRADA') {
        storage.guardarJugador(null);
        setSesion(null);
      }
      setError(errorSala);
    }
  }, [errorSala, errorCodigo, sesion]);

  const unirse = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    const codigoLimpio = codigo.toUpperCase().trim();
    const apodoLimpio = limpiarApodo(apodo);

    if (!CODIGO_VALIDO.test(codigoLimpio)) {
      setError('El código debe tener 6 caracteres (sin 0, 1, I ni O).');
      return;
    }
    if (apodoLimpio.length < 2 || apodoLimpio.length > 16 || !APODO_VALIDO.test(apodoLimpio)) {
      setError('El apodo debe tener entre 2 y 16 caracteres y solo letras, números y espacios.');
      return;
    }
    if (usarPin && !/^\d{6}$/.test(pin)) {
      setError('El PIN debe tener 6 dígitos.');
      return;
    }

    setEnviando(true);
    try {
      const resultado = await api.unirseASala(
        codigoLimpio,
        apodoLimpio,
        usarPin ? pin : null,
      );
      const nuevaSesion: SesionJugador = {
        sala_id: resultado.sala_id,
        codigo: resultado.codigo,
        jugador_id: resultado.jugador_id,
        jugador_token: resultado.jugador_token,
        apodo: resultado.apodo,
        pin: resultado.pin,
      };
      storage.guardarJugador(nuevaSesion);
      setSesion(nuevaSesion);
      setMostrarPin(!resultado.reclamado);
      setRespuestaLocal(null);
      window.history.replaceState(null, '', '/jugar');
    } catch (err) {
      setError(mensajeError(err));
    } finally {
      setEnviando(false);
    }
  };

  const responder = async (opcionIdx: number) => {
    if (!estado?.pregunta_id || !sesion || enviandoRespuesta) return;
    setEnviandoRespuesta(true);
    setError(null);
    try {
      const res = await api.enviarRespuesta(
        sesion.sala_id,
        sesion.jugador_id,
        estado.pregunta_id,
        opcionIdx,
      );
      const miRespuesta: MiRespuesta = {
        opcion_idx: opcionIdx,
        es_correcta: res.es_correcta,
        puntaje_obtenido: res.puntaje_obtenido,
      };
      setRespuestaLocal({ preguntaId: estado.pregunta_id, respuesta: miRespuesta });
      if (estado) {
        aplicar({ ...estado, mi_respuesta: miRespuesta });
      }
    } catch (err) {
      const codigo = codigoError(err);
      if (['YA_RESPONDIO', 'RONDA_CERRADA', 'TIEMPO_AGOTADO', 'PREGUNTA_INCORRECTA'].includes(codigo)) {
        void recargar();
      } else {
        setError(mensajeError(err));
      }
    } finally {
      setEnviandoRespuesta(false);
    }
  };

  const salir = async () => {
    const actual = sesion;
    storage.guardarJugador(null);
    setSesion(null);
    setRespuestaLocal(null);
    setError(null);
    setCodigo('');
    setApodo('');
    setPin('');
    setUsarPin(false);
    if (actual) {
      try {
        // Avisa a la BD para desaparecer también de la vista del Admin.
        await api.salirDeSala(actual.sala_id, actual.jugador_id, actual.jugador_token);
      } catch {
        // Si falla la red, el jugador igual queda fuera en este dispositivo.
      }
    }
  };

  if (!sesion) {
    return (
      <div className="pantalla centrada">
        <form className="tarjeta formulario-union" onSubmit={(e) => void unirse(e)}>
          <div className="marca">
            <Emblema size={72} />
            <div>
              <span className="etiqueta">Modo jugador</span>
              <h1>TriviaSCeleste</h1>
            </div>
          </div>
          <p className="subtitulo">Ingresa con el código de la sala y tu apodo. Sin registro.</p>

          <div className="bloque">
            <label htmlFor="codigo-sala">Código de sala</label>
            <input
              id="codigo-sala"
              className="input-codigo"
              value={codigo}
              onChange={(e) =>
                setCodigo(e.target.value.toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 6))
              }
              placeholder="EJ: PANA42"
              autoComplete="off"
              autoCapitalize="characters"
              maxLength={6}
              required
            />
          </div>

          <div className="bloque">
            <label htmlFor="apodo">Apodo</label>
            <input
              id="apodo"
              value={apodo}
              onChange={(e) => setApodo(e.target.value)}
              placeholder="Ej: Jorge Soto"
              autoComplete="nickname"
              maxLength={16}
              required
            />
            <p className="ayuda">Letras, números y espacios · máx. 16 caracteres · único por sala</p>
          </div>

          <label className="check-fila">
            <input
              type="checkbox"
              checked={usarPin}
              onChange={(e) => setUsarPin(e.target.checked)}
            />
            <span>Recuperar mi apodo y puntaje con PIN</span>
          </label>
          {usarPin && (
            <div className="bloque">
              <label htmlFor="pin-recuperar">PIN de 6 dígitos</label>
              <input
                id="pin-recuperar"
                className="input-codigo"
                inputMode="numeric"
                value={pin}
                onChange={(e) => setPin(e.target.value.replace(/\D/g, '').slice(0, 6))}
                placeholder="000000"
                maxLength={6}
                required
              />
            </div>
          )}

          {error && <div className="alerta error" role="alert">{error}</div>}

          <button className="boton primario grande" disabled={enviando} type="submit">
            {enviando ? 'Ingresando…' : 'Unirme a la sala'}
          </button>
        </form>
      </div>
    );
  }

  if (cargando && !estado) {
    return (
      <div className="pantalla centrada">
        <div className="cargando">Reconectando con tu sala…</div>
      </div>
    );
  }

  if (errorSala || !estado) {
    return (
      <div className="pantalla centrada">
        <div className="tarjeta">
          <Emblema size={60} />
          <h2>No pudimos reconectar</h2>
          <p>{error || errorSala || 'La sala ya no está disponible.'}</p>
          <button className="boton primario" onClick={() => void salir()}>
            Ingresar a otra sala
          </button>
        </div>
      </div>
    );
  }

  if (estado.tipo === 'EXPIRADA') {
    return (
      <div className="pantalla centrada">
        <div className="tarjeta">
          <Emblema size={60} />
          <h2>Sala expirada</h2>
          <p>
            Esta sala quedó sin jugadores por 5 minutos (o superó las 24 h) y su código de
            ingreso fue anulado.
          </p>
          <button className="boton primario" onClick={() => void salir()}>
            Ingresar a otra sala
          </button>
        </div>
      </div>
    );
  }

  const miRespuesta =
    estado.mi_respuesta ??
    (respuestaLocal && respuestaLocal.preguntaId === estado.pregunta_id
      ? respuestaLocal.respuesta
      : undefined);
  const miPuesto = [...(estado.podio ?? []), ...(estado.resto ?? [])].find(
    (j) => j.id === sesion.jugador_id,
  )?.puesto;
  const miPuntaje =
    [...(estado.podio ?? []), ...(estado.resto ?? [])].find((j) => j.id === sesion.jugador_id)
      ?.puntaje_total ?? 0;

  return (
    <div className="pantalla jugador">
      <header className="barra-superior jugador-barra">
        <div className="marca compacta">
          <Emblema size={36} />
          <span>TriviaSCeleste</span>
        </div>
        <div className="barra-acciones">
          <span className="pill">{sesion.apodo}</span>
          <button className="boton fantasma pequeno" onClick={() => void salir()}>
            Salir
          </button>
        </div>
      </header>

      {error && (
        <div className="alerta error" role="alert">
          {error}
          <button className="cerrar-alerta" onClick={() => setError(null)} aria-label="Cerrar">
            ×
          </button>
        </div>
      )}

      <main className="contenido-jugador">
        {mostrarPin && estado.tipo !== 'FINAL' && (
          <div className="tarjeta pin-tarjeta">
            <div>
              <span className="etiqueta">Tu PIN de recuperación</span>
              <div className="pin-numero">{sesion.pin}</div>
              <p className="ayuda">
                Guárdalo: te permite recuperar tu apodo y puntaje desde otro dispositivo.
              </p>
            </div>
            <button className="cerrar-alerta" onClick={() => setMostrarPin(false)} aria-label="Ocultar PIN">
              ×
            </button>
          </div>
        )}

        {estado.tipo === 'LOBBY' && (
          <div className="tarjeta lobby-jugador">
            <span className="pill">Sala {estado.codigo}</span>
            <h2>¡Todo listo, {sesion.apodo}!</h2>
            <p className="subtitulo">Esperando a que el Anfitrión inicie la partida…</p>
            <div className="cargando-dots" aria-hidden="true">
              <span /> <span /> <span />
            </div>
            <h3>Jugadores en la sala ({estado.total_jugadores}/{estado.max_jugadores})</h3>
            <ul className="chips-jugadores">
              {(estado.jugadores ?? []).map((j) => (
                <li key={j.id} className={j.id === sesion.jugador_id ? 'es-mio' : ''}>
                  {j.apodo}
                </li>
              ))}
            </ul>
          </div>
        )}

        {estado.tipo === 'PREGUNTA' && estado.inicio_pregunta_at && (
          <section className="pregunta-jugador">
            <div className="cabecera-pregunta-jugador">
              <span className="pill">
                Pregunta {(estado.pregunta_idx ?? 0) + 1} / {estado.total_preguntas}
              </span>
              <TemporizadorJugador
                inicio={estado.inicio_pregunta_at}
                tiempoSeg={estado.tiempo_seg ?? 20}
              />
            </div>
            <h2 className="enunciado">{estado.enunciado}</h2>

            {miRespuesta ? (
              <div className="estado-enviado" role="status">
                <span className="check-grande">✓</span>
                <strong>Respuesta enviada</strong>
                <p>Esperando a los demás jugadores…</p>
              </div>
            ) : (
              <div className="opciones-jugador">
                {(estado.opciones ?? []).map((opcion, i) => (
                  <button
                    key={i}
                    className={`boton-opcion forma-${i}`}
                    onClick={() => void responder(i)}
                    disabled={enviandoRespuesta}
                  >
                    <span className="letra-opcion">{LETRAS[i]}</span>
                    <span className="texto-opcion">{opcion}</span>
                  </button>
                ))}
              </div>
            )}
          </section>
        )}

        {estado.tipo === 'RESULTADO' && (
          <section className="tarjeta resultado-jugador">
            <span className="pill">
              Resultado · Pregunta {(estado.pregunta_idx ?? 0) + 1} /{' '}
              {estado.total_preguntas}
            </span>
            {miRespuesta ? (
              <div className={`feedback ${miRespuesta.es_correcta ? 'acierto' : 'fallo'}`}>
                <strong>
                  {miRespuesta.es_correcta
                    ? `¡Correcto! +${miRespuesta.puntaje_obtenido} pts`
                    : 'Respuesta incorrecta · 0 pts'}
                </strong>
              </div>
            ) : (
              <div className="feedback sin-responder">
                <strong>No respondiste a tiempo · 0 pts</strong>
              </div>
            )}
            <p className="respuesta-correcta">
              La correcta era:{' '}
              <strong>
                {LETRAS[estado.correcta_index ?? 0]}.{' '}
                {(estado.opciones ?? [])[estado.correcta_index ?? 0]}
              </strong>
            </p>
            <Ranking jugadores={estado.leaderboard ?? []} destacarId={sesion.jugador_id} />
            <CuentaResultado desde={estado.resultado_desde_at ?? null} />
          </section>
        )}

        {estado.tipo === 'FINAL' && (
          <section className="tarjeta final-jugador">
            <div className="encabezado-final">
              <Emblema size={52} />
              <div>
                <span className="etiqueta">Fin de la partida</span>
                <h2>¡Gracias por jugar, {sesion.apodo}!</h2>
              </div>
            </div>
            <div className="mi-resultado-final">
              <span>Tu puesto: <strong>#{miPuesto ?? '—'}</strong></span>
              <span>Puntaje total: <strong>{miPuntaje} pts</strong></span>
            </div>
            <PodioFinal
              podio={estado.podio ?? []}
              resto={estado.resto ?? []}
              destacarId={sesion.jugador_id}
            />
            <button className="boton primario grande" onClick={() => void salir()}>
              Jugar otra vez
            </button>
          </section>
        )}
      </main>
    </div>
  );
}

function TemporizadorJugador({ inicio, tiempoSeg }: { inicio: string; tiempoSeg: number }) {
  const restanteMs = useRestante(
    useCallback(
      () => msRestantesPregunta(inicio, tiempoSeg, reloj.ahoraMs()),
      [inicio, tiempoSeg],
    ),
  );
  return <Temporizador restanteMs={restanteMs} totalMs={tiempoSeg * 1000} />;
}

function CuentaResultado({ desde }: { desde: string | null }) {
  const restanteMs = useRestante(
    useCallback(
      () => (desde ? msRestantesResultado(desde, reloj.ahoraMs()) : 0),
      [desde],
    ),
    200,
  );
  return (
    <p className="cuenta-resultado">
      Siguiente pregunta en <strong>{Math.ceil(restanteMs / 1000)} s</strong>
    </p>
  );
}
