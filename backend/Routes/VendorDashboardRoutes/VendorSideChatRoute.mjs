import express from "express";
import { verifyToken, requireRole } from "../../Middlewares/userAuth.mjs";
import chatController from "../../Controllers/VendorDashboardController/VendorSideChatController.mjs";

const router = express.Router();

// clients chat with vendors
router.use(verifyToken, requireRole("client"));

router.post("/conversations", chatController.startConversation); // body: { vendor_id }
router.get("/conversations", chatController.client.list);
router.get("/conversations/:id/messages", chatController.client.messages);
router.post("/conversations/:id/messages", chatController.client.send);

export default router;