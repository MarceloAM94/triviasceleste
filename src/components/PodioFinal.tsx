import type { JugadorPublico } from '../lib/types';

interface Props {
  podio: JugadorPublico[];
  resto: JugadorPublico[];
  destacarId?: string;
}

const MEDALLAS = ['🥇', '🥈', '🥉'];
const PUESTOS = ['1.º', '2.º', '3.º'];

export function PodioFinal({ podio, resto, destacarId }: Props) {
  // Orden visual: 2.º, 1.º, 3.º
  const ordenVisual = [1, 0, 2].map((i) => ({ jugador: podio[i], pos: i }));

  return (
    <div className="podio-final">
      <div className="podio-escalones">
        {ordenVisual.map(({ jugador, pos }) =>
          jugador ? (
            <div
              key={jugador.id}
              className={`podio-columna puesto-${pos + 1} ${
                jugador.id === destacarId ? 'es-mio' : ''
              }`}
            >
              <div className="podio-medalla" aria-hidden="true">
                {MEDALLAS[pos]}
              </div>
              <div className="podio-nombre">{jugador.apodo}</div>
              <div className="podio-puntos">{jugador.puntaje_total} pts</div>
              <div className="podio-base">{PUESTOS[pos]}</div>
            </div>
          ) : (
            <div key={`vacio-${pos}`} className="podio-columna vacio" />
          ),
        )}
      </div>

      <section className="resto-participantes">
        <h3>Resto de participantes</h3>
        {resto.length === 0 ? (
          <p className="texto-suave">No hay más participantes.</p>
        ) : (
          <ol className="ranking-lista">
            {resto.map((j) => (
              <li
                key={j.id}
                className={`ranking-fila ${j.id === destacarId ? 'es-mio' : ''}`}
              >
                <span className="ranking-puesto">#{j.puesto}</span>
                <span className="ranking-apodo">{j.apodo}</span>
                <span className="ranking-puntos">{j.puntaje_total} pts</span>
              </li>
            ))}
          </ol>
        )}
      </section>
    </div>
  );
}
