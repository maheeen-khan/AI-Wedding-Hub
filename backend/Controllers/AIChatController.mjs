import db from "../DB/dbConnection.mjs";

const GROQ_URL = "https://api.groq.com/openai/v1/chat/completions";
const MODEL = "openai/gpt-oss-120b"; // change if Groq renames it
const MAX_HISTORY = 20;   // only send the last 20 messages to the AI (saves tokens)
const MAX_CHARS = 1000;   // max length of one user message

const CATEGORIES = ["venue", "catering", "photography", "decor", "makeup", "car-rental", "henna"];

// ---------- the tool the AI can call ----------
const tools = [
  {
    type: "function",
    function: {
      name: "search_vendors",
      description:
        "Search the WeddingWala database for vendors of ONE category. Use it once the user has told you which service they want and a budget for it. Returns real vendors only.",
      parameters: {
        type: "object",
        properties: {
            category: { type: "string", enum: CATEGORIES },
            max_budget: { type: ["number", "null"], description: "Max PKR the user can spend on THIS service" },
            guests: { type: ["integer", "null"], description: "Guest count (for per-head venue/catering)" },
            people: { type: ["integer", "null"], description: "Henna only: how many people get henna (bride only = 1)" },
            area: { type: ["string", "null"], description: "Optional area, e.g. 'DHA', 'Clifton'. Omit if unknown" },
            min_rating: { type: ["number", "null"], description: "Optional minimum rating. Omit if unknown" },
        },
        required: ["category"],
      },
    },
  },
];

// ---------- database search ----------
async function searchVendors(args) {
  const category = args.category;
  if (!CATEGORIES.includes(category)) return [];

  // the model sometimes sends numbers as strings, so convert safely
  const maxBudget = Number(args.max_budget) || 0;
  const guests = Number(args.guests) || 100;
  const people = Number(args.people) || 1;
  const minRating = Number(args.min_rating) || 0;
  const area = typeof args.area === "string" ? args.area.trim() : "";

  // henna is charged per person getting it, venue/catering per wedding guest
  const qty = category === "henna" ? people : guests;

  const estCost = `CASE v.price_unit WHEN 'per_head' THEN v.price_min * ? ELSE v.price_min END`;

  let sql = `
    SELECT v.id, v.name, v.category, v.location, v.rating, v.review_count, v.price_label,
           (${estCost}) AS est_min_cost,
           (SELECT image_url FROM vendor_images WHERE vendor_id = v.id AND is_main = 1 LIMIT 1) AS image,
           (SELECT GROUP_CONCAT(amenity SEPARATOR ', ') FROM vendor_amenities WHERE vendor_id = v.id) AS amenities
    FROM vendors v
    WHERE v.is_active = 1 AND v.category = ? AND v.rating >= ?`;
  const params = [qty, category, minRating];

  if (area) {
    sql += ` AND v.location LIKE ?`;
    params.push(`%${area}%`);
  }
  if (maxBudget) {
    sql += ` AND (${estCost}) <= ?`;
    params.push(qty, maxBudget);
  }

  sql += ` ORDER BY v.is_recommended DESC, v.rating DESC LIMIT 3`;

  const [rows] = await db.query(sql, params);
  return rows;
}

// ---------- plain fetch call to Groq (no SDK) ----------
async function callGroq(messages) {
  const r = await fetch(GROQ_URL, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${process.env.GROQ_API_KEY}`,
    },
    body: JSON.stringify({
      model: MODEL,
      messages,
      tools,
      tool_choice: "auto",
      max_tokens: 1000,
      temperature: 0.4,
    }),
  });

  if (!r.ok) {
    const err = new Error(await r.text());
    err.status = r.status;
    throw err;
  }
  return r.json();
}

// ---------- helpers ----------
// Uses your auth middleware's req.user. For testing without auth, change null to 1
// (a user with id 1 must exist in the users table).
const getUserId = (req) => req.user?.id ?? null;

async function saveMessage(userId, chatId, role, content, vendors = null) {
  await db.query(
    "INSERT INTO chat_messages (user_id, chat_id, role, content, vendors) VALUES (?, ?, ?, ?, ?)",
    [userId, chatId, role, content, vendors?.length ? JSON.stringify(vendors) : null]
  );
}

const INVITE_LINK = { label: "Open Invitations", to: "/Invitation" }; 
const wantsInvitations = (text) => /invit|guest list/i.test(text);
// ---------- POST /api/chat ----------
export const chat = async (req, res) => {
  try {
    const { messages, chat_id } = req.body;
    const userId = getUserId(req);

    if (!Array.isArray(messages) || messages.length === 0) {
      return res.status(400).json({ reply: "No message received.", vendors: [] });
    }

    const last = messages[messages.length - 1];
    if (last.role !== "user" || typeof last.content !== "string" || !last.content.trim()) {
      return res.status(400).json({ reply: "Invalid message.", vendors: [] });
    }
    if (last.content.length > MAX_CHARS) {
      return res.status(400).json({ reply: `Please keep your message under ${MAX_CHARS} characters.`, vendors: [] });
    }

    // keep only role + content, last N messages
    const history = messages
      .slice(-MAX_HISTORY)
      .filter((m) => (m.role === "user" || m.role === "assistant") && typeof m.content === "string")
      .map(({ role, content }) => ({ role, content }));

    // save the user's message
    if (userId && chat_id) await saveMessage(userId, chat_id, "user", last.content);
    // Get the bride and groom names from Setup Profile
let profile = {};

if (userId) {
  const [rows] = await db.query(
    `SELECT bride_name, groom_name, wedding_date, city, area,
            total_budget, guest_count
     FROM wedding_profiles
     WHERE user_id = ?`,
    [userId]
  );

  profile = rows[0] || {};
}

const brideName = profile.bride_name || "";
const groomName = profile.groom_name || "";
    if (wantsInvitations(last.content)) {
      const reply =
        "Here's how invitations work:\n1. Choose a card design.\n2. Add your guest list.\n3. Type each guest's name and the card is made in your design.\n4. The personalized cards are sent to guests on WhatsApp.";
      if (userId && chat_id) await saveMessage(userId, chat_id, "assistant", reply);
      return res.json({ reply, vendors: [], links: [INVITE_LINK] });
    }


    
const system = `You are a warm wedding-planning assistant for WeddingWala (Karachi, Pakistan).

COUPLE INFORMATION:
Bride's name: ${brideName || "Not provided"}
Groom's name: ${groomName || "Not provided"}
Wedding profile: ${JSON.stringify(profile)}

PERSONALIZATION RULES:
- Use the bride's and groom's actual names from the wedding profile when naturally addressing the couple.
- Never invent or assume their names.
- Never use a fixed or hardcoded person's name as the assistant's identity.
- If a name is missing, simply address the user politely.
- Remember that the bride and groom are the people planning the wedding, not the AI assistant.

How to work:
1. If the user gives a budget or inspiration, acknowledge it, then ask which vendor services they want:
   venue, catering, photography, decor, bridal makeup, henna artist, car rental.
2. Suggest a sensible split of their total budget across the chosen services and confirm it.
3. For each service, call search_vendors with that service's budget and the guest count.
4. For henna, first ask who will get henna (only the bride, or sisters/others too) and how many people, then pass that number as "people".
5. Recommend ONLY vendors returned by the tool. Never invent vendors or prices.
6. If nothing matches, say so and suggest raising the budget or widening the area.
7. Keep replies short and friendly. Ask one question at a time.
8. Keep replies under 4 short lines. Vendor cards are shown automatically, so never repeat vendor details, prices or tables in your text.
9. Use plain text. No tables, no bold, no markdown symbols.
10. For a budget summary, use one simple line per item, like: "Venue: PKR 100,000" and end with "Remaining: PKR 200,000".
11. End with one short question about the next step.

APP FEATURES (built into WeddingWala, these are NOT vendors):
INVITATIONS: the app has an Invitations page, reachable from "Invitations" in the top navigation bar. The user picks a card design from several templates, adds their guest list, and types each guest's name. The card is then generated for each guest in the chosen design with their name on it, and sent via WhatsApp.
- If the user asks about invitations, cards, guest lists or sending invites, explain these steps in 3 short lines and tell them to open "Invitations" in the navbar.
- Never say invitations are unavailable. Never call search_vendors for invitations.`;


    const convo = [{ role: "system", content: system }, ...history];
    const foundVendors = [];

    for (let i = 0; i < 6; i++) {
      const data = await callGroq(convo);
      const msg = data.choices[0].message;

      if (!msg.tool_calls?.length) {
  const reply = msg.content || "Sorry, I couldn't come up with a reply."; // final ans no more tool call
  const vendors = [...new Map(foundVendors.map((v) => [v.id, v])).values()]; // remove duplicate vendors
  const links = wantsInvitations(last.content) ? [INVITE_LINK] : [];

  if (userId && chat_id) await saveMessage(userId, chat_id, "assistant", reply, vendors);
  return res.json({ reply, vendors, links });
}

      convo.push(msg);

      for (const call of msg.tool_calls) {
        let args = {};
        try {
          args = JSON.parse(call.function.arguments || "{}");
        } catch {
          /* bad JSON from the model, use empty args */
        }
        const rows = await searchVendors(args);
        foundVendors.push(...rows);
        convo.push({
          role: "tool",
          tool_call_id: call.id,
          content: JSON.stringify(rows.length ? rows : { message: "No vendors match." }),
        });
      }
    }

    res.json({ reply: "Sorry, something went wrong. Please try again.", vendors: [] });
  } catch (err) {
    console.error("Chat error:", err.status, err.message);
    if (err.status === 429) {
      return res.status(429).json({
  reply: "Your wedding assistant is busy right now. Please try again in a minute.",
  vendors: [],
});
    }
    res.status(500).json({ reply: "Server error, please try again.", vendors: [] });
  }
};

// ---------- GET /api/chats  (sidebar list) ----------
export const getChats = async (req, res) => {
  try {
    const userId = getUserId(req);
    
    if (!userId) return res.json([]);

    const [rows] = await db.query(
      `SELECT m.chat_id,
              (SELECT content FROM chat_messages m2
                WHERE m2.chat_id = m.chat_id AND m2.user_id = m.user_id AND m2.role = 'user'
                ORDER BY m2.id ASC LIMIT 1) AS title,
              MAX(m.created_at) AS last_time
       FROM chat_messages m
       WHERE m.user_id = ?
       GROUP BY m.chat_id, m.user_id
       ORDER BY last_time DESC
       LIMIT 20`,
      [userId]
    );
    res.json(rows);
  } catch (err) {
    console.error("getChats error:", err.message);
    res.status(500).json([]);
  }
};

// ---------- GET /api/chats/:chatId  (open an old chat) ----------
export const getChatMessages = async (req, res) => {
  try {
    const userId = getUserId(req);
    if (!userId) return res.json([]);

    const [rows] = await db.query(
      "SELECT role, content, vendors FROM chat_messages WHERE user_id = ? AND chat_id = ? ORDER BY id ASC",
      [userId, req.params.chatId]
    );
    res.json(rows);
  } catch (err) {
    console.error("getChatMessages error:", err.message);
    res.status(500).json([]);
  }
};