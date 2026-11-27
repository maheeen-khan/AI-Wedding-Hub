export default function MidnightBlueInvite({
  brideName = "Zainab",
  groomName = "Ahmed",
  ceremonyLabel = "MEHNDI CELEBRATION",
  dateLabel = "Saturday, 25th December 2024",
  time = "",
  venueName = "Venue name",
  city = "Karachi, Pakistan",
}) {
  return (
    <svg viewBox="0 0 380 540" xmlns="http://www.w3.org/2000/svg"
      style={{ width: "100%", height: "100%", display: "block" }}>

      {/* Background */}
      <rect width="380" height="540" fill="#0D1B3E" />

      {/* Border */}
      <rect x="14" y="14" width="352" height="512" fill="none"
        stroke="#D4A843" strokeWidth="1.5" />
      <rect x="20" y="20" width="340" height="500" fill="none"
        stroke="#D4A843" strokeWidth="0.6" opacity="0.5" />

      {/* Star corners */}
      <text x="28" y="42" fill="#D4A843" fontSize="16">✦</text>
      <text x="342" y="42" fill="#D4A843" fontSize="16">✦</text>
      <text x="28" y="516" fill="#D4A843" fontSize="16">✦</text>
      <text x="342" y="516" fill="#D4A843" fontSize="16">✦</text>

      {/* Top star ornament */}
      <text x="190" y="108" textAnchor="middle" fill="#D4A843" fontSize="18">✦</text>

      {/* Cordially invited */}
      <text x="190" y="138" textAnchor="middle" fill="#D4A843"
        fontFamily="'Cormorant Garamond', Georgia, serif"
        fontStyle="italic" fontSize="14">
        You are cordially invited
      </text>

      {/* Names */}
      <text x="190" y="200" textAnchor="middle" fill="white"
        fontFamily="'Playfair Display', Georgia, serif"
        fontSize="34" fontWeight="600">
        {brideName} &amp; {groomName}
      </text>

      {/* Divider */}
      <line x1="120" y1="220" x2="260" y2="220"
        stroke="#D4A843" strokeWidth="0.8" />
      <circle cx="190" cy="220" r="3" fill="#D4A843" />

      {/* Ceremony */}
      <text x="190" y="258" textAnchor="middle" fill="#D4A843"
        fontFamily="Georgia, serif" fontSize="13"
        fontWeight="700" letterSpacing="2.5">
        {ceremonyLabel}
      </text>

      {/* Date */}
      <text x="190" y="285" textAnchor="middle" fill="white"
        fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="13">
        {dateLabel}
      </text>
      {time && (
        <text x="190" y="304" textAnchor="middle" fill="white"
          fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="13">
          {time}
        </text>
      )}

      {/* Venue */}
      <text x="190" y="370" textAnchor="middle" fill="#D4A843"
        fontFamily="Georgia, serif" fontSize="15" fontWeight="700">
        {venueName}
      </text>
      <text x="190" y="390" textAnchor="middle" fill="#8899CC"
        fontFamily="'Cormorant Garamond', Georgia, serif" fontSize="12">
        {city}
      </text>

      {/* Bottom star */}
      <text x="190" y="455" textAnchor="middle" fill="#D4A843" fontSize="16">✦</text>

      {/* RSVP */}
      <text x="190" y="490" textAnchor="middle" fill="#D4A843"
        fontFamily="Georgia, serif" fontSize="11">
        RSVP: 0300-1234567
      </text>
    </svg>
  );
}