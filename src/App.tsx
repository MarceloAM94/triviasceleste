import { useEffect, useState } from 'react';
import { Emblema } from './components/Emblema';
import { AdminView } from './views/AdminView';
import { PlayerView } from './views/PlayerView';

type Ruta = 'inicio' | 'admin' | 'jugar';

function leerRuta(): Ruta {
  const hash = window.location.hash.replace(/^#\/?/, '').split('?')[0];
  if (hash === 'admin') return 'admin';
  if (hash === 'jugar') return 'jugar';
  return 'inicio';
}

export default function App() {
  const [ruta, setRuta] = useState<Ruta>(leerRuta);

  useEffect(() => {
    const onChange = () => setRuta(leerRuta());
    window.addEventListener('hashchange', onChange);
    return () => window.removeEventListener('hashchange', onChange);
  }, []);

  if (ruta === 'admin') return <AdminView />;
  if (ruta === 'jugar') return <PlayerView />;

  return (
    <div className="pantalla centrada inicio">
      <div className="tarjeta inicio-tarjeta">
        <Emblema size={104} />
        <span className="etiqueta">Trivia en tiempo real</span>
        <h1>TriviaSCeleste</h1>
        <p className="subtitulo">
          Preguntas 100% sobre Sporting Cristal: fundación, títulos, partidos emblemáticos,
          Libertadores 1997 y récords celestes.
        </p>
        <div className="inicio-acciones">
          <a className="boton primario grande" href="#/jugar">
            Soy jugador
          </a>
          <a className="boton secundario grande" href="#/admin">
            Soy el Anfitrión
          </a>
        </div>
        <div className="inicio-notas">
          <span>✓ Hasta 15 jugadores</span>
          <span>✓ 10 preguntas · 20 s c/u</span>
          <span>✓ Sin cuentas ni registro</span>
        </div>
      </div>
    </div>
  );
}
