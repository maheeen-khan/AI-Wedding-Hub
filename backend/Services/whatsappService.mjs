import pkg from "whatsapp-web.js";
import QRCode from "qrcode";

const { Client, LocalAuth, MessageMedia } = pkg;

let client = null;
let state = { status: "disconnected", qr: null, error: null };

// 0300-1234567 -> 923001234567
const toWhatsAppNumber = (phone = "") => {
    let d = String(phone).replace(/\D/g, "");
    if (d.startsWith("00")) d = d.slice(2);
    if (d.startsWith("92")) return d;
    if (d.startsWith("0")) return "92" + d.slice(1);
    if (d.length === 10 && d.startsWith("3")) return "92" + d;
    return d;
};

export function startWhatsApp() {
    if (client) return;
    state = { status: "starting", qr: null, error: null };

    client = new Client({
        authStrategy: new LocalAuth({ dataPath: ".wwebjs_auth" }), // remembers the login
        puppeteer: { headless: true, args: ["--no-sandbox", "--disable-setuid-sandbox"] },
    });

    client.on("qr", async (qr) => {
        state = { status: "qr", qr: await QRCode.toDataURL(qr), error: null };
    });
    client.on("authenticated", () => {
        state = { status: "authenticated", qr: null, error: null };
    });
    client.on("ready", () => {
        state = { status: "ready", qr: null, error: null };
        console.log("✅ WhatsApp ready (service)");
    });
    client.on("auth_failure", (msg) => {
        state = { status: "error", qr: null, error: String(msg) };
        client = null;
    });
    client.on("disconnected", (reason) => {
        state = { status: "disconnected", qr: null, error: String(reason) };
        client = null;
    });

    client.initialize().catch((err) => {
        state = { status: "error", qr: null, error: err.message };
        client = null;
    });
}

export const getWhatsAppState = () => ({ ...state });

export async function sendInvitationImage(phone, imageDataUrl, caption = "") {
    if (!client || state.status !== "ready") throw new Error("WhatsApp is not connected");

    const number = toWhatsAppNumber(phone);
    if (number.length < 10) throw new Error("Invalid phone number");

    const id = await client.getNumberId(number); // checks the number is on WhatsApp
    if (!id) throw new Error("This number is not on WhatsApp");

    const match = /^data:(image\/[a-zA-Z+]+);base64,(.+)$/.exec(imageDataUrl || "");
    if (!match) throw new Error("Invalid image");

    const media = new MessageMedia(match[1], match[2], "Wedding-Invitation.png");
    await client.sendMessage(id._serialized, media);
}