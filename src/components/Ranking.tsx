import type { JugadorPublico } from '../lib/types';

interface Props {
  jugadores: JugadorPublico[];
  destacarId?: string;
  titulo?: string;
}

export function Ranking({ jugadores, destacarId, titulo = 'Ranking acumulado' }: Props) {
  return (
    <section className="ranking">
      <h3>{titulo}</h3>
      <ol className="ranking-lista">
        {jugadores.map((j) => (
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
    </section>
  );
}
