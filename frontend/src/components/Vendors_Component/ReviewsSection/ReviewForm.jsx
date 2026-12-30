import React, { useState } from "react";

const empty = { rating: 5, event_type: "Barat", comment: "" };

export default function ReviewForm({ vendorId, onAdded }) {
  const [form, setForm] = useState(empty);
  const [message, setMessage] = useState("");
  const [sending, setSending] = useState(false);
  const set = (e) => setForm({ ...form, [e.target.name]: e.target.value });

  const submit = async (e) => {
    e.preventDefault();
    const token = localStorage.getItem("token");
    if (!token) return setMessage("Please log in as a client to write a review.");

    setSending(true);
    try {
      const res = await fetch(`http://localhost:5000/api/reviews/${vendorId}`, {
        method: "POST",
        headers: { "Content-Type": "application/json", Authorization: `Bearer ${token}` },
        body: JSON.stringify(form),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.message);
      setForm(empty);
      setMessage("Thank you for your review!");
      onAdded();
    } catch (err) {
      setMessage(err.message);
    } finally {
      setSending(false);
    }
  };

  return (
    <form onSubmit={submit} style={{ display: "grid", gap: 10, maxWidth: 500, margin: "20px 0" }}>
      <h3>Write a review</h3>
      <select name="rating" value={form.rating} onChange={set}>
        {[5, 4, 3, 2, 1].map((n) => <option key={n} value={n}>{"★".repeat(n)}</option>)}
      </select>
      <select name="event_type" value={form.event_type} onChange={set}>
        {["Mehndi", "Barat", "Walima"].map((t) => <option key={t}>{t}</option>)}
      </select>
      <textarea name="comment" rows={4} maxLength={1000} required
        placeholder="Share your experience" value={form.comment} onChange={set} />
      <button type="submit" disabled={sending}>{sending ? "Posting..." : "Post review"}</button>
      {message && <p>{message}</p>}
    </form>
  );
}