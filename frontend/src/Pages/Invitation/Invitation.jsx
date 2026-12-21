import React, { useMemo, useState, useEffect, useRef } from "react";
import { toBlob } from "html-to-image";
import "./Invitation.css";
import FloralHeritageInvite from "./FloralHeritageInvite";
import FloralWhiteInvite from "./FloralWhite";
import GoldenRoyaleInvite from "./GoldenRoyaleInvite";
import MidnightBlueInvite from "./MidnightBlueInvite";
import RoseGoldInvite from "./RoseGoldInvite";

const invitationDesigns = [
  { id: "floral-heritage", name: "Floral Heritage", theme: "floral" },
  { id: "floral-white", name: "Floral White", theme: "white" },
  { id: "golden-royale", name: "Golden Royale", theme: "gold" },
  { id: "midnight-blue", name: "Midnight Blue", theme: "navy" },
  { id: "rose-gold", name: "Rose Gold", theme: "rose" },
];

const eventTypeOptions = [
  { value: "barat", label: "Barat" },
  { value: "mehndi", label: "Mehndi" },
  { value: "walima", label: "Walima" },
  { value: "engagement", label: "Engagement" },
];

// Renders the correct SVG template based on selected design
function InvitePreview({ designId, props }) {
  switch (designId) {
    case "floral-heritage": return <FloralHeritageInvite {...props} />;
    case "floral-white": return <FloralWhiteInvite    {...props} />;
    case "golden-royale": return <GoldenRoyaleInvite   {...props} />;
    case "midnight-blue": return <MidnightBlueInvite   {...props} />;
    case "rose-gold": return <RoseGoldInvite        {...props} />;
    default: return <FloralHeritageInvite {...props} />;
  }
}

