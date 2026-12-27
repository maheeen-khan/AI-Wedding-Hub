import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import 'dotenv/config';

import authRoutes from './Routes/signup&login.mjs';
import profileRoutes from './Routes/profile.mjs';
import eventRoutes from './Routes/events.mjs';
import vendorRoutes from './Routes/VendorDashboardRoutes/RegisterVendorRoutes.mjs';
import bookingRoutes from "./Routes/VendorbookingRoutes.mjs";
import clientBookingRoutes from "./Routes/ClientBookingRoutes.mjs";
import AIChatRoutes from "./Routes/AIChatRoute.mjs";
import path from "path";
import { fileURLToPath } from "url";
import guestRoutes from './Routes/guestRoutes.mjs';
import VendorDashboardRoutes from './Routes/VendorDashboardRoutes/VendorDashboardRoutes.mjs';
import VendorChatRoutes from "./Routes/VendorDashboardRoutes/VendorSideChatRoute.mjs";
import ClientChatRoutes from "./Routes/ClientChatRoutes.mjs";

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
app.use("/api/vendors/dashboard", VendorDashboardRoutes);
app.use("/api/vendors/dashboard", bookingRoutes)
app.use("/api/chat", VendorChatRoutes);
app.use('/api/vendors', vendorRoutes);

app.use('/api/guests', guestRoutes);

app.use("/api/bookings", clientBookingRoutes);
app.use("/uploads", express.static(path.join(__dirname, "uploads")));
app.use("/api", AIChatRoutes);



app.use("/api/chat", ClientChatRoutes);
console.log("JWT_SECRET exists:", !!process.env.JWT_SECRET);
console.log("JWT_EXPIRES_IN:", process.env.JWT_EXPIRES_IN);

app.use((req, res) => res.status(404).json({ message: 'Route not found.' }));
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ message: 'Internal server error.' });
});


const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`🚀 Server on http://localhost:${PORT}`));