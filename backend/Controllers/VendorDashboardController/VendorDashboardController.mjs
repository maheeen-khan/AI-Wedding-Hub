import * as model from "../../Models/VendorDashboardModel/VendorDashboardModel.mjs";

const handle = (fn) => async (req, res) => {
  try {
    await fn(req, res);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
};

export const getProfile = handle(async (req, res) => {
  const profile = await model.getProfile(req.vendorId);
  if (!profile) return res.status(404).json({ message: "Vendor not found" });
  res.json(profile);
});

export const getStats = handle(async (req, res) => {
  res.json(await model.getStats(req.vendorId));
});

export const getRequests = handle(async (req, res) => {
  res.json(await model.getPendingRequests(req.vendorId));
});

export const getBookings = handle(async (req, res) => {
  const valid = ["pending", "confirmed", "declined", "completed"];
  const status = valid.includes(req.query.status) ? req.query.status : undefined;
  res.json(await model.getBookings(req.vendorId, status));
});

// pending -> confirmed | declined,  confirmed -> completed
const TRANSITIONS = {
  pending: ["confirmed", "declined"],
  confirmed: ["completed"],
};

export const updateBookingStatus = handle(async (req, res) => {
  const { status } = req.body;
  const booking = await model.getBooking(req.vendorId, req.params.id);
  if (!booking) return res.status(404).json({ message: "Booking not found" });

  if (!(TRANSITIONS[booking.status] || []).includes(status)) {
    return res
      .status(400)
      .json({ message: `Cannot change a ${booking.status} booking to ${status}` });
  }
  await model.updateBookingStatus(booking.id, status);
  res.json({ id: booking.id, status });
});

/* ---------- payments ---------- */

export const getPayments = handle(async (req, res) => {
  res.json(await model.getPayments(req.vendorId));
});

export const createPayment = handle(async (req, res) => {
  const { booking_id, amount, status = "pending" } = req.body;
  if (!["pending", "paid", "refunded"].includes(status)) {
    return res.status(400).json({ message: "Invalid payment status" });
  }
  if (!(Number(amount) > 0)) {
    return res.status(400).json({ message: "Amount must be greater than 0" });
  }
  const booking = await model.getBooking(req.vendorId, booking_id);
  if (!booking) return res.status(404).json({ message: "Booking not found" });

  const id = await model.createPayment(req.vendorId, { booking_id, amount, status });
  res.status(201).json({ id });
});

export const updatePayment = handle(async (req, res) => {
  const { status } = req.body;
  if (!["pending", "paid", "refunded"].includes(status)) {
    return res.status(400).json({ message: "Invalid payment status" });
  }
  const ok = await model.updatePaymentStatus(req.vendorId, req.params.id, status);
  if (!ok) return res.status(404).json({ message: "Payment not found" });
  res.json({ id: Number(req.params.id), status });
});

/* ---------- reviews ---------- */

export const getReviews = handle(async (req, res) => {
  res.json(await model.getReviews(req.vendorId));
});