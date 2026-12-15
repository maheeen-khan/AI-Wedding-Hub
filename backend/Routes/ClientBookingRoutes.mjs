import express from "express";
import { bookVendor, getMyBookings, getBookingDetails } from "../Controllers/clientSideBookingController.mjs";
import { verifyToken } from "../Middlewares/tokenVerification.mjs";
import { requireRole } from "../Middlewares/requireRole.mjs";

const router = express.Router();

router.post("/", verifyToken, requireRole("client"), bookVendor);
router.get("/my-bookings", verifyToken, requireRole("client"), getMyBookings);
router.get("/:id", verifyToken, requireRole("client"), getBookingDetails); // keep below /my-bookings

export default router;