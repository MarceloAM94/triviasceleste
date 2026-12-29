import { useCallback, useEffect, useState } from 'react';
import { QRCodeSVG } from 'qrcode.react';
import { Emblema } from '../components/Emblema';
import { Temporizador } from '../components/Temporizador';
import { Ranking } from '../components/Ranking';
import { PodioFinal } from '../components/PodioFinal';
import { useSala } from '../hooks/useSala';
import { useRestante } from '../hooks/useRestante';
import { codigoError, mensajeError } from '../lib/errores';
import { linkUnion } from '../lib/rutas';
import { storage } from '../lib/storage';
import { api } from '../lib/supabase';
import { msRestantesPregunta, msRestantesResultado, reloj } from '../lib/tiempo';
import type { Quiz, SesionAdmin } from '../lib/types';

const LETRAS = ['A', 'B', 'C', 'D'];

export function AdminView() {
  const [sesion, setSesion] = useState<SesionAdmin | null>(() => storage.admin());
  const [quizzes, setQuizzes] = useState<Quiz[]>([]);
  const [quizId, setQuizId] = useState('');
  const [creando, setCreando] = useState(false);
  const [iniciando, setIniciando] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [copiado, setCopiado] = useState(false);

  const { estado, cargando, error: errorSala, aplicar } = useSala(sesion?.sala_id ?? null);

  useEffect(() => {
    let activo = true;
    api
      .listarQuizzes()
      .then((lista) => {
        if (!activo) return;
        setQuizzes(lista);
        if (lista.length) setQuizId((actual) => actual || lista[0].id);
      })
      .catch((e) => setError(mensajeError(e)));
    return () => {
      activo = false;
    };
  }, []);

  useEffect(() => {
    if (errorSala) setError(errorSala);
  }, [errorSala]);

  const crearSala = async () => {
    if (!quizId) return;
    setCreando(true);
    setError(null);
    try {
      const nueva = await api.crearSala(quizId);
      const sesionNueva: SesionAdmin = {
        sala_id: nueva.sala_id,
        codigo: nueva.codigo,
        admin_token: nueva.admin_token,
        quiz_id: quizId,
      };
      storage.guardarAdmin(sesionNueva);
      setSesion(sesionNueva);
    } catch (e) {
      setError(mensajeError(e));
    } finally {
      setCreando(false);
    }
  };

  const iniciar = async () => {
    if (!sesion) return;
    setIniciando(true);
    setError(null);
    try {
      const estadoInicial = await api.iniciarPartida(sesion.sala_id, sesion.admin_token);
      aplicar(estadoInicial);
    } catch (e) {
      if (codigoError(e) === 'SALA_EXPIRADA' || codigoError(e) === 'SALA_NO_ENCONTRADA') {
        storage.guardarAdmin(null);
        setSesion(null);
      }
      setError(mensajeError(e));
    } finally {
      setIniciando(false);
    }
  };

  const salir = () => {
    storage.guardarAdmin(null);
    setSesion(null);
    setError(null);
  };

  const enlace = sesion ? linkUnion(sesion.codigo) : '';
  const quizSeleccionado = quizzes.find((q) => q.id === quizId);

  const copiarEnlace = async () => {
    try {
      await navigator.clipboard.writeText(enlace);
      setCopiado(true);
      window.setTimeout(() => setCopiado(false), 2000);
    } catch {
      setCopiado(false);
    }
  };

  if (!sesion) {
    return (
      <div className="pantalla centrada">
        <div className="tarjeta ancha">
          <div className="marca">
            <Emblema size={76} />
            <div>
              <span className="etiqueta">Panel del Anfitrión</span>
              <h1>TriviaSCeleste</h1>
            </div>
          </div>
          <p className="subtitulo">
            Trivia en vivo 100% sobre Sporting Cristal. Crea una sala, proyecta el código QR y
            deja que el ritmo de la partida lo lleve el sistema.
          </p>

          <div className="bloque">
            <label htmlFor="quiz-select">Temática</label>
            <select
              id="quiz-select"
              value={quizId}
              onChange={(e) => setQuizId(e.target.value)}
              disabled={quizzes.length === 0}
            >
              {quizzes.length === 0 ? (
                <option value="">Cargando temáticas…</option>
              ) : (
                quizzes.map((q) => (
                  <option key={q.id} value={q.id}>
                    {q.titulo} ({q.total_preguntas} preguntas)
                  </option>
                ))
              )}
            </select>
            {quizSeleccionado?.descripcion && (
              <p className="ayuda">{quizSeleccionado.descripcion}</p>
            )}
          </div>

          {error && <div className="alerta error" role="alert">{error}</div>}

          <button
            className="boton primario grande"
            onClick={() => void crearSala()}
            disabled={creando || !quizId}
          >
            {creando ? 'Creando sala…' : 'Crear sala'}
          </button>
          <p className="ayuda centrada">
            Cada partida elige 10 preguntas al azar entre las 25 de la temática, rotando
            respecto a la partida anterior. Máximo 15 jugadores.
          </p>
        </div>
      </div>
    );
  }

  if (cargando && !estado) {
    return (
      <div className="pantalla centrada">
        <div className="cargando">Conectando con la sala…</div>
      </div>
    );
  }

  if (errorSala || estado?.tipo === 'EXPIRADA') {
    return (
      <div className="pantalla centrada">
        <div className="tarjeta">
          <Emblema size={64} />
          <h2>Sala no disponible</h2>
          <p>
            {errorSala ||
              'Esta sala expiró: estuvo 5 minutos sin jugadores o superó las 24 h sin iniciar, así que su código de ingreso fue anulado. Crea una nueva sala para jugar.'}
          </p>
          <button className="boton primario" onClick={salir}>
            Crear una nueva sala
          </button>
        </div>
      </div>
    );
  }

  if (!estado) {
    return (
      <div className="pantalla centrada">
        <div className="tarjeta">
          <p>{error || 'Sincronizando…'}</p>
          <button className="boton secundario" onClick={salir}>
            Volver
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="pantalla admin">
      <header className="barra-superior">
        <div className="marca compacta">
          <Emblema size={40} />
          <span>TriviaSCeleste</span>
        </div>
        <div className="barra-acciones">
          <span className="pill codigo-pill">CÓDIGO {estado.codigo}</span>
          <span className="pill">
            {estado.total_jugadores}/{estado.max_jugadores} jugadores
          </span>
          <button className="boton fantasma pequeno" onClick={salir}>
            Salir de la sala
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

      <main className="contenido-admin">
        {estado.tipo === 'LOBBY' && (
          <div className="lobby-admin">
            <div className="tarjeta codigo-tarjeta">
              <span className="etiqueta">Código de ingreso</span>
              <div className="codigo-grande" aria-label={`Código ${estado.codigo}`}>
                {estado.codigo.split('').map((letra, i) => (
                  <span key={i}>{letra}</span>
                ))}
              </div>
              <div className="qr-caja">
                <QRCodeSVG value={enlace} size={188} bgColor="#ffffff" fgColor="#062B47" />
              </div>
              <p className="ayuda centrada">
                Escanea el QR o abre este enlace en cada jugador:
              </p>
              <code className="link-union">{enlace}</code>
              <button className="boton secundario pequeno" onClick={() => void copiarEnlace()}>
                {copiado ? '✓ Enlace copiado' : 'Copiar enlace de ingreso'}
              </button>
              <p className="ayuda centrada">
                Cada sala nueva tiene un código distinto: escanea siempre el QR actual.
              </p>
            </div>

            <div className="tarjeta lista-jugadores">
              <h2>Jugadores conectados</h2>
              <p className="texto-suave">
                {estado.total_jugadores === 0
                  ? 'Esperando a que se unan los primeros jugadores…'
                  : `${estado.total_jugadores} de ${estado.max_jugadores} lugares ocupados`}
              </p>
              {estado.total_jugadores === 0 && estado.vacia_desde_at && (
                <p className="ayuda centrada aviso-vacia" role="status">
                  Si nadie entra en 5 minutos, el código se anula.{' '}
                  <CuentaVacia desde={estado.vacia_desde_at} />
                </p>
              )}
              <ul className="chips-jugadores">
                {(estado.jugadores ?? []).map((j) => (
                  <li key={j.id}>{j.apodo}</li>
                ))}
              </ul>
              <button
                className="boton primario grande"
                onClick={() => void iniciar()}
                disabled={iniciando || estado.total_jugadores === 0}
              >
                {iniciando ? 'Iniciando…' : '▶ Iniciar partida'}
              </button>
              <p className="ayuda centrada">
                El Anfitrión solo inicia la partida; las rondas avanzan automáticamente.
              </p>
            </div>
          </div>
        )}

        {estado.tipo === 'PREGUNTA' && estado.inicio_pregunta_at && (
          <section className="tarjeta pregunta-tarjeta">
            <div className="pregunta-cabecera">
              <span className="pill">
                Pregunta {(estado.pregunta_idx ?? 0) + 1} de {estado.total_preguntas}
              </span>
              <TemporizadorAdmin
                inicio={estado.inicio_pregunta_at}
                tiempoSeg={estado.tiempo_seg ?? 20}
              />
            </div>
            <h2 className="enunciado">{estado.enunciado}</h2>
            <div className="opciones-admin">
              {(estado.opciones ?? []).map((opcion, i) => (
                <div key={i} className={`opcion-admin opcion-${i}`}>
                  <span className="letra-opcion">{LETRAS[i]}</span>
                  <span>{opcion}</span>
                </div>
              ))}
            </div>
            <div className="pie-ronda">
              <span>
                Respondieron: <strong>{estado.respondidos ?? 0}</strong> /{' '}
                {estado.total_jugadores}
              </span>
              <span className="texto-suave">La ronda cierra al llegar a 0 o al responder todos</span>
            </div>
          </section>
        )}

        {estado.tipo === 'RESULTADO' && (
          <section className="tarjeta resultado-tarjeta">
            <div className="pregunta-cabecera">
              <span className="pill">
                Resultado · Pregunta {(estado.pregunta_idx ?? 0) + 1} de{' '}
                {estado.total_preguntas}
              </span>
              <span className="pill">Respondieron {estado.respondidos ?? 0}</span>
            </div>
            <h2 className="enunciado">{estado.enunciado}</h2>
            <p className="respuesta-correcta">
              ✓ Respuesta correcta:{' '}
              <strong>
                {LETRAS[estado.correcta_index ?? 0]}.{' '}
                {(estado.opciones ?? [])[estado.correcta_index ?? 0]}
              </strong>
            </p>
            <div className="barras-opciones">
              {(estado.opciones ?? []).map((opcion, i) => {
                const conteo = estado.conteo_opciones?.[i] ?? 0;
                const max = Math.max(1, ...(estado.conteo_opciones ?? [1]));
                return (
                  <div
                    key={i}
                    className={`barra-opcion ${i === estado.correcta_index ? 'correcta' : ''}`}
                  >
                    <span className="barra-etiqueta">
                      {LETRAS[i]} · {opcion}
                    </span>
                    <div className="barra-pista">
                      <div
                        className="barra-relleno"
                        style={{ width: `${(conteo / max) * 100}%` }}
                      />
                    </div>
                    <span className="barra-conteo">{conteo}</span>
                  </div>
                );
              })}
            </div>
            <div className="resultado-columnas">
              <Ranking jugadores={estado.leaderboard ?? []} />
              <div className="siguiente-automatico">
                <CuentaResultado desde={estado.resultado_desde_at ?? null} />
                <p className="texto-suave">Avance automático a la siguiente ronda</p>
              </div>
            </div>
          </section>
        )}

        {estado.tipo === 'FINAL' && (
          <section className="tarjeta final-tarjeta">
            <div className="encabezado-final">
              <Emblema size={56} />
              <div>
                <span className="etiqueta">Partida finalizada</span>
                <h2>¡Podio celeste!</h2>
              </div>
            </div>
            <PodioFinal podio={estado.podio ?? []} resto={estado.resto ?? []} />
          </section>
        )}
      </main>
    </div>
  );
}

function TemporizadorAdmin({ inicio, tiempoSeg }: { inicio: string; tiempoSeg: number }) {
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
    <div className="cuenta-resultado">
      <strong>Siguiente en {Math.ceil(restanteMs / 1000)} s</strong>
    </div>
  );
}

function CuentaVacia({ desde }: { desde: string }) {
  const restanteMs = useRestante(
    useCallback(
      () => Math.max(0, Date.parse(desde) + 5 * 60 * 1000 - reloj.ahoraMs()),
      [desde],
    ),
    1000,
  );
  const totalSeg = Math.max(0, Math.ceil(restanteMs / 1000));
  const mm = String(Math.floor(totalSeg / 60)).padStart(2, '0');
  const ss = String(totalSeg % 60).padStart(2, '0');
  return (
    <strong>
      Tiempo restante: {mm}:{ss}
    </strong>
  );
}
