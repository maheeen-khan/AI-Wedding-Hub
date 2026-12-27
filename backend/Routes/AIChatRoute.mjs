import express from "express";
import { chat, getChats, getChatMessages } from "../Controllers/AIChatController.mjs";
import { rateLimit } from "../Middlewares/ratelimit.mjs";

const router = express.Router();

// max 10 AI messages per minute per user. Add your auth middleware before rateLimit if you have one.
router.post("/chat", rateLimit({ windowMs: 60_000, max: 10 }), chat);
router.get("/chats", getChats);
router.get("/chats/:chatId", getChatMessages);

export default router;