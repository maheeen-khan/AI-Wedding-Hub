import { startWhatsApp, getWhatsAppState, sendInvitationImage } from "../Services/whatsappService.mjs";

export const connect = (req, res) => {
  startWhatsApp();
  res.json({ success: true, ...getWhatsAppState() });
};

export const status = (req, res) => {
  res.json({ success: true, ...getWhatsAppState() });
};

export const send = async (req, res) => {
  try {
    const { phone, image, message } = req.body;
    if (!phone || !image) {
      return res.status(400).json({ success: false, message: "phone and image are required" });
    }
    await sendInvitationImage(phone, image, message || "");
    res.json({ success: true });
  } catch (err) {
    res.status(400).json({ success: false, message: err.message });
  }
};