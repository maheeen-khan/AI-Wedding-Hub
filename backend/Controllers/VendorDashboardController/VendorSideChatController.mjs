import * as chat from "../../Models/VendorDashboardModel/VendorSideChatModel.mjs"; 

const MAX_LENGTH = 2000;

// Builds the same three handlers for either side of the conversation
function makeHandlers(side) {
  return {
    list: async (req, res) => {
      try {
        res.json(await chat.listConversations(side, req.user.id));
      } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Server error" });
      }
    },

    messages: async (req, res) => {
      try {
        const id = req.params.id;
        if (!(await chat.userOwnsConversation(side, req.user.id, id))) {
          return res.status(404).json({ message: "Conversation not found" });
        }
        res.json(await chat.getMessages(id, req.user.id));
      } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Server error" });
      }
    },

    send: async (req, res) => {
      try {
        const id = req.params.id;
        const text = (req.body.text || "").trim();
        if (!text) return res.status(400).json({ message: "Message cannot be empty" });
        if (text.length > MAX_LENGTH) {
          return res.status(400).json({ message: `Message is too long (max ${MAX_LENGTH})` });
        }
        if (!(await chat.userOwnsConversation(side, req.user.id, id))) {
          return res.status(404).json({ message: "Conversation not found" });
        }
        const saved = await chat.addMessage(side, id, req.user.id, text);
        res.status(201).json(saved);
      } catch (err) {
        console.error(err);
        res.status(500).json({ message: "Server error" });
      }
    },
  };
}

export const vendor = makeHandlers("vendor");
export const client = makeHandlers("client");

// Client only: start (or reopen) a chat with a vendor from their profile page
export const startConversation = async (req, res) => {
  try {
    const { vendor_id } = req.body;
    if (!vendor_id) return res.status(400).json({ message: "vendor_id is required" });

    const id = await chat.getOrCreateConversation(req.user.id, vendor_id);
    if (!id) return res.status(404).json({ message: "Vendor not found" });
    res.status(201).json({ id });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
};
export default { vendor, client, startConversation };