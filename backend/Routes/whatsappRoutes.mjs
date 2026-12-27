import express from "express";
import { connect, status, send } from "../Controllers/whatsappController.mjs";
import { verifyToken } from "../Middlewares/tokenVerification.mjs";
import { requireRole } from "../Middlewares/requireRole.mjs";

const router = express.Router();
router.post("/connect", verifyToken, requireRole("client"), connect);
router.get("/status", verifyToken, requireRole("client"), status);
router.post("/send", verifyToken, requireRole("client"), send);
export default router;