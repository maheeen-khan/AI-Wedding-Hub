export default function FloralWhiteInvite({
  brideName = "Zainab",
  groomName = "Ahmed",
  ceremonyLabel = "WALIMA CEREMONY",
  dateLabel = "Saturday, 25th December 2024",
  time = "",
  venueName = "Venue name",
  city = "Karachi, Pakistan",
}) {
  return (
    <svg viewBox="0 0 380 540" xmlns="http://www.w3.org/2000/svg"
      style={{ width: "100%", height: "100%", display: "block" }}>
      <defs>
        <linearGradient id="fw-bg" x1="0%" y1="0%" x2="100%" y2="100%">
          <stop offset="0%" stopColor="#FFFDF5" />
          <stop offset="100%" stopColor="#FFF5E6" />
        </linearGradient>
      </defs>

      {/* Background */}
      <rect width="380" height="540" fill="url(#fw-bg)" />

      {/* Border */}
      <rect x="14" y="14" width="352" height="512" fill="none"
        stroke="#C4818A" strokeWidth="1.5" />
      <rect x="20" y="20" width="340" height="500" fill="none"
        stroke="#E8B4B8" strokeWidth="0.7" opacity="0.6" />

      {/* Top roses */}
      <circle cx="40" cy="40" r="18" fill="#E8B4B8" opacity="0.4" />
      <circle cx="40" cy="40" r="12" fill="#C4818A" opacity="0.3" />
      <circle cx="340" cy="40" r="18" fill="#E8B4B8" opacity="0.4" />
      <circle cx="340" cy="40" r="12" fill="#C4818A" opacity="0.3" />

      {/* Bottom roses */}
      <circle cx="40" cy="500" r="18" fill="#E8B4B8" opacity="0.4" />
      <circle cx="40" cy="500" r="12" fill="#C4818A" opacity="0.3" />
      <circle cx="340" cy="500" r="18" fill="#E8B4B8" opacity="0.4" />
      <circle cx="340" cy="500" r="12" fill="#C4818A" opacity="0.3" />

      {/* Bismillah */}
      <text x="190" y="110" textAnchor="middle" fill="#C4818A"
        fontFamily="'Cormorant Garamond', Georgia, serif"
        fontStyle="italic" fontSize="13">
        Bismillah-ir-Rahman-ir-Rahim
      </text>

      {/* The wedding celebration of */}
      <text x="190" y="150" textAnchor="middle" fill="#8a7268"
        fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="13">
        The wedding celebration of
      </text>

      {/* Names */}
      <text x="190" y="210" textAnchor="middle" fill="#7A2233"
        fontFamily="'Playfair Display', Georgia, serif"
        fontSize="34" fontWeight="600">
        {brideName}
      </text>
      <text x="190" y="245" textAnchor="middle" fill="#C4818A"
        fontFamily="Georgia, serif" fontStyle="italic" fontSize="22">
        &amp;
      </text>
      <text x="190" y="285" textAnchor="middle" fill="#7A2233"
        fontFamily="'Playfair Display', Georgia, serif"
        fontSize="34" fontWeight="600">
        {groomName}
      </text>

      {/* Divider */}
      <line x1="130" y1="305" x2="250" y2="305"
        stroke="#C4818A" strokeWidth="0.8" />

      {/* Ceremony */}
      <text x="190" y="335" textAnchor="middle" fill="#7A2233"
        fontFamily="Georgia, serif" fontSize="13"
        fontWeight="700" letterSpacing="2">
        {ceremonyLabel}
      </text>

      {/* Date */}
      <text x="190" y="360" textAnchor="middle" fill="#3a2c28"
        fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="13">
        {dateLabel}{time ? ` · ${time}` : ""}
      </text>

      {/* Venue */}
      <text x="190" y="400" textAnchor="middle" fill="#7A2233"
        fontFamily="Georgia, serif" fontSize="14" fontWeight="700">
        {venueName}
      </text>
      <text x="190" y="420" textAnchor="middle" fill="#8a7268"
        fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="12">
        {city}
      </text>

      {/* RSVP */}
      <text x="190" y="480" textAnchor="middle" fill="#C4818A"
        fontFamily="Georgia, serif" fontSize="11">
        RSVP: 0300-1234567
      </text>
    </svg>
  );
}