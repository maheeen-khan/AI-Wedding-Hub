import React, { useMemo, useState, useEffect, useRef } from "react";
import "./Invitation.css";
import FloralHeritageInvite from "./FloralHeritageInvite";
import FloralWhiteInvite from "./FloralWhite";
import GoldenRoyaleInvite from "./GoldenRoyaleInvite";
import MidnightBlueInvite from "./MidnightBlueInvite";
import RoseGoldInvite from "./RoseGoldInvite";
import Papa from "papaparse";
import { toBlob } from "html-to-image";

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
  const [form, setForm] = useState({
    brideName: "",
    groomName: "",
    weddingDate: "",
    eventType: "barat",
    venueName: "",
    time: "",
    message: "",
  });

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

  // Fetch guests from backend
  // Replace 1 with real logged-in user id from auth context once auth is wired
  // Fetch guests belonging to the logged-in user
  useEffect(() => {
    const fetchGuests = async () => {
      const token = localStorage.getItem("token");

      if (!token) {
        setGuestMessage("Please log in to view your guests.");
        setLoadingGuests(false);
        return;
      }

      try {
        const response = await fetch(
          "http://localhost:5000/api/guests",
          {
            headers: {
              Authorization: `Bearer ${token}`,
            },
          }
        );

        const data = await response.json();

        if (!response.ok) {
          throw new Error(data.message || "Failed to load guests.");
        }

        if (data.success) {
          setGuests(
            data.data.map(g => ({
              ...g,
              checked: true,
              sent: false,
              opened: false,
            }))
          );
        }
      } catch (error) {
        setGuestMessage(error.message);
      } finally {
        setLoadingGuests(false);
      }
    };

    fetchGuests();
    fetchImportedFiles();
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


  // Add Guest Manually
  const handleAddGuest = async (e) => {
    e.preventDefault();

    setGuestMessage("");

    const token = localStorage.getItem("token");

    if (!token) {
      setGuestMessage("Please log in first.");
      return;
    }

    setAddingGuest(true);

    try {
      const response = await fetch(
        "http://localhost:5000/api/guests",
        {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            Authorization: `Bearer ${token}`,
          },
          body: JSON.stringify({
            name: guestName,
            phone: guestPhone,
            group_name: guestCategory,
          }),
        }
      );

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.message || "Failed to add guest.");
      }

      setGuests(prev => [
        {
          ...data.data,
          checked: true,
          sent: false,
          opened: false,
        },
        ...prev,
      ]);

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


  // Import Guests from CSV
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
          const token = localStorage.getItem("token");

          if (!token) {
            throw new Error("Please log in first.");
          }

          const importedGuests = results.data.map(guest => ({
            name: guest.name?.trim() || "",
            phone: guest.phone?.trim() || "",
            group_name:
              guest.group_name?.trim().toLowerCase() === "friend"
                ? "friend"
                : "family",
          }));

          if (!importedGuests.length) {
            throw new Error("The CSV file contains no guests.");
          }

          const response = await fetch(
            "http://localhost:5000/api/guests/import",
            {
              method: "POST",
              headers: {
                "Content-Type": "application/json",
                Authorization: `Bearer ${token}`,
              },
              body: JSON.stringify({
                guests: importedGuests,
                fileName: file.name,
              }),
            }
          );

          const data = await response.json();

          if (!response.ok) {
            throw new Error(data.message || "CSV import failed.");
          }

          // Refresh the guest list from MySQL
          const guestsResponse = await fetch(
            "http://localhost:5000/api/guests",
            {
              headers: {
                Authorization: `Bearer ${token}`,
              },
            }
          );

          const guestsData = await guestsResponse.json();

          if (!guestsResponse.ok) {
            throw new Error("Guests imported, but refreshing the list failed.");
          }

          if (guestsData.success) {
            setGuests(
              guestsData.data.map(g => ({
                ...g,
                checked: true,
                sent: false,
                opened: false,
              }))
            );
          }

          if (response.ok) {
            if (data.added > 0 && data.batchId) {
              // Load uploaded CSV filenames from MySQL
              await fetchImportedFiles();

              setCsvMessage(
                `Import completed! ${data.added} guests added successfully from the uploaded CSV file`
              );
            } else if (data.skipped > 0) {
              setCsvMessage(
                `${data.skipped} guests are already imported`
              );
            }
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
      const token = localStorage.getItem("token");

      setDeletingBatchId(batchId);

      const response = await fetch(
        `http://localhost:5000/api/guests/import/${batchId}`,
        {
          method: "DELETE",
          headers: {
            Authorization: `Bearer ${token}`
          }
        }
      );

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.message || "Failed to delete imported guests.");
      }

      setImportedFiles(prev =>
        prev.filter(file => file.batchId !== batchId)
      );

      // Refresh guest list from database
      const guestsResponse = await fetch(
        "http://localhost:5000/api/guests",
        {
          headers: {
            Authorization: `Bearer ${token}`
          }
        }
      );

      const guestsData = await guestsResponse.json();

      if (!guestsResponse.ok) {
        throw new Error("Guests deleted, but refreshing the list failed.");
      }

      if (guestsData.success) {
        setGuests(
          guestsData.data.map(g => ({
            ...g,
            checked: true,
            sent: false,
            opened: false
          }))
        );
      }

      setCsvMessage("Imported CSV guests deleted successfully.");

    } catch (error) {
      setCsvMessage(error.message);
    } finally {
      setDeletingBatchId(null);
    }
  };

  const fetchImportedFiles = async () => {
    try {
      const token = localStorage.getItem("token");

      if (!token) return;

      const response = await fetch(
        "http://localhost:5000/api/guests/import",
        {
          headers: {
            Authorization: `Bearer ${token}`,
          },
        }
      );

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.message || "Failed to load imported files.");
      }

      if (data.success) {
        setImportedFiles(data.data);
      }
    } catch (error) {
      console.error("Error loading imported files:", error);
    }
  };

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

  const handleSendAll = async (method = sendMethod) => {
    if (
      !form.brideName.trim() ||
      !form.groomName.trim() ||
      !form.weddingDate ||
      !form.eventType ||
      !form.venueName.trim() ||
      !form.time
    ) {
      setSendStatus("Please fill in all required invitation fields.");
      return;
    }

    const selected = guests.filter(g => g.checked);

    if (!selected.length) {
      setSendStatus("Select at least one guest.");
      return;
    }

    try {
      if (!invitationRef.current) {
        throw new Error("Invitation preview not found.");
      }

      const invitationSvg = invitationRef.current.querySelector("svg");

      if (!invitationSvg) {
        throw new Error("Invitation SVG not found.");
      }

      const blob = await toBlob(invitationSvg, {
        width: 760,
        height: 1080,
        pixelRatio: 2,
        cacheBust: true,
        style: {
          width: "760px",
          height: "1080px",
        },
      });

      if (!blob) {
        throw new Error("Could not generate invitation image.");
      }

      const file = new File(
        [blob],
        "Wedding-Invitation.png",
        { type: "image/png" }
      );

      if (
        navigator.share &&
        navigator.canShare &&
        navigator.canShare({ files: [file] })
      ) {
        await navigator.share({
          files: [file],
        });

        setSendStatus("Invitation image is ready to share.");
      } else {
        const link = document.createElement("a");
        link.href = URL.createObjectURL(blob);
        link.download = "Wedding-Invitation.png";
        link.click();

        setTimeout(() => URL.revokeObjectURL(link.href), 1000);

        setSendStatus(
          "Invitation image downloaded. Attach it to your WhatsApp message."
        );
      }
    } catch (error) {
      if (error.name === "AbortError") return;

      console.error("Invitation image error:", error);
      setSendStatus("Unable to share invitation image. Please try again.");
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
              <div className="inv-live-preview-svg" ref={invitationRef}>
                <InvitePreview designId={selectedDesign} props={previewProps} />
              </div>
              <div className="inv-send-buttons">
                <button className="inv-send-btn whatsapp"
                  onClick={() => { setSendMethod("whatsapp"); handleSendAll("whatsapp"); }}>
                  📱 Send via WhatsApp
                </button>
              </div>
              {sendStatus && <p className="inv-send-status text-center">{sendStatus}</p>}
            </section>
          </div>
          {sendStatus && <p className="inv-send-status">{sendStatus}</p>}
        </section>
    </div>

          {/* ── Right column ── */ }
  <div className="inv-right">


            {/* ── Add Guest Manually ── */}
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
                    placeholder="923001234567"
                    value={guestPhone}
                    onChange={(e) => setGuestPhone(e.target.value)}
                  />
                </div>

                <div className="inv-form-group">
                  <label>Guest Category</label>
                  <select
                    value={guestCategory}
                    onChange={(e) => setGuestCategory(e.target.value)}
                  >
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

                {guestMessage && (
                  <p className="inv-guest-message">{guestMessage}</p>
                )}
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
              {csvMessage && (
                <p className="inv-guest-message">
                  {csvMessage}
                </p>
              )}

              {importedFiles.map(file => (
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
                  No guests found. Add guests using the form above or import a CSV file.
                </p>
              ) : (
                <ul className="inv-guest-list">
                  {visibleGuests.map(guest => (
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

                        <span className="inv-guest-phone">
                          {guest.phone}
                        </span>
                      </div>

                      <span className="inv-guest-relation">
                        {guest.group_name}
                      </span>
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
          </div>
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