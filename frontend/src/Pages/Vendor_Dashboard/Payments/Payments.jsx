import React, { useState, useEffect, useCallback } from "react";
import { useNavigate } from "react-router-dom";
import Sidebar from "../../../components/Vendor_Dashboard_Component/Sidebar";
import Navbar from "../../../components/Vendor_Dashboard_Component/Navbar";
import Table from "../../../components/Vendor_Dashboard_Component/Table";
import "../../../components/Vendor_Dashboard_Component/Cards.css"; // stat-card styles
import "../VendorDashboard/VendorDashboard.css";
import './Payment.css'

const API_BASE = "http://localhost:5000/api/vendors/dashboard";
const AVATAR_COLORS = ["aa", "hs", "mb", "uf"];

/* ---------- helpers ---------- */
async function request(path, { method = "GET", body } = {}) {
  const token = localStorage.getItem("token");
  const res = await fetch(`${API_BASE}${path}`, {
    method,
    headers: {
      Authorization: `Bearer ${token}`,
      ...(body ? { "Content-Type": "application/json" } : {}),
    },
    body: body ? JSON.stringify(body) : undefined,
  });

  let data = null;
  try {
    data = await res.json();
  } catch {
    /* empty response */
  }
  if (!res.ok) throw new Error(data?.message || `Request failed (${res.status})`);
  return data;
}

const initials = (name = "") =>
  name.split(" ").filter(Boolean).map((w) => w[0]).join("").toUpperCase().slice(0, 2);
const fmtDate = (d) => (d ? new Date(d).toLocaleDateString() : "-");
const pkr = (n) => `PKR ${Number(n || 0).toLocaleString("en-PK")}`;

const EMPTY_FORM = { booking_id: "", amount: "", status: "pending" };

