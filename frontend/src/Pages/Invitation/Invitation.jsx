import React, { useMemo, useState, useEffect, useRef } from "react";
import "./Invitation.css";
import FloralHeritageInvite from "./FloralHeritageInvite";
import FloralWhiteInvite from "./FloralWhite";
import GoldenRoyaleInvite from "./GoldenRoyaleInvite";
import MidnightBlueInvite from "./MidnightBlueInvite";
import RoseGoldInvite from "./RoseGoldInvite";
import Papa from "papaparse";
import { toBlob } from "html-to-image";
import { getEvents } from "../../api/EventApi";

const API = "http://localhost:5000/api/guests";
const WA_API = "http://localhost:5000/api/whatsapp";

const invitationDesigns = [
  { id: "floral-heritage", name: "Floral Heritage", theme: "floral" },
  { id: "floral-white", name: "Floral White", theme: "white" },
  { id: "golden-royale", name: "Golden Royale", theme: "gold" },
  { id: "midnight-blue", name: "Midnight Blue", theme: "navy" },
  { id: "rose-gold", name: "Rose Gold", theme: "rose" },
];

function InvitePreview({ designId, props }) {
  switch (designId) {
    case "floral-heritage": return <FloralHeritageInvite {...props} />;
    case "floral-white": return <FloralWhiteInvite {...props} />;
    case "golden-royale": return <GoldenRoyaleInvite {...props} />;
    case "midnight-blue": return <MidnightBlueInvite {...props} />;
    case "rose-gold": return <RoseGoldInvite {...props} />;
    default: return <FloralHeritageInvite {...props} />;
  }
}

const toWhatsAppNumber = (phone = "") => {
  let d = String(phone).replace(/\D/g, "");
  if (d.startsWith("00")) d = d.slice(2);
  if (d.startsWith("92")) return d;
  if (d.startsWith("0")) return "92" + d.slice(1);
  if (d.length === 10 && d.startsWith("3")) return "92" + d;
  return d;
};

const formatTime = (t) => {
  if (!t) return "";
  const [h, m] = t.split(":").map(Number);
  if (isNaN(h)) return t;
  return `${h % 12 || 12}:${String(m).padStart(2, "0")} ${h >= 12 ? "PM" : "AM"}`;
};

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const blobToDataUrl = (blob) =>
  new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onloadend = () => resolve(reader.result);
    reader.onerror = reject;
    reader.readAsDataURL(blob);
  });

const normalizeGuests = (list = []) =>
  list.map((g) => ({
    ...g,
    checked: true,
    sent: Boolean(g.invitation_sent),
    sendError: null,
    opened: false,
    rsvp:
      g.rsvp_status === "confirmed" ? "YES" :
        g.rsvp_status === "declined" ? "NO" : null,
  }));

