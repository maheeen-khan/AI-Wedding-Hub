import express from "express";
import { verifyToken, requireRole } from "../Middlewares/userAuth.mjs";
import chat from "../Controllers/VendorDashboardController/VendorSideChatController.mjs";

const router = express.Router();
router.use(verifyToken, requireRole("client"));

router.get("/conversations", chat.client.list);
router.post("/conversations", chat.startConversation);
router.get("/conversations/:id/messages", chat.client.messages);
router.post("/conversations/:id/messages", chat.client.send);

export default router;