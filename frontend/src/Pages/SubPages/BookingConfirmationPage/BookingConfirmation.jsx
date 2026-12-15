import { useState, useEffect } from "react";
import { Link, useParams } from "react-router-dom";
import {
    CheckCircleFill,
    ClipboardCheck,
    ArrowRight,
} from "react-bootstrap-icons";

import "./BookingConfirmation.css";

const CATEGORY_LABELS = {
    venue: "Venue",
    catering: "Catering",
    photography: "Photography",
    decor: "Decor",
    makeup: "Makeup",
    "car-rental": "Car Rental",
};

const STATUS_LABELS = {
    pending: "Pending Vendor Confirmation",
    confirmed: "Confirmed by Vendor",
    declined: "Declined by Vendor",
    cancelled: "Cancelled",
    completed: "Completed",
};

// MySQL DATE arrives as "2026-12-15T00:00:00.000Z"; parse only the date part
const formatDate = (value) => {
    if (!value) return "-";
    const d = new Date(`${String(value).slice(0, 10)}T00:00:00`);
    return d.toLocaleDateString("en-US", {
        year: "numeric",
        month: "long",
        day: "numeric",
    });
};

const BookingConfirmation = () => {
    const { id } = useParams();
    const [booking, setBooking] = useState(null);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState("");

    useEffect(() => {
        const token = localStorage.getItem("token"); // use the same key as login

        fetch(`http://localhost:5000/api/bookings/${id}`, {
            headers: token ? { Authorization: `Bearer ${token}` } : {},
        })
            .then(async (res) => {
                const data = await res.json();
                if (!res.ok) throw new Error(data.message || "Could not load booking");
                setBooking(data);
            })
            .catch((err) => setError(err.message))
            .finally(() => setLoading(false));
    }, [id]);

    return (
        <>
            {/* Header */}
            <header className="ww-header">
                <div className="container ww-header-inner">
                    <span className="ww-logo">WeddingHub</span>
                    <div className="ww-user">
                        <div className="ww-user-text">
                            <span className="ww-user-name">Zainab Ahmed</span>
                            <span className="ww-user-tag">PREMIUM MEMBER</span>
                        </div>
                        <div className="ww-avatar">
                            <i className="bi bi-person-fill"></i>
                        </div>
                    </div>
                </div>
            </header>

            <div className="booking-success-page" style={{ marginTop: "60px" }}>
                <div className="success-card">
                    {loading && <p className="subtitle">Loading your booking...</p>}

                    {!loading && error && (
                        <>
                            <h2>Something went wrong</h2>
                            <p className="subtitle">{error}</p>
                            <div className="buttons">
                                <Link to="/vendors" className="btn-outline">
                                    Back to Vendors
                                </Link>
                            </div>
                        </>
                    )}

                    {!loading && booking && (
                        <>
                            {/* Icon */}
                            <div className="success-icon">
                                <CheckCircleFill size={40} />
                            </div>

                            {/* Heading */}
                            <h2>Booking Request Sent!</h2>
                            <p className="subtitle">
                                Your request has been sent to the vendor. You will be
                                notified once they confirm.
                            </p>

                            {/* Status */}
                            <div className="status-pill">
                                <i className="bi bi-clock-history me-2"></i>
                                Status: {STATUS_LABELS[booking.status] || booking.status}
                            </div>

                            {/* Summary */}
                            <div className="summary-card">
                                <h6 className="summary-heading">
                                    <ClipboardCheck size={16} style={{ marginRight: "6px" }} />
                                    Booking Summary
                                </h6>

                                <div className="summary-row">
                                    <span>Vendor Name</span>
                                    <strong>{booking.vendor_name}</strong>
                                </div>

                                <div className="summary-row">
                                    <span>Category</span>
                                    <strong>
                                        {CATEGORY_LABELS[booking.category] || booking.category}
                                    </strong>
                                </div>

                                <div className="summary-row">
                                    <span>Event</span>
                                    <strong>{booking.event_type || "-"}</strong>
                                </div>

                                <div className="summary-row">
                                    <span>Date</span>
                                    <strong>{formatDate(booking.event_date)}</strong>
                                </div>

                                <div className="summary-row">
                                    <span>Guest Count</span>
                                    <strong>{booking.guests ?? "-"}</strong>
                                </div>

                                {booking.note && (
                                    <div className="summary-row note">
                                        <span>Special Note</span>
                                        <strong>"{booking.note}"</strong>
                                    </div>
                                )}
                            </div>

                            {/* Steps */}
                            <div className="steps">
                                <h4>What Happens Next?</h4>

                                <div className="step-container">
                                    <div className="step">
                                        <div className="circle">1</div>
                                        <p>Vendor reviews your request</p>
                                    </div>

                                    <div className="step">
                                        <div className="circle">2</div>
                                        <p>You get notified of confirmation</p>
                                    </div>

                                    <div className="step">
                                        <div className="circle">3</div>
                                        <p>Proceed to next vendor</p>
                                    </div>
                                </div>
                            </div>

                            {/* Buttons */}
                            <div className="buttons">
                                <Link to="/vendors" className="btn-outline">
                                    Back to Vendors
                                </Link>

                                <Link to="/planning" className="btn-filled">
                                    Continue Planning <ArrowRight />
                                </Link>
                            </div>

                            <p className="assistant-text">
                                Need help? Chat with our AI Assistant.
                            </p>
                        </>
                    )}
                </div>

                {/* Floating action button */}
                <button
                    type="button"
                    className="ww-fab"
                    aria-label="AI Assistant"
                    title="Need Wedding Ideas? Ask AI"
                >
                    <i className="bi bi-stars"></i>
                </button>
            </div>
        </>
    );
};

export default BookingConfirmation;