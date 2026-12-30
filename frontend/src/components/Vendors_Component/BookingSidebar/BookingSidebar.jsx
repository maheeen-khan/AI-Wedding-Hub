import React, { useState, useEffect  } from "react";
import { useNavigate } from "react-router-dom";
import {
  Calendar,
  Users2,
  MessageCircle,
  ShieldCheck,
  CalendarCheck,
} from "lucide-react";
import "./BookingSidebar.css";

export default function BookingSidebar({ booking, onBookNow ,vendorId}) {
  const navigate = useNavigate();
  const [openingChat, setOpeningChat] = useState(false);

  const openChat = async () => {
    const token = localStorage.getItem("token");
    if (!token) return alert("Please log in to chat.");

    setOpeningChat(true);
    try {
      const res = await fetch("http://localhost:5000/api/chat/conversations", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Authorization: `Bearer ${token}`,
        },
        body: JSON.stringify({ vendor_id: vendorId }),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message || "Could not open chat");
      navigate(`/client/messages?c=${data.id}`);
    } catch (err) {
      alert(err.message);
    } finally {
      setOpeningChat(false);
    }
  };
  const [values, setValues] = useState({
  eventType: "",
  eventDate: "",
  guestCount: "",
  notes: "",
});

const [events, setEvents] = useState([]);
const [submitting, setSubmitting] = useState(false);

useEffect(() => {
  const fetchBookingData = async () => {
    const token = localStorage.getItem("token");

    if (!token) return;

    try {
      // Fetch saved wedding profile
      const profileResponse = await fetch(
        "http://localhost:5000/api/profile",
        {
          headers: {
            Authorization: `Bearer ${token}`,
          },
        }
      );

      const profileData = await profileResponse.json();

      if (!profileResponse.ok) {
        throw new Error(profileData.message || "Failed to fetch profile");
      }

      const profile = profileData.profile;

      if (profile) {
        setValues((prev) => ({
          ...prev,
          eventDate: profile.wedding_date
            ? String(profile.wedding_date).slice(0, 10)
            : "",
          guestCount: profile.guest_count || "",
        }));
      }

      // Fetch all events saved for this wedding profile
      const eventsResponse = await fetch(
        "http://localhost:5000/api/events",
        {
          headers: {
            Authorization: `Bearer ${token}`,
          },
        }
      );

      const eventsData = await eventsResponse.json();

      if (!eventsResponse.ok) {
        throw new Error(eventsData.message || "Failed to fetch events");
      }

      const savedEvents = eventsData.events || [];

      setEvents(savedEvents);

      // Automatically select the first saved event
      if (savedEvents.length > 0) {
        setValues((prev) => ({
          ...prev,
          eventType: savedEvents[0].event_name,
        }));
      }
    } catch (error) {
      console.error("Booking profile fetch error:", error);
    }
  };

  fetchBookingData();
}, []);

 

  
const handleSubmit = async (e) => {
  e.preventDefault();

  if (submitting) return;

  setSubmitting(true);

  try {
    await onBookNow?.({
      eventType: values.eventType,
      eventDate: values.eventDate,
      guestCount: Number(values.guestCount),
      notes: values.notes,
    });
  } catch (error) {
    console.error("Booking submission failed:", error);
    alert(error.message || "Failed to submit booking.");
  } finally {
    setSubmitting(false);
  }
};


  return (
    <aside className="vp-booking">
      {/* Price */}
      <div className="vp-booking__price-block">
        <p className="vp-booking__price-label">
          {booking?.priceLabel || "Starting from"}
        </p>
        <p className="vp-booking__price-value">
          {booking?.priceValue || "PKR 500 / guest"}
        </p>
      </div>

      {/* Booking Form */}
      <form onSubmit={handleSubmit} className="vp-booking__form">
        {/* Event Type */}
        

{/* Event Type */}
<div className="vp-booking__field">
  <label>Event Type</label>

  <div className="vp-booking__select-wrap">
    <select
      value={values.eventType}
      onChange={(e) =>
        setValues((prev) => ({
          ...prev,
          eventType: e.target.value,
        }))
      }
      required
    >
      <option value="">Select event type</option>

      {events.map((event) => (
        <option key={event.id} value={event.event_name}>
          {event.event_name}
        </option>
      ))}
    </select>
  </div>
</div>

{/* Event Date */}
<div className="vp-booking__field">
  <label>Event Date</label>

  <div className="vp-booking__input-icon-wrap">
    <Calendar size={15} className="vp-booking__input-icon" />

    <input
      type="date"
      value={values.eventDate}
      onChange={(e) =>
        setValues((prev) => ({
          ...prev,
          eventDate: e.target.value,
        }))
      }
      required
    />
  </div>
</div>

{/* Number of Guests */}
<div className="vp-booking__field">
  <label>Number of Guests</label>

  <div className="vp-booking__input-icon-wrap">
    <Users2 size={15} className="vp-booking__input-icon" />

    <input
      type="number"
      min="1"
      placeholder="Enter number of guests"
      value={values.guestCount}
      onChange={(e) =>
        setValues((prev) => ({
          ...prev,
          guestCount: e.target.value,
        }))
      }
      required
    />
  </div>
</div>

{/* Additional Notes */}
<div className="vp-booking__field">
  <label>Additional Notes</label>

  <textarea
    rows={3}
    placeholder="Tell us anything else..."
    value={values.notes}
    onChange={(e) =>
      setValues((prev) => ({
        ...prev,
        notes: e.target.value,
      }))
    }
  />
</div>




        {/* Book Now */}
        <button
          type="submit"
          className="vp-booking__primary-btn"
          disabled={submitting}
        >
          {submitting ? "Sending..." : "Book Now"}
        </button>

        {/* WhatsApp */}
        <a
          href="https://wa.me/"
          target="_blank"
          rel="noopener noreferrer"
          className="vp-booking__whatsapp-btn"
        >
          <MessageCircle size={16} />
          WhatsApp Inquiry
        </a>
        
        {/* Cancellation Note */}
        <p className="vp-booking__note">
          <ShieldCheck size={14} />
          {booking?.cancellationNote ||
            "Free cancellation up to 7 days before the event."}
        </p>
      </form>
    </aside>
  );
}