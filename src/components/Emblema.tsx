interface Props {
  size?: number;
  className?: string;
}

/** Emblema original de TriviaSCeleste (sin logos oficiales). */
export function Emblema({ size = 64, className }: Props) {
  return (
    <svg
      width={size}
      height={size}
      viewBox="0 0 100 112"
      fill="none"
      role="img"
      aria-label="Emblema de TriviaSCeleste"
      className={className}
    >
      <defs>
        <linearGradient id="escudo-celeste" x1="0" y1="0" x2="100" y2="112" gradientUnits="userSpaceOnUse">
          <stop stopColor="#38C6F4" />
          <stop offset="1" stopColor="#0077B6" />
        </linearGradient>
      </defs>
      <path
        d="M50 3L93 17V57C93 82 74 100 50 109C26 100 7 82 7 57V17L50 3Z"
        fill="url(#escudo-celeste)"
        stroke="#fff"
        strokeWidth="4"
      />
      <path d="M11 21L89 21V57C89 79 72 96 50 105V21Z" fill="#ffffff" fillOpacity="0.14" />
      <path d="M50 12L56 27L72 27L59 36L64 51L50 42L36 51L41 36L28 27L44 27L50 12Z" fill="#fff" />
      <rect x="15" y="62" width="70" height="26" rx="6" fill="#fff" />
      <text
        x="50"
        y="81"
        textAnchor="middle"
        fontFamily="system-ui, sans-serif"
        fontWeight="900"
        fontSize="20"
        fill="#005B8F"
        letterSpacing="1"
      >
        SC
      </text>
      <text
        x="50"
        y="101"
        textAnchor="middle"
        fontFamily="system-ui, sans-serif"
        fontWeight="800"
        fontSize="10"
        fill="#fff"
        letterSpacing="2"
      >
        1955
      </text>
    </svg>
  );
}