export default function Invitation() {
  const [selectedDesign, setSelectedDesign] = useState(invitationDesigns[0].id);
  const [guestFilter, setGuestFilter] = useState("all");
  const [guests, setGuests] = useState([]);
  const [loadingGuests, setLoadingGuests] = useState(true);
  const [sendStatus, setSendStatus] = useState("");
  const [sending, setSending] = useState(false);
  const [form, setForm] = useState({
    brideName: "",
    groomName: "",
    weddingDate: "",
    eventType: "",
    venueName: "",
    time: "",
    message: "",
  });
  const [events, setEvents] = useState([]);

  // WhatsApp connection (handled by the backend)
  const [waState, setWaState] = useState({ status: "disconnected", qr: null, error: null });
  const waReady = waState.status === "ready";
  const [linking, setLinking] = useState(false);

  // Manual Guest Entry & CSV Import
  const [guestName, setGuestName] = useState("");
  const [guestPhone, setGuestPhone] = useState("");
  const [guestCategory, setGuestCategory] = useState("family");
  const [addingGuest, setAddingGuest] = useState(false);
  const [guestMessage, setGuestMessage] = useState("");
  const [csvLoading, setCsvLoading] = useState(false);
  const [csvMessage, setCsvMessage] = useState("");
  const [importedFiles, setImportedFiles] = useState([]);
  const [deletingBatchId, setDeletingBatchId] = useState(null);

  const invitationRef = useRef(null);

  const authHeaders = () => ({
    Authorization: `Bearer ${localStorage.getItem("token")}`,
  });
  // Fetch wedding profile and populate invitation fields
useEffect(() => {
  const fetchWeddingProfile = async () => {
    try {
      const token = localStorage.getItem("token");

      if (!token) return;

      const response = await fetch(
        "http://localhost:5000/api/profile",
        {
          method: "GET",
          headers: authHeaders(),
        }
      );

    
const result = await response.json();

console.log("Wedding Profile API Response:", result);

const profile = result.profile;

if (!profile) {
  console.error("Wedding profile data is missing:", result);
  return;
}

setForm((prev) => ({
  ...prev,
  brideName: prev.brideName || profile.bride_name || "",
  groomName: prev.groomName || profile.groom_name || "",
  weddingDate:
    prev.weddingDate ||
    (profile.wedding_date
      ? new Date(profile.wedding_date).toISOString().slice(0, 10)
      : ""),
}));

    } catch (error) {
      console.error("Wedding profile fetch error:", error);
    }
  };
  const fetchEvents = async () => {
  try {
    const token = localStorage.getItem("token");

    const response = await getEvents(token);

    const savedEvents = response.events || [];

    setEvents(savedEvents);

    // Automatically select the first event
    if (savedEvents.length > 0) {
      setForm((prev) => ({
        ...prev,
        eventType: savedEvents[0].event_name,
      }));
    }

  } catch (error) {
    console.error("Error fetching wedding events:", error);
  }
};

  fetchWeddingProfile();
  fetchEvents();
}, []);

  // ───────── WhatsApp connection ─────────
  const fetchWaStatus = async () => {
    try {
      const res = await fetch(`${WA_API}/status`, { headers: authHeaders() });
      const data = await res.json();
      if (res.ok) setWaState({ status: data.status, qr: data.qr, error: data.error });
    } catch (err) {
      console.error("WhatsApp status error:", err);
    }
  };

  const connectWhatsApp = async () => {
    try {
      const res = await fetch(`${WA_API}/connect`, { method: "POST", headers: authHeaders() });
      const data = await res.json();
      if (res.ok) setWaState({ status: data.status, qr: data.qr, error: data.error });
    } catch (err) {
      setSendStatus("Could not reach the server to connect WhatsApp.");
    }
  };

  useEffect(() => {
    if (localStorage.getItem("token")) fetchWaStatus();
  }, []);

  // while connecting, check again every few seconds
  useEffect(() => {
    if (!["starting", "qr", "authenticated"].includes(waState.status)) return;
    const timer = setInterval(fetchWaStatus, 2500);
    return () => clearInterval(timer);
  }, [waState.status]);

  // ───────── Guests ─────────
  const refreshGuests = async () => {
    const response = await fetch(API, { headers: authHeaders() });
    const data = await response.json();
    if (!response.ok) throw new Error(data.message || "Failed to load guests.");
    if (data.success) setGuests(normalizeGuests(data.data));
  };

  const fetchImportedFiles = async () => {
    try {
      if (!localStorage.getItem("token")) return;
      const response = await fetch(`${API}/import`, { headers: authHeaders() });
      const data = await response.json();
      if (!response.ok) throw new Error(data.message || "Failed to load imported files.");
      if (data.success) setImportedFiles(data.data);
    } catch (error) {
      console.error("Error loading imported files:", error);
    }
  };

  useEffect(() => {
    const load = async () => {
      if (!localStorage.getItem("token")) {
        setGuestMessage("Please log in to view your guests.");
        setLoadingGuests(false);
        return;
      }
      try {
        await refreshGuests();
      } catch (error) {
        setGuestMessage(error.message);
      } finally {
        setLoadingGuests(false);
      }
    };
    load();
    fetchImportedFiles();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  const visibleGuests = useMemo(() => {
    if (guestFilter === "all") return guests;
    return guests.filter((g) => g.group_name?.toLowerCase().includes(guestFilter));
  }, [guests, guestFilter]);

  const invitationsToSend = guests.filter((g) => g.checked).length;
  const remainingCount = guests.filter((g) => g.checked && !g.sent).length;

  const updateForm = (field, value) =>
    setForm((prev) => ({ ...prev, [field]: value }));

  const toggleGuest = (id) =>
    setGuests((prev) => prev.map((g) => (g.id === id ? { ...g, checked: !g.checked } : g)));

  const selectAll = () =>
    setGuests((prev) => prev.map((g) => ({ ...g, checked: true })));

  const handleAddGuest = async (e) => {
    e.preventDefault();
    setGuestMessage("");

    if (!localStorage.getItem("token")) {
      setGuestMessage("Please log in first.");
      return;
    }

    setAddingGuest(true);
    try {
      const response = await fetch(API, {
        method: "POST",
        headers: { "Content-Type": "application/json", ...authHeaders() },
        body: JSON.stringify({ name: guestName, phone: guestPhone, group_name: guestCategory }),
      });
      const data = await response.json();
      if (!response.ok) throw new Error(data.message || "Failed to add guest.");

      setGuests((prev) => [...normalizeGuests([data.data]), ...prev]);
      setGuestName("");
      setGuestPhone("");
      setGuestCategory("family");
      setGuestMessage("Guest added successfully!");
    } catch (error) {
      setGuestMessage(error.message);
    } finally {
      setAddingGuest(false);
    }
  };

  const handleCSVImport = (e) => {
    const file = e.target.files[0];
    if (!file) return;

    setCsvMessage("");
    setCsvLoading(true);

    Papa.parse(file, {
      header: true,
      skipEmptyLines: true,
      complete: async (results) => {
        try {
          if (!localStorage.getItem("token")) throw new Error("Please log in first.");

          const importedGuests = results.data.map((guest) => ({
            name: guest.name?.trim() || "",
            phone: guest.phone?.trim() || "",
            group_name: guest.group_name?.trim().toLowerCase() === "friend" ? "friend" : "family",
          }));

          if (!importedGuests.length) throw new Error("The CSV file contains no guests.");

          const response = await fetch(`${API}/import`, {
            method: "POST",
            headers: { "Content-Type": "application/json", ...authHeaders() },
            body: JSON.stringify({ guests: importedGuests, fileName: file.name }),
          });
          const data = await response.json();
          if (!response.ok) throw new Error(data.message || "CSV import failed.");

          await refreshGuests();

          if (data.added > 0 && data.batchId) {
            await fetchImportedFiles();
            setCsvMessage(
              `Import completed! ${data.added} guests added successfully from the uploaded CSV file`
            );
          } else if (data.skipped > 0) {
            setCsvMessage(`${data.skipped} guests are already imported`);
          }
        } catch (error) {
          setCsvMessage(error.message);
        } finally {
          setCsvLoading(false);
          e.target.value = "";
        }
      },
      error: (error) => {
        setCsvMessage(error.message);
        setCsvLoading(false);
        e.target.value = "";
      },
    });
  };

  const handleDeleteImportedFile = async (batchId) => {
    try {
      setDeletingBatchId(batchId);
      const response = await fetch(`${API}/import/${batchId}`, {
        method: "DELETE",
        headers: authHeaders(),
      });
      const data = await response.json();
      if (!response.ok) throw new Error(data.message || "Failed to delete imported guests.");

      setImportedFiles((prev) => prev.filter((f) => f.batchId !== batchId));
      await refreshGuests();
      setCsvMessage("Imported CSV guests deleted successfully.");
    } catch (error) {
      setCsvMessage(error.message);
    } finally {
      setDeletingBatchId(null);
    }
  };

  // ───────── Invitation text and preview ─────────
  const formattedDate = useMemo(() => {
    if (!form.weddingDate) return "";
    const d = new Date(form.weddingDate);
    if (isNaN(d.getTime())) return form.weddingDate;
    return d.toLocaleDateString("en-US", {
      weekday: "long", day: "2-digit", month: "long", year: "numeric",
    });
  }, [form.weddingDate]);

  const eventLabel = form.eventType || "";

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

  // Caption sent together with the card image
  const buildMessage = (guestFirstName) =>
    [
      `Dear ${guestFirstName},`,
      "",
      "Assalamu Alaikum,",
      `${form.brideName} & ${form.groomName} warmly invite you to their ${eventLabel} ceremony.`,
      "",
      formattedDate,
      form.time ? `Time: ${formatTime(form.time)}` : null,
      form.venueName ? `Venue: ${form.venueName}` : null,
      form.message ? "" : null,
      form.message || null,
    ]
      .filter((line) => line !== null)
      .join("\n");

  const validateInvitation = () => {
    if (
      !form.brideName.trim() ||
      !form.groomName.trim() ||
      !form.weddingDate ||
      !form.eventType ||
      !form.venueName.trim() ||
      !form.time
    ) {
      setSendStatus("Please fill in all required invitation fields.");
      return false;
    }
    return true;
  };

  const makeInvitationBlob = async (pixelRatio = 2) => {
    const invitationSvg = invitationRef.current?.querySelector("svg");
    if (!invitationSvg) throw new Error("Invitation SVG not found.");

    const blob = await toBlob(invitationSvg, {
      width: 760,
      height: 1080,
      pixelRatio,
      cacheBust: true,
      style: { width: "760px", height: "1080px" },
    });
    if (!blob) throw new Error("Could not generate invitation image.");
    return blob;
  };

  // ───────── AUTOMATIC sending (through the backend) ─────────
  const sendAutomatically = async (list) => {
    if (sending) return;
    if (!validateInvitation()) return;
    if (!list.length) {
      setSendStatus("No guests to send to.");
      return;
    }

    setSending(true);
    let ok = 0;
    let failed = 0;

    try {
      const image = await blobToDataUrl(await makeInvitationBlob(1.5));

      for (let i = 0; i < list.length; i++) {
        const guest = list[i];
        setSendStatus(`Sending ${i + 1} of ${list.length}: ${guest.name}...`);

        try {
          const firstName = guest.name?.trim().split(" ")[0] || "Guest";
          const res = await fetch(`${WA_API}/send`, {
            method: "POST",
            headers: { "Content-Type": "application/json", ...authHeaders() },
            body: JSON.stringify({
              phone: guest.phone,
              image,
              message: buildMessage(firstName),
            }),
          });
          const data = await res.json();
          if (!res.ok) throw new Error(data.message || "Failed to send");

          ok++;
          setGuests((prev) =>
            prev.map((g) => (g.id === guest.id ? { ...g, sent: true, sendError: null } : g))
          );
        } catch (err) {
          failed++;
          setGuests((prev) =>
            prev.map((g) => (g.id === guest.id ? { ...g, sendError: err.message } : g))
          );
        }

        // pause 4 to 8 seconds between guests so WhatsApp does not see a burst
        if (i < list.length - 1) await sleep(4000 + Math.random() * 4000);
      }

      setSendStatus(
        `Finished: ${ok} sent${failed ? `, ${failed} failed (hover over "Failed" to see why)` : ""}.`
      );
    } catch (err) {
      console.error(err);
      setSendStatus("Could not create the invitation image. Please try again.");
    } finally {
      setSending(false);
    }
  };

  // ───────── MANUAL fallback (text + card copied to clipboard) ─────────
  const openWhatsAppManually = async (guest) => {
    if (!validateInvitation()) return;

    const number = toWhatsAppNumber(guest.phone);
    if (number.length < 10) {
      setSendStatus(`${guest.name}'s number (${guest.phone}) does not look valid.`);
      return;
    }

    let imageCopied = false;
    try {
      const blob = await makeInvitationBlob();
      await navigator.clipboard.write([new ClipboardItem({ "image/png": blob })]);
      imageCopied = true;
    } catch (err) {
      console.error("Could not copy invitation image:", err);
    }

    const firstName = guest.name?.trim().split(" ")[0] || "Guest";
    window.open(
      `https://wa.me/${number}?text=${encodeURIComponent(buildMessage(firstName))}`,
      "_blank"
    );

    setGuests((prev) => prev.map((g) => (g.id === guest.id ? { ...g, sent: true } : g)));
    setSendStatus(
      imageCopied
        ? `Card copied. In ${guest.name}'s chat press Ctrl+V to attach it, then send. (Connect WhatsApp above to send automatically.)`
        : `WhatsApp opened for ${guest.name}. Use the download button to attach the card.`
    );
  };

  // Row button: automatic when connected, otherwise manual
  const sendToGuest = (guest) => {
    if (waReady) sendAutomatically([guest]);
    else openWhatsAppManually(guest);
  };

  // Main button: sends to every selected guest who has not been sent yet
  // Starts WhatsApp and waits until the QR is scanned
  const waitForWhatsApp = async () => {
    let path = "connect";
    let method = "POST";
    const deadline = Date.now() + 2 * 60 * 1000;

    while (Date.now() < deadline) {
      const res = await fetch(`${WA_API}/${path}`, { method, headers: authHeaders() });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message || "Could not connect WhatsApp.");

      setWaState({ status: data.status, qr: data.qr, error: data.error });
      if (data.status === "ready") return;
      if (data.status === "error" || data.status === "disconnected") {
        throw new Error(data.error || "WhatsApp disconnected. Please try again.");
      }

      path = "status";
      method = "GET";
      await sleep(2000);
    }
    throw new Error("QR was not scanned in time. Click Send again.");
  };

  const handleSendAll = async () => {
    if (linking || sending || !validateInvitation()) return;

    const selected = guests.filter((g) => g.checked && !g.sent);
    if (!selected.length) {
      setSendStatus("All selected guests have already been sent an invitation.");
      return;
    }

    setLinking(true);
    setSendStatus("Connecting to WhatsApp...");
    try {
      await waitForWhatsApp();
    } catch (err) {
      setSendStatus(err.message);
      return;
    } finally {
      setLinking(false);
    }

    await sendAutomatically(selected);
  };

  // Download the card, or open the phone's share sheet
  const handleShareImage = async () => {
    if (!validateInvitation()) return;

    try {
      const blob = await makeInvitationBlob();
      const file = new File([blob], "Wedding-Invitation.png", { type: "image/png" });

      if (navigator.share && navigator.canShare && navigator.canShare({ files: [file] })) {
        await navigator.share({ files: [file] });
        setSendStatus("Invitation image is ready to share.");
      } else {
        const link = document.createElement("a");
        link.href = URL.createObjectURL(blob);
        link.download = "Wedding-Invitation.png";
        link.click();
        setTimeout(() => URL.revokeObjectURL(link.href), 1000);
        setSendStatus("Invitation image downloaded.");
      }
    } catch (error) {
      if (error.name === "AbortError") return;
      console.error("Invitation image error:", error);
      setSendStatus("Unable to create the invitation image. Please try again.");
    }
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
            <section className="inv-card">
              <h2 className="inv-card-title">Choose Your Invitation Design</h2>
              <div className="inv-design-grid">
                {invitationDesigns.map((design) => {
                  const isSelected = selectedDesign === design.id;
                  return (
                    <div
                      key={design.id}
                      className={`inv-design-option ${isSelected ? "selected" : ""}`}
                    >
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

            <section className="inv-card">
              <h2 className="inv-card-title">Customize Your Invitation</h2>
              <div className="inv-form-grid">
                <div className="inv-field">
                  <label>BRIDE NAME</label>
                  <input value={form.brideName} onChange={(e) => updateForm("brideName", e.target.value)} />
                </div>
                <div className="inv-field">
                  <label>GROOM NAME</label>
                  <input value={form.groomName} onChange={(e) => updateForm("groomName", e.target.value)} />
                </div>
                <div className="inv-field">
                  <label>WEDDING DATE</label>
                  <input type="date" value={form.weddingDate} onChange={(e) => updateForm("weddingDate", e.target.value)} />
                </div>
                <div className="inv-field">
  <label>EVENT TYPE</label>

  <select
    value={form.eventType}
    onChange={(e) => updateForm("eventType", e.target.value)}
  >
    {events.length === 0 && (
      <option value="">No events available</option>
    )}

    {events.map((event) => (
      <option key={event.id} value={event.event_name}>
        {event.event_name}
      </option>
    ))}
  </select>
</div>
                <div className="inv-field">
                  <label>VENUE NAME</label>
                  <input
                    placeholder="e.g. PC Hotel, Crystal Ballroom"
                    value={form.venueName}
                    onChange={(e) => updateForm("venueName", e.target.value)}
                  />
                </div>
                <div className="inv-field">
                  <label>TIME</label>
                  <input type="time" value={form.time} onChange={(e) => updateForm("time", e.target.value)} />
                </div>
                <div className="inv-field inv-field-full">
                  <label>ADDITIONAL MESSAGE</label>
                  <textarea
                    rows={3}
                    placeholder="No boxed gifts please..."
                    value={form.message}
                    onChange={(e) => updateForm("message", e.target.value)}
                  />
                </div>
              </div>
            </section>

            <section className="inv-card">
              <h2 className="inv-card-title">Live Preview</h2>
              <div className="inv-live-preview-svg" ref={invitationRef}>
                <InvitePreview designId={selectedDesign} props={previewProps} />
              </div>

              {sendStatus && <p className="inv-send-status text-center">{sendStatus}</p>}
            </section>
          </div>

          {/* ── Right column ── */}
          <div className="inv-right">




            {/* Add Guest Manually */}
            <section className="inv-card inv-add-guest">
              <h2 className="inv-card-title">Add Guests</h2>

              <div className="inv-guest-form">
                <div className="inv-form-group">
                  <label>Guest Name</label>
                  <input
                    type="text"
                    placeholder="Enter guest name"
                    value={guestName}
                    onChange={(e) => setGuestName(e.target.value)}
                  />
                </div>

                <div className="inv-form-group">
                  <label>Contact Number</label>
                  <input
                    type="tel"
                    placeholder="03001234567 or 923001234567"
                    value={guestPhone}
                    onChange={(e) => setGuestPhone(e.target.value)}
                  />
                </div>

                <div className="inv-form-group">
                  <label>Guest Category</label>
                  <select value={guestCategory} onChange={(e) => setGuestCategory(e.target.value)}>
                    <option value="family">Family</option>
                    <option value="friend">Friends</option>
                  </select>
                </div>

                <button
                  type="button"
                  className="inv-add-guest-btn"
                  onClick={handleAddGuest}
                  disabled={addingGuest}
                >
                  {addingGuest ? "Adding..." : "+ Add Guest"}
                </button>

                {guestMessage && <p className="inv-guest-message">{guestMessage}</p>}
              </div>

              <div className="inv-csv-section">
                <div>
                  <h3>Import Guests</h3>
                  <p>Upload a CSV file to add multiple guests at once.</p>
                </div>

                <label className="inv-csv-btn">
                  {csvLoading ? "Importing..." : "📁 Upload CSV"}
                  <input
                    type="file"
                    accept=".csv,text/csv"
                    onChange={handleCSVImport}
                    disabled={csvLoading}
                    hidden
                  />
                </label>
              </div>
              {csvMessage && <p className="inv-guest-message">{csvMessage}</p>}

              {importedFiles.map((file) => (
                <div className="inv-imported-file" key={file.batchId}>
                  <span>{file.fileName}</span>
                  <button
                    type="button"
                    onClick={() => handleDeleteImportedFile(file.batchId)}
                    disabled={deletingBatchId === file.batchId}
                    aria-label={`Delete ${file.fileName}`}
                  >
                    {deletingBatchId === file.batchId ? "..." : "×"}
                  </button>
                </div>
              ))}
            </section>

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
                {["all", "family", "friend"].map((f) => (
                  <label key={f}>
                    <input
                      type="radio"
                      name="guestFilter"
                      checked={guestFilter === f}
                      onChange={() => setGuestFilter(f)}
                    />
                    {f === "all" ? "All Guests" : f === "family" ? "Family Only" : "Friends Only"}
                  </label>
                ))}
              </div>

              {loadingGuests ? (
                <p style={{ fontSize: 13, color: "#8a7268" }}>Loading guests...</p>
              ) : visibleGuests.length === 0 ? (
                <p style={{ fontSize: 13, color: "#8a7268" }}>
                  No guests found. Add guests using the form above or import a CSV file.
                </p>
              ) : (
                <ul className="inv-guest-list">
                  {visibleGuests.map((guest) => (
                    <li key={guest.id} className="inv-guest-item">
                      <div className="inv-guest-info">
                        <label className="inv-guest-checkbox">
                          <input
                            type="checkbox"
                            checked={guest.checked}
                            onChange={() => toggleGuest(guest.id)}
                          />
                          {guest.name}
                        </label>
                        <span className="inv-guest-phone">{guest.phone}</span>
                      </div>

                      <div className="inv-guest-actions">
                        <span className="inv-guest-relation">{guest.group_name}</span>

                      </div>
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
                <span>Method</span>
                <span className="inv-summary-method">
                  📱 WhatsApp {waReady ? "(automatic)" : "(manual)"}
                </span>
              </div>
              <button
                className="inv-send-all-btn"
                onClick={handleSendAll}
                disabled={sending || linking}
              >
                {sending
                  ? "Sending..."
                  : linking
                    ? "Waiting for WhatsApp..."
                    : remainingCount > 0
                      ? `Send Invitations (${remainingCount} left)`
                      : "All Invitations Sent ✓"}
              </button>

              {waState.status === "qr" && waState.qr && (
                <div style={{ textAlign: "center" }}>
                  <img src={waState.qr} alt="WhatsApp QR code" width={240} />
                  <p>WhatsApp → Linked devices → Link a device</p>
                </div>
              )}

              {sendStatus && <p className="inv-send-status">{sendStatus}</p>}
            </section>
          </div>
        </div>
      </main>
    </div>
  );
}