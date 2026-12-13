export default function GoldenRoyaleInvite({
  brideName = "Zainab",
  groomName = "Ahmed",
  ceremonyLabel = "NIKKAH CEREMONY",
  dateLabel = "Saturday, 25th December 2024",
  time = "",
  venueName = "Venue name",
  city = "Karachi, Pakistan",
}) {
  return (
    <svg viewBox="0 0 380 540" xmlns="http://www.w3.org/2000/svg"
      style={{ width: "100%", height: "100%", display: "block" }}>
      <defs>
        <linearGradient id="gr-bg" x1="0%" y1="0%" x2="100%" y2="100%">
          <stop offset="0%" stopColor="#C9A84C" />
          <stop offset="100%" stopColor="#8B6914" />
        </linearGradient>
      </defs>

      {/* Background */}
      <rect width="380" height="540" fill="url(#gr-bg)" />

      {/* Border */}
      <rect x="14" y="14" width="352" height="512" fill="none"
        stroke="white" strokeWidth="1.5" opacity="0.6" />
      <rect x="22" y="22" width="336" height="496" fill="none"
        stroke="white" strokeWidth="0.6" opacity="0.3" />

      {/* Corner diamonds */}
      <path d="M30,30 L40,20 L50,30 L40,40 Z" fill="white" opacity="0.5" />
      <path d="M330,30 L340,20 L350,30 L340,40 Z" fill="white" opacity="0.5" />
      <path d="M30,500 L40,490 L50,500 L40,510 Z" fill="white" opacity="0.5" />
      <path d="M330,500 L340,490 L350,500 L340,510 Z" fill="white" opacity="0.5" />

      {/* Bismillah */}
      <text x="190" y="100" textAnchor="middle" fill="white"
        fontFamily="'Cormorant Garamond', Georgia, serif"
        fontSize="16" fontWeight="700">
        بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ
      </text>

      {/* Blessing */}
      <text x="190" y="130" textAnchor="middle" fill="white"
        fontFamily="Georgia, serif" fontSize="11" opacity="0.8"
        letterSpacing="1">
        WITH THE BLESSINGS OF ALLAH
      </text>

      {/* Diamond ornament */}
      <path d="M190,148 L196,155 L190,162 L184,155 Z" fill="white" opacity="0.6" />

      {/* Names */}
      <text x="190" y="210" textAnchor="middle" fill="white"
        fontFamily="'Playfair Display', Georgia, serif"
        fontSize="36" fontWeight="600" fontStyle="italic">
        {brideName} &amp; {groomName}
      </text>

      {/* Divider */}
      <line x1="120" y1="228" x2="260" y2="228"
        stroke="white" strokeWidth="0.8" opacity="0.5" />
      <path d="M190,222 L194,228 L190,234 L186,228 Z" fill="white" opacity="0.6" />

      {/* Ceremony */}
      <text x="190" y="268" textAnchor="middle" fill="white"
        fontFamily="Georgia, serif" fontSize="14"
        fontWeight="700" letterSpacing="2.5">
        {ceremonyLabel}
      </text>

      {/* Date */}
      <text x="190" y="296" textAnchor="middle" fill="white"
        fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="14">
        {dateLabel}
      </text>
      {time && (
        <text x="190" y="316" textAnchor="middle" fill="white"
          fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="14">
          {time}
        </text>
      )}

      {/* Venue */}
      <text x="190" y="380" textAnchor="middle" fill="white"
        fontFamily="Georgia, serif" fontSize="16" fontWeight="700">
        {venueName}
      </text>
      <text x="190" y="400" textAnchor="middle" fill="white"
        fontFamily="'Cormorant Garamond', Georgia, serif"
        fontSize="12" opacity="0.8">
        {city}
      </text>

      {/* Bottom diamond */}
      <path d="M190,448 L196,455 L190,462 L184,455 Z" fill="white" opacity="0.5" />

      {/* RSVP */}
      <line x1="130" y1="478" x2="260" y2="478"
        stroke="white" strokeWidth="0.5" opacity="0.4" />
      <text x="190" y="494" textAnchor="middle" fill="white"
        fontFamily="Georgia, serif" fontSize="11" opacity="0.8">
        RSVP: 0300-1234567
      </text>
    </svg>
  );
}