export default function Invitation() {
  const [selectedDesign, setSelectedDesign] = useState(invitationDesigns[0].id);
  const [guestFilter, setGuestFilter] = useState("all");
  const [guests, setGuests] = useState([]);
  const [loadingGuests, setLoadingGuests] = useState(true);
  const [sendMethod, setSendMethod] = useState("whatsapp");
  const [sendStatus, setSendStatus] = useState("");
  const cardRef = useRef(null);
  const [form, setForm] = useState({
    brideName: "",
    groomName: "",
    weddingDate: "",
    eventType: "barat",
    venueName: "",
    time: "",
    message: "",
  });

  // Fetch guests from backend
  // Replace 1 with real logged-in user id from auth context once auth is wired
  useEffect(() => {
    fetch("http://localhost:5000/api/guests/1")
      .then(res => res.json())
      .then(data => {
        if (data.success) {
          setGuests(
            data.data.map(g => ({
              ...g,
              checked: true,
              sent: false,
              opened: false,
              rsvp: g.rsvp_status === "confirmed" ? "YES"
                : g.rsvp_status === "declined" ? "NO"
                  : null,
            }))
          );
        }
        setLoadingGuests(false);
      })
      .catch(() => setLoadingGuests(false));
  }, []);

  const visibleGuests = useMemo(() => {
    if (guestFilter === "all") return guests;
    return guests.filter(g =>
      g.group_name?.toLowerCase().includes(guestFilter)
    );
  }, [guests, guestFilter]);

  const invitationsToSend = guests.filter(g => g.checked).length;

  const rsvpStats = useMemo(() => ({
    sent: guests.filter(g => g.sent).length,
    opened: guests.filter(g => g.opened).length,
    confirmed: guests.filter(g => g.rsvp === "YES").length,
    declined: guests.filter(g => g.rsvp === "NO").length,
  }), [guests]);

  const updateForm = (field, value) =>
    setForm(prev => ({ ...prev, [field]: value }));

  const toggleGuest = id =>
    setGuests(prev => prev.map(g => g.id === id ? { ...g, checked: !g.checked } : g));

  const selectAll = () =>
    setGuests(prev => prev.map(g => ({ ...g, checked: true })));

  const formattedDate = useMemo(() => {
    if (!form.weddingDate) return "";
    const d = new Date(form.weddingDate);
    if (isNaN(d.getTime())) return form.weddingDate;
    return d.toLocaleDateString("en-US", {
      weekday: "long", day: "2-digit", month: "long", year: "numeric",
    });
  }, [form.weddingDate]);

  const eventLabel =
    eventTypeOptions.find(e => e.value === form.eventType)?.label || "";

  const previewProps = {
    brideName: form.brideName || "Bride",
    groomName: form.groomName || "Groom",
    ceremonyLabel: `${eventLabel.toUpperCase()} CEREMONY`,
    dateLabel: formattedDate || "Date TBD",
    time: form.time,
    venueName: form.venueName || "Venue Name",
    city: "Karachi, Pakistan",
    message: form.message,
  };
  const toWhatsAppNumber = (phone = "") => {
    const digits = String(phone).replace(/\D/g, "");      // remove spaces, dashes, +
    if (digits.startsWith("92")) return digits;            // already 92...
    if (digits.startsWith("0")) return "92" + digits.slice(1); // 0312... -> 92312...
    return digits;
  };
  const buildMessage = () => [
    "Bismillah-ir-Rahman-ir-Rahim",
    "",
    `${form.brideName} & ${form.groomName}`,
    "",
    "Together with their families, invite you to celebrate",
    "",
    `${eventLabel.toUpperCase()} CEREMONY`,
    formattedDate,
    form.time || "",
    "",
    form.venueName || "",
    form.message || "",
  ].filter(Boolean).join("\n");
  const sendWhatsAppCards = async (selected) => {
    setSendStatus("Sending...");
    try {
      const blob = await toBlob(cardRef.current, { pixelRatio: 3 });
      const fd = new FormData();
      fd.append("card", blob, "invite.png");
      fd.append("numbers", JSON.stringify(selected.map(g => toWhatsAppNumber(g.phone))));

      const res = await fetch("http://localhost:5000/api/invitations/send", { method: "POST", body: fd });
      const data = await res.json();
      if (!data.success) throw new Error(data.error);

      const okNumbers = data.results.filter(r => r.ok).map(r => r.to);
      setGuests(prev => prev.map(g =>
        okNumbers.includes(toWhatsAppNumber(g.phone)) ? { ...g, sent: true } : g));
      const failed = data.results.find(r => !r.ok);
      setSendStatus(`Sent ${okNumbers.length} of ${selected.length}.` +
        (failed ? ` Error: ${failed.error}` : ""));
    } catch (err) {
      setSendStatus(`Failed: ${err.message}`);
    }
  };
  const handleSendAll = (method = sendMethod) => {
    const selected = guests.filter(g => g.checked);
    if (!selected.length) {
      setSendStatus("Select at least one guest.");
      return;
    }
    const message = buildMessage();
    if (method === "whatsapp") {
      sendWhatsAppCards(selected);
      return;
    } else {
      const bcc = selected.map(g => g.email).join(",");
      const subject = encodeURIComponent(
        `You're Invited: ${form.brideName} & ${form.groomName}'s ${eventLabel}`
      );
      window.location.href =
        `mailto:?bcc=${bcc}&subject=${subject}&body=${encodeURIComponent(message)}`;
    }
    setGuests(prev => prev.map(g => g.checked ? { ...g, sent: true } : g));
    setSendStatus(`Sent to ${selected.length} guest(s) via ${method}.`);
  };

  return (
    <div className="inv-page">
      <header className="inv-navbar">
        <div className="inv-logo">WeddingWala</div>
        <div className="inv-user">
          <div className="inv-user-text">
            <span className="inv-user-names">
              {form.brideName || "Bride"} &amp; {form.groomName || "Groom"}
            </span>
            <span className="inv-user-sub">Karachi, PK</span>
          </div>
          <div className="inv-avatar" />
        </div>
      </header>

      <main className="inv-main">
        <p className="inv-eyebrow">ALMOST THERE</p>
        <h1 className="inv-title">Design Your Wedding Invitations</h1>
        <p className="inv-subtitle">
          Choose a design, customize it, and send to all your guests in one click.
        </p>

        <div className="inv-grid">
          {/* ── Left column ── */}
          <div className="inv-left">

            {/* Template picker */}
            <section className="inv-card">
              <h2 className="inv-card-title">Choose Your Invitation Design</h2>
              <div className="inv-design-grid">
                {invitationDesigns.map(design => {
                  const isSelected = selectedDesign === design.id;
                  return (
                    <div key={design.id}
                      className={`inv-design-option ${isSelected ? "selected" : ""}`}>
                      <button
                        className="inv-design-preview"
                        onClick={() => setSelectedDesign(design.id)}
                        aria-label={`Select ${design.name}`}
                      >
                        <InvitePreview designId={design.id} props={previewProps} />
                      </button>
                      <p className="inv-design-name">{design.name}</p>
                      <button
                        className={`inv-select-btn ${isSelected ? "selected" : ""}`}
                        onClick={() => setSelectedDesign(design.id)}
                      >
                        {isSelected ? "Selected" : "Select"}
                      </button>
                    </div>
                  );
                })}
              </div>
            </section>

            {/* Form */}
            <section className="inv-card">
              <h2 className="inv-card-title">Customize Your Invitation</h2>
              <div className="inv-form-grid">
                <div className="inv-field">
                  <label>BRIDE NAME</label>
                  <input value={form.brideName}
                    onChange={e => updateForm("brideName", e.target.value)} />
                </div>
                <div className="inv-field">
                  <label>GROOM NAME</label>
                  <input value={form.groomName}
                    onChange={e => updateForm("groomName", e.target.value)} />
                </div>
                <div className="inv-field">
                  <label>WEDDING DATE</label>
                  <input type="date" value={form.weddingDate}
                    onChange={e => updateForm("weddingDate", e.target.value)} />
                </div>
                <div className="inv-field">
                  <label>EVENT TYPE</label>
                  <select value={form.eventType}
                    onChange={e => updateForm("eventType", e.target.value)}>
                    {eventTypeOptions.map(opt => (
                      <option key={opt.value} value={opt.value}>{opt.label}</option>
                    ))}
                  </select>
                </div>
                <div className="inv-field">
                  <label>VENUE NAME</label>
                  <input placeholder="e.g. PC Hotel, Crystal Ballroom"
                    value={form.venueName}
                    onChange={e => updateForm("venueName", e.target.value)} />
                </div>
                <div className="inv-field">
                  <label>TIME</label>
                  <input type="time" value={form.time}
                    onChange={e => updateForm("time", e.target.value)} />
                </div>
                <div className="inv-field inv-field-full">
                  <label>ADDITIONAL MESSAGE</label>
                  <textarea rows={3} placeholder="No boxed gifts please..."
                    value={form.message}
                    onChange={e => updateForm("message", e.target.value)} />
                </div>
              </div>
            </section>

            {/* Live preview */}
            <section className="inv-card">
              <h2 className="inv-card-title">Live Preview</h2>
              <div className="inv-live-preview-svg" ref={cardRef}>
                <InvitePreview designId={selectedDesign} props={previewProps} />
              </div>
              <div className="inv-send-buttons">
                <button className="inv-send-btn whatsapp"
                  onClick={() => { setSendMethod("whatsapp"); handleSendAll("whatsapp"); }}>
                  📱 Send via WhatsApp
              </button>
              <button className="inv-send-btn email"
               onClick={() => { setSendMethod("email"); handleSendAll("email"); }}
>
                ✉ Send via Email
              </button>
          </div>
          {sendStatus && <p className="inv-send-status">{sendStatus}</p>}
        </section>
    </div>

          {/* ── Right column ── */ }
  <div className="inv-right">

    {/* Guest list */}
    <section className="inv-card">
      <div className="inv-send-to-header">
        <h2 className="inv-card-title">Send To</h2>
        <button className="inv-select-all" onClick={selectAll}>Select All</button>
      </div>

      <div className="inv-total-guests">
        <span className="inv-total-count">{guests.length}</span>
        <div>
          <p className="inv-total-label">Total Guests</p>
          <p className="inv-total-sub">From your guest list</p>
        </div>
      </div>

      <div className="inv-radio-group">
        {["all", "family", "friend"].map(f => (
          <label key={f}>
            <input type="radio" name="guestFilter"
              checked={guestFilter === f}
              onChange={() => setGuestFilter(f)} />
            {f === "all" ? "All Guests"
              : f === "family" ? "Family Only"
                : "Friends Only"}
          </label>
        ))}
      </div>

      {loadingGuests ? (
        <p style={{ fontSize: 13, color: "#8a7268" }}>Loading guests...</p>
      ) : visibleGuests.length === 0 ? (
        <p style={{ fontSize: 13, color: "#8a7268" }}>
          No guests found. Add guests from your Guest List page.
        </p>
      ) : (
        <ul className="inv-guest-list">
          {visibleGuests.map(guest => (
            <li key={guest.id} className="inv-guest-item">
              <label className="inv-guest-checkbox">
                <input type="checkbox" checked={guest.checked}
                  onChange={() => toggleGuest(guest.id)} />
                {guest.name}
              </label>
              <span className="inv-guest-relation">{guest.group_name}</span>
            </li>
          ))}
        </ul>
      )}
    </section>

    {/* Send summary */}
    <section className="inv-card">
      <div className="inv-summary-row">
        <span>Invitations to Send</span>
        <span className="inv-summary-value">{invitationsToSend}</span>
      </div>
      <div className="inv-summary-row">
        <span>Method Selected</span>
        <span className="inv-summary-method">
          {sendMethod === "whatsapp" ? "📱 WhatsApp" : "✉ Email"}
        </span>
      </div>
      <button className="inv-send-all-btn" onClick={handleSendAll}>
        Send All Invitations
      </button>
    </section>

    {/* RSVP tracking */}
    <section className="inv-card">
      <h2 className="inv-card-title">RSVP Tracking</h2>
      <div className="inv-rsvp-stats">
        <div className="inv-stat sent">
          <p className="inv-stat-label">SENT</p>
          <p className="inv-stat-value">{rsvpStats.sent}</p>
        </div>
        <div className="inv-stat opened">
          <p className="inv-stat-label">OPENED</p>
          <p className="inv-stat-value">{rsvpStats.opened}</p>
        </div>
        <div className="inv-stat confirmed">
          <p className="inv-stat-label">CONFIRMED</p>
          <p className="inv-stat-value">{rsvpStats.confirmed}</p>
        </div>
        <div className="inv-stat declined">
          <p className="inv-stat-label">DECLINED</p>
          <p className="inv-stat-value">{rsvpStats.declined}</p>
        </div>
      </div>

      <table className="inv-rsvp-table">
        <thead>
          <tr>
            <th>Name</th>
            <th>Status</th>
            <th>RSVP</th>
          </tr>
        </thead>
        <tbody>
          {guests.slice(0, 4).map(guest => (
            <tr key={guest.id}>
              <td>{guest.name}</td>
              <td>
                <span className={`inv-status-pill ${guest.opened ? "read" : guest.sent ? "sent" : ""
                  }`}>
                  {guest.opened ? "READ" : guest.sent ? "SENT" : "—"}
                </span>
              </td>
              <td>
                {guest.rsvp
                  ? <span className={`inv-rsvp-pill ${guest.rsvp.toLowerCase()}`}>
                    {guest.rsvp}
                  </span>
                  : "—"}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </section>
  </div>
        </div >
      </main >
    </div >
  );
}