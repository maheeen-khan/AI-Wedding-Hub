export default function RoseGoldInvite({
  brideName = "Zainab",
  groomName = "Ahmed",
  ceremonyLabel = "WEDDING RECEPTION",
  dateLabel = "Saturday, 25th December 2024",
  time = "",
  venueName = "Venue name",
  city = "Karachi, Pakistan",
}) {
  return (
    <svg viewBox="0 0 380 540" xmlns="http://www.w3.org/2000/svg"
      style={{ width: "100%", height: "100%", display: "block" }}>
      <defs>
        <linearGradient id="rg-bg" x1="0%" y1="0%" x2="100%" y2="100%">
          <stop offset="0%" stopColor="#E8B4B8" />
          <stop offset="100%" stopColor="#C4818A" />
        </linearGradient>
      </defs>

      {/* Background */}
      <rect width="380" height="540" fill="url(#rg-bg)" />

      {/* Border */}
      <rect x="14" y="14" width="352" height="512" fill="none"
        stroke="white" strokeWidth="1.5" opacity="0.7" />

      {/* Heart corners */}
      <text x="26" y="46" fill="white" fontSize="18" opacity="0.7">♥</text>
      <text x="336" y="46" fill="white" fontSize="18" opacity="0.7">♥</text>
      <text x="26" y="516" fill="white" fontSize="18" opacity="0.7">♥</text>
      <text x="336" y="516" fill="white" fontSize="18" opacity="0.7">♥</text>

      {/* Top heart */}
      <text x="190" y="108" textAnchor="middle" fill="white"
        fontSize="20" opacity="0.8">♥</text>

      {/* Join us */}
      <text x="190" y="138" textAnchor="middle" fill="white"
        fontFamily="'Cormorant Garamond', Georgia, serif"
        fontStyle="italic" fontSize="13" opacity="0.9">
        Join us as we say I do
      </text>

      {/* Names */}
      <text x="190" y="205" textAnchor="middle" fill="white"
        fontFamily="'Playfair Display', Georgia, serif"
        fontSize="34" fontWeight="600" fontStyle="italic">
        {brideName} &amp; {groomName}
      </text>

      {/* Divider */}
      <line x1="130" y1="222" x2="250" y2="222"
        stroke="white" strokeWidth="0.8" opacity="0.6" />
      <circle cx="190" cy="222" r="2.5" fill="white" opacity="0.7" />

      {/* Ceremony */}
      <text x="190" y="262" textAnchor="middle" fill="white"
        fontFamily="Georgia, serif" fontSize="13"
        fontWeight="700" letterSpacing="2">
        {ceremonyLabel}
      </text>

      {/* Date */}
      <text x="190" y="290" textAnchor="middle" fill="white"
        fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="13">
        {dateLabel}
      </text>
      {time && (
        <text x="190" y="310" textAnchor="middle" fill="white"
          fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="13">
          {time}
        </text>
      )}

      {/* Venue */}
      <text x="190" y="375" textAnchor="middle" fill="white"
        fontFamily="Georgia, serif" fontSize="15" fontWeight="700">
        {venueName}
      </text>
      <text x="190" y="395" textAnchor="middle" fill="white"
        fontFamily="'Cormorant Garamond', Georgia, serif"
        fontSize="12" opacity="0.85">
        {city}
      </text>

      {/* Bottom floral */}
      <text x="190" y="455" textAnchor="middle" fill="white"
        fontSize="16" opacity="0.7">✿</text>

      {/* RSVP */}
      <text x="190" y="490" textAnchor="middle" fill="white"
        fontFamily="Georgia, serif" fontSize="11" opacity="0.9">
        RSVP: 0300-1234567
      </text>
    </svg>
  );
}