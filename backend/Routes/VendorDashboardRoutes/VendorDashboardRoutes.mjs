import express from "express";
import { verifyToken , requireRole, attachVendor } from "../../Middlewares/userAuth.mjs";
import * as dashboard from "../../Controllers/VendorDashboardController/VendorDashboardController.mjs";
import chat from "../../Controllers/VendorDashboardController/VendorSideChatController.mjs";


const router = express.Router();

// every route below needs a logged-in vendor
router.use(verifyToken, requireRole("vendor"), attachVendor);

router.get("/profile", dashboard.getProfile);
router.get("/stats", dashboard.getStats);

// booking requests + My Bookings
router.get("/requests", dashboard.getRequests);
router.get("/bookings", dashboard.getBookings); // optional ?status=confirmed
router.patch("/bookings/:id/status", dashboard.updateBookingStatus);

// Messages page
router.get("/conversations", chat.vendor.list);
router.get("/conversations/:id/messages", chat.vendor.messages);
router.post("/conversations/:id/messages", chat.vendor.send);

// Payments page
router.get("/payments", dashboard.getPayments);
router.post("/payments", dashboard.createPayment);
router.patch("/payments/:id", dashboard.updatePayment);

// Reviews page
router.get("/reviews", dashboard.getReviews);

export default router;