export default function Payments() {
  const navigate = useNavigate();
  const [sidebarOpen, setSidebarOpen] = useState(false);
  const [payments, setPayments] = useState([]);
  const [bookings, setBookings] = useState([]); // used by the "Add payment" form
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const [showForm, setShowForm] = useState(false);
  const [form, setForm] = useState(EMPTY_FORM);
  const [saving, setSaving] = useState(false);

  /* ---------- load data ---------- */
  const fetchAll = useCallback(async () => {
    try {
      const [pay, book] = await Promise.all([request("/payments"), request("/bookings")]);
      setPayments(pay);
      // payments only make sense for bookings the vendor has accepted
      setBookings(book.filter((b) => b.status === "confirmed" || b.status === "completed"));
    } catch (err) {
      console.error(err);
      setError(err.message);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchAll();
  }, [fetchAll]);

  /* ---------- actions ---------- */
  const changeStatus = async (id, status) => {
    setError(null);
    try {
      await request(`/payments/${id}`, { method: "PATCH", body: { status } });
      fetchAll();
    } catch (err) {
      console.error(err);
      setError(err.message);
    }
  };

  const handleBookingPick = (e) => {
    const booking = bookings.find((b) => String(b.id) === e.target.value);
    setForm((f) => ({
      ...f,
      booking_id: e.target.value,
      // suggest the booking price when there is one
      amount: booking && Number(booking.price) > 0 ? String(Number(booking.price)) : f.amount,
    }));
  };

  const handleCreate = async (e) => {
    e.preventDefault();
    setSaving(true);
    setError(null);
    try {
      await request("/payments", {
        method: "POST",
        body: { booking_id: Number(form.booking_id), amount: Number(form.amount), status: form.status },
      });
      setForm(EMPTY_FORM);
      setShowForm(false);
      fetchAll();
    } catch (err) {
      console.error(err);
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  /* ---------- derived data ---------- */
  const sumBy = (status) =>
    payments.filter((p) => p.status === status).reduce((s, p) => s + Number(p.amount || 0), 0);

  const summary = [
    { label: "Received", value: pkr(sumBy("paid")), icon: "💰", color: "green" },
    { label: "Pending", value: pkr(sumBy("pending")), icon: "⏳", color: "gold" },
    { label: "Refunded", value: pkr(sumBy("refunded")), icon: "↩️", color: "red" },
  ];

  const columns = [
    {
      key: "couple",
      header: "Couple Name",
      render: (p) => (
        <>
          <span className={`couple-avatar ${AVATAR_COLORS[p.id % AVATAR_COLORS.length]}`}>
            {initials(p.couple_name)}
          </span>
          {p.couple_name}
        </>
      ),
    },
    { key: "event_type", header: "Event Type" },
    {
      key: "amount",
      header: "Amount",
      render: (p) => <span className="vp-amount">{pkr(p.amount)}</span>,
    },
    {
      key: "status",
      header: "Status",
      render: (p) => <span className={`vp-badge ${p.status}`}>{p.status}</span>,
    },
    {
      key: "date",
      header: "Date",
      render: (p) => fmtDate(p.paid_on || p.created_at),
    },
    {
      key: "actions",
      header: "Actions",
      render: (p) => {
        if (p.status === "pending") {
          return (
            <button className="vp-btn" onClick={() => changeStatus(p.id, "paid")}>
              Mark paid
            </button>
          );
        }
        if (p.status === "paid") {
          return (
            <button className="vp-btn" onClick={() => changeStatus(p.id, "refunded")}>
              Refund
            </button>
          );
        }
        return "-";
      },
    },
  ];

  return (
    <div className="app">
      <Sidebar open={sidebarOpen} onClose={() => setSidebarOpen(false)} />

      <main className="main">
        <Navbar onMenuClick={() => setSidebarOpen((v) => !v)} />

        <div className="content">
          <section className="welcome-banner">
            <div>
              <h1>Payments</h1>
              <p>Track what couples have paid, what is still due, and any refunds.</p>
              <button className="btn-gold" onClick={() => navigate("/vendor_dashboard")}>
                Back to Dashboard
              </button>
            </div>
          </section>

          {error && (
            <p style={{ color: "#9c2b2b" }} role="alert">
              Error: {error}
            </p>
          )}

          {!loading && (
            <>
              <div className="vp-summary">
                {summary.map((s) => (
                  <div className="stat-card" key={s.label}>
                    <div className={`stat-icon ${s.color}`}>{s.icon}</div>
                    <div className="stat-body">
                      <p className="stat-label">{s.label}</p>
                      <h3 className="stat-value">{s.value}</h3>
                    </div>
                  </div>
                ))}
              </div>

              <div className="vp-toolbar">
                <button className="btn-gold" onClick={() => setShowForm((v) => !v)}>
                  {showForm ? "Close" : "Add payment"}
                </button>
              </div>

              {showForm && (
                <form className="vp-form" onSubmit={handleCreate}>
                  <label>
                    Booking
                    <select value={form.booking_id} onChange={handleBookingPick} required>
                      <option value="">Select a booking</option>
                      {bookings.map((b) => (
                        <option key={b.id} value={b.id}>
                          {b.couple_name} · {b.event_type} · {b.event_date}
                        </option>
                      ))}
                    </select>
                  </label>
                  <label>
                    Amount (PKR)
                    <input
                      type="number"
                      min="1"
                      step="any"
                      value={form.amount}
                      onChange={(e) => setForm({ ...form, amount: e.target.value })}
                      required
                    />
                  </label>
                  <label>
                    Status
                    <select value={form.status} onChange={(e) => setForm({ ...form, status: e.target.value })}>
                      <option value="pending">Pending</option>
                      <option value="paid">Paid</option>
                    </select>
                  </label>
                  <div className="vp-form-actions">
                    <button className="btn-gold" type="submit" disabled={saving}>
                      {saving ? "Saving..." : "Save payment"}
                    </button>
                  </div>
                </form>
              )}

              <Table title={`Payment History (${payments.length})`} columns={columns} rows={payments} />
            </>
          )}
        </div>

        {/* <footer className="footer">
          WeddingWiz — © 2024 WeddingWiz · Privacy Policy · Terms of Service · Support
        </footer> */}
      </main>
    </div>
  );
}