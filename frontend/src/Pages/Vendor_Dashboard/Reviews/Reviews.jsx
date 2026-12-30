import React, { useState, useEffect, useCallback } from "react";
import { useNavigate } from "react-router-dom";
import Sidebar from "../../../components/Vendor_Dashboard_Component/Sidebar";
import Navbar from "../../../components/Vendor_Dashboard_Component/Navbar";
import Table from "../../../components/Vendor_Dashboard_Component/Table";
import "../../../components/Vendor_Dashboard_Component/Cards.css"; // stat-card styles
import "../VendorDashboard/VendorDashboard.css";

const API_BASE = "http://localhost:5000/api/vendors/dashboard";
const AVATAR_COLORS = ["aa", "hs", "mb", "uf"];

/* ---------- helpers ---------- */
async function request(path) {
  const token = localStorage.getItem("token");
  const res = await fetch(`${API_BASE}${path}`, {
    headers: { Authorization: `Bearer ${token}` },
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

function Stars({ value = 0 }) {
  const rounded = Math.round(Number(value) || 0);
  return (
    <span className="vp-stars" aria-label={`${rounded} out of 5 stars`}>
      {[1, 2, 3, 4, 5].map((n) => (
        <span key={n} className={n <= rounded ? "" : "off"}>
          ★
        </span>
      ))}
    </span>
  );
}

export default function Reviews() {
  const navigate = useNavigate();
  const [sidebarOpen, setSidebarOpen] = useState(false);
  const [reviews, setReviews] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  /* ---------- load data ---------- */
  const fetchReviews = useCallback(async () => {
    try {
      setReviews(await request("/reviews"));
    } catch (err) {
      console.error(err);
      setError(err.message);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchReviews();
  }, [fetchReviews]);

  /* ---------- derived data ---------- */
  const average = reviews.length
    ? (reviews.reduce((s, r) => s + Number(r.rating || 0), 0) / reviews.length).toFixed(1)
    : "0.0";
  const fiveStar = reviews.filter((r) => Number(r.rating) === 5).length;

  const summary = [
    { label: "Average Rating", value: average, icon: "⭐", color: "gold" },
    { label: "Total Reviews", value: reviews.length, icon: "💬", color: "red" },
    { label: "5-Star Reviews", value: fiveStar, icon: "🏆", color: "green" },
  ];

  const columns = [
    {
      key: "couple",
      header: "Couple Name",
      render: (r) => (
        <>
          <span className={`couple-avatar ${AVATAR_COLORS[r.id % AVATAR_COLORS.length]}`}>
            {initials(r.couple_name)}
          </span>
          {r.couple_name}
        </>
      ),
    },
    { key: "event_type", header: "Event Type" },
    {
      key: "rating",
      header: "Rating",
      render: (r) => <Stars value={r.rating} />,
    },
    {
      key: "comment",
      header: "Review",
      render: (r) => <span className="vp-text wrap">{r.comment}</span>,
    },
    {
      key: "created_at",
      header: "Date",
      render: (r) => fmtDate(r.created_at),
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
              <h1>Reviews</h1>
              <p>See what couples say about your service.</p>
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

              <Table title={`Customer Reviews (${reviews.length})`} columns={columns} rows={reviews} />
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
