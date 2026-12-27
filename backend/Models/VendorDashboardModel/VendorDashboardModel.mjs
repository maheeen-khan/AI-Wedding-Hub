import pool from "../../DB/dbConnection.mjs";

export const getProfile = async (vendorId) => {
  const [rows] = await pool.query(
    "SELECT id, name, city, category, rating, review_count FROM vendors WHERE id = ?",
    [vendorId]
  );
  return rows[0] || null;
};

export const getStats = async (vendorId) => {
  const [rows] = await pool.query(
    `SELECT
       COUNT(*)                                                        AS totalBookings,
       COALESCE(SUM(status = 'pending'), 0)                            AS pendingRequests,
       COALESCE(SUM(status = 'confirmed'), 0)                          AS confirmedEvents,
       COALESCE(SUM(CASE WHEN status IN ('confirmed','completed') THEN price END), 0) AS totalEarnings
     FROM bookings
     WHERE vendor_id = ?`,
    [vendorId]
  );
  const r = rows[0];
  return {
    totalBookings: Number(r.totalBookings),
    pendingRequests: Number(r.pendingRequests),
    confirmedEvents: Number(r.confirmedEvents),
    totalEarnings: Number(r.totalEarnings),
  };
};

const BOOKING_COLUMNS = `id, couple_name, event_type,
  DATE_FORMAT(event_date, '%d %b %Y') AS event_date, guests, note, status, price`;

export const getPendingRequests = async (vendorId) => {
  const [rows] = await pool.query(
    `SELECT ${BOOKING_COLUMNS} FROM bookings
     WHERE vendor_id = ? AND status = 'pending'
     ORDER BY created_at DESC`,
    [vendorId]
  );
  return rows;
};

export const getBookings = async (vendorId, status) => {
  const params = [vendorId];
  let where = "vendor_id = ?";
  if (status) {
    where += " AND status = ?";
    params.push(status);
  }
  const [rows] = await pool.query(
    `SELECT ${BOOKING_COLUMNS} FROM bookings WHERE ${where} ORDER BY created_at DESC`,
    params
  );
  return rows;
};

export const getBooking = async (vendorId, bookingId) => {
  const [rows] = await pool.query(
    "SELECT id, status FROM bookings WHERE id = ? AND vendor_id = ?",
    [bookingId, vendorId]
  );
  return rows[0] || null;
};

export const updateBookingStatus = (bookingId, status) =>
  pool.query("UPDATE bookings SET status = ? WHERE id = ?", [status, bookingId]);

/* ---------- payments ---------- */

export const getPayments = async (vendorId) => {
  const [rows] = await pool.query(
    `SELECT p.id, b.couple_name, b.event_type, p.amount, p.status, p.paid_on, p.created_at
     FROM payments p
     JOIN bookings b ON b.id = p.booking_id
     WHERE p.vendor_id = ?
     ORDER BY p.created_at DESC`,
    [vendorId]
  );
  return rows;
};

export const createPayment = async (vendorId, { booking_id, amount, status }) => {
  const [result] = await pool.query(
    `INSERT INTO payments (booking_id, vendor_id, amount, status, paid_on)
     VALUES (?, ?, ?, ?, ${status === "paid" ? "CURDATE()" : "NULL"})`,
    [booking_id, vendorId, amount, status]
  );
  return result.insertId;
};

export const updatePaymentStatus = async (vendorId, paymentId, status) => {
  const [result] = await pool.query(
    `UPDATE payments
     SET status = ?, paid_on = ${status === "paid" ? "CURDATE()" : "NULL"}
     WHERE id = ? AND vendor_id = ?`,
    [status, paymentId, vendorId]
  );
  return result.affectedRows > 0;
};

/* ---------- reviews ---------- */

export const getReviews = async (vendorId) => {
  const [rows] = await pool.query(
    `SELECT id, reviewer_name AS couple_name, event_type, rating, comment, created_at
     FROM reviews
     WHERE vendor_id = ?
     ORDER BY created_at DESC`,
    [vendorId]
  );
  return rows;
};