import express from "express";
import { chat, getChats, getChatMessages } from "../Controllers/AIChatController.mjs";
import { rateLimit } from "../Middlewares/ratelimit.mjs";
import { verifyToken } from "../Middlewares/tokenVerification.mjs"; // example only

const router = express.Router();

router.post("/chat", verifyToken, rateLimit({ windowMs: 60_000, max: 10 }), chat);
router.get("/chats", verifyToken, getChats);
router.get("/chats/:chatId", verifyToken, getChatMessages);

export default router;