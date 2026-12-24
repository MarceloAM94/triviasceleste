import { formatearSegundos } from '../lib/tiempo';

interface Props {
  restanteMs: number;
  totalMs: number;
  compacto?: boolean;
}

export function Temporizador({ restanteMs, totalMs, compacto = false }: Props) {
  const segundos = formatearSegundos(restanteMs);
  const proporcion = totalMs > 0 ? Math.min(1, Math.max(0, restanteMs / totalMs)) : 0;
  const urgente = segundos <= 5;
  const radio = 44;
  const circunferencia = 2 * Math.PI * radio;

  return (
    <div className={`temporizador ${urgente ? 'urgente' : ''} ${compacto ? 'compacto' : ''}`}>
      <svg viewBox="0 0 108 108" className="temporizador-anillo" aria-hidden="true">
        <circle cx="54" cy="54" r={radio} className="anillo-fondo" />
        <circle
          cx="54"
          cy="54"
          r={radio}
          className="anillo-progreso"
          strokeDasharray={circunferencia}
          strokeDashoffset={circunferencia * (1 - proporcion)}
          transform="rotate(-90 54 54)"
        />
      </svg>
      <div className="temporizador-numero" role="timer" aria-live="off">
        {segundos}
        <small>s</small>
      </div>
    </div>
  );
}
