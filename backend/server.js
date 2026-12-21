import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import 'dotenv/config';

import authRoutes from './Routes/signup&login.mjs';
import profileRoutes from './Routes/profile.mjs';
import eventRoutes from './Routes/events.mjs';
import vendorRoutes from './Routes/vendorRoutes.mjs';
import bookingRoutes from "./Routes/VendorbookingRoutes.mjs";
import clientBookingRoutes from "./Routes/ClientBookingRoutes.mjs";
import chatRoutes from "./Routes/ChatRoute.mjs";
import path from "path";
import { fileURLToPath } from "url";
import guestRoutes from './Routes/guestRoutes.mjs';

import pkg from 'whatsapp-web.js';
import qrcode from 'qrcode-terminal';
import multer from 'multer';

const { Client, LocalAuth, MessageMedia } = pkg;

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const app = express();

app.use(helmet());
app.use(cors({
  origin: process.env.CLIENT_URL || 'http://localhost:5173',
  credentials: true,
}));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.get('/api/health', (req, res) => res.json({ status: 'OK' }));

app.use('/api/auth', authRoutes);
app.use('/api/profile', profileRoutes);
app.use('/api/events', eventRoutes);

// IMPORTANT: more specific vendor paths MUST be mounted before the
// generic '/api/vendors' router, or its '/:category/:id' catch-all
// will intercept requests like '/api/vendors/dashboard/stats' first.
app.use("/api/vendors/dashboard", bookingRoutes);
app.use('/api/vendors', vendorRoutes);
app.use('/api/guests', guestRoutes);
// ----- WhatsApp invitations -----

const inviteUpload = multer();

const wa = new Client({ authStrategy: new LocalAuth() });
let waReady = false;

wa.on("qr", qr => qrcode.generate(qr, { small: true }));
wa.on("ready", () => { waReady = true; console.log("WhatsApp ready"); });
wa.on("disconnected", () => { waReady = false; });
wa.initialize().catch(err => console.error("WhatsApp failed to start:", err.message));

app.post("/api/invitations/send", inviteUpload.single("card"), async (req, res) => {
  if (!waReady) return res.json({ success: false, error: "WhatsApp not connected yet" });

  try {
    const media = new MessageMedia("image/png", req.file.buffer.toString("base64"), "invite.png");
    const results = [];

    for (const to of JSON.parse(req.body.numbers)) {
      try {
        const id = await wa.getNumberId(to);
        if (!id) throw new Error("Number not on WhatsApp");
        await wa.sendMessage(id._serialized, media);
        results.push({ to, ok: true });
      } catch (e) {
        results.push({ to, ok: false, error: e.message });
      }
      await new Promise(r => setTimeout(r, 2000));
    }
    res.json({ success: true, results });
  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});
// ----- end WhatsApp -----
app.use("/api/bookings", clientBookingRoutes);
app.use("/uploads", express.static(path.join(__dirname, "uploads")));
app.use("/api", chatRoutes);
app.use((req, res) => res.status(404).json({ message: 'Route not found.' }));
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ message: 'Internal server error.' });
});

console.log("JWT_SECRET exists:", !!process.env.JWT_SECRET);
console.log("JWT_EXPIRES_IN:", process.env.JWT_EXPIRES_IN);

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`🚀 Server on http://localhost:${PORT}`));