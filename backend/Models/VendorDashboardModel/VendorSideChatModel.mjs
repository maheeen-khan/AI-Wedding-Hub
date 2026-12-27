import pool from "../../DB/dbConnection.mjs";

/*
  side = "vendor"  -> the logged-in user owns the vendor (vendors.user_id)
  side = "client"  -> the logged-in user is the client in the conversation

  Messages are stored with sender_id (a users.id). When returning them we label
  each one "vendor" or "couple" so the front end can draw left/right bubbles.
*/

const OWNERSHIP = {
  vendor: "v.user_id = ?",
  client: "c.client_id = ?",
};

// Name shown in the conversation list: the couple for vendors, the vendor for clients
const NAME_SELECT = {
  vendor: `COALESCE(NULLIF(CONCAT_WS(' & ', wp.bride_name, wp.groom_name), ''), u.full_name) AS couple_name`,
  client: `v.name AS vendor_name`,
};

export const listConversations = async (side, userId) => {
  const vendorOnly = side === "vendor" ? "AND lm.id IS NOT NULL" : "";
  const [rows] = await pool.query(
    `SELECT c.id,
            c.vendor_id,
            ${NAME_SELECT[side]},
            lm.content    AS last_message,
            lm.created_at AS last_at,
            (SELECT COUNT(*) FROM messages m
              WHERE m.conversation_id = c.id AND m.is_read = 0 AND m.sender_id <> ?) AS unread
     FROM conversations c
     JOIN vendors v ON v.id = c.vendor_id
     JOIN users u   ON u.id = c.client_id
     LEFT JOIN wedding_profiles wp ON wp.user_id = u.id
     LEFT JOIN messages lm ON lm.id = (SELECT MAX(id) FROM messages WHERE conversation_id = c.id)
     WHERE ${OWNERSHIP[side]} ${vendorOnly}
     ORDER BY COALESCE(lm.created_at, c.created_at) DESC`,
    [userId, userId]
  );
  return rows.map((r) => ({ ...r, unread: Number(r.unread) }));
};

// Returns true only if this user is a participant in the conversation
export const userOwnsConversation = async (side, userId, conversationId) => {
  const [rows] = await pool.query(
    `SELECT c.id
     FROM conversations c
     JOIN vendors v ON v.id = c.vendor_id
     WHERE c.id = ? AND ${OWNERSHIP[side]}`,
    [conversationId, userId]
  );
  return rows.length > 0;
};

export const getMessages = async (conversationId, userId) => {
  const [rows] = await pool.query(
    `SELECT m.id,
            CASE WHEN m.sender_id = v.user_id THEN 'vendor' ELSE 'couple' END AS sender,
            m.content AS text,
            m.created_at
     FROM messages m
     JOIN conversations c ON c.id = m.conversation_id
     JOIN vendors v       ON v.id = c.vendor_id
     WHERE m.conversation_id = ?
     ORDER BY m.id ASC`,
    [conversationId]
  );

  // opening the chat marks the other person's messages as read
  await pool.query(
    "UPDATE messages SET is_read = 1 WHERE conversation_id = ? AND sender_id <> ? AND is_read = 0",
    [conversationId, userId]
  );
  return rows;
};

export const addMessage = async (side, conversationId, userId, text) => {
  const [result] = await pool.query(
    "INSERT INTO messages (conversation_id, sender_id, content) VALUES (?, ?, ?)",
    [conversationId, userId, text]
  );
  const [rows] = await pool.query("SELECT created_at FROM messages WHERE id = ?", [
    result.insertId,
  ]);
  return {
    id: result.insertId,
    sender: side === "vendor" ? "vendor" : "couple",
    text,
    created_at: rows[0].created_at,
  };
};

// Client side: open (or reuse) the conversation with a vendor
export const getOrCreateConversation = async (clientId, vendorId) => {
  const [vendors] = await pool.query(
    "SELECT id FROM vendors WHERE id = ? AND is_active = TRUE",
    [vendorId]
  );
  if (vendors.length === 0) return null;

  const [result] = await pool.query(
    `INSERT INTO conversations (client_id, vendor_id) VALUES (?, ?)
     ON DUPLICATE KEY UPDATE id = LAST_INSERT_ID(id)`,
    [clientId, vendorId]
  );
  return result.insertId;
};
