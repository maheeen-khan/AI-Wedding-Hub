import React, { useState, useEffect, useRef } from "react";
import { Link } from "react-router-dom";
import ReactMarkdown from "react-markdown";
import remarkGfm from "remark-gfm";
import Navbar from '../clientPages/clientComponents/Navbar'
import { API } from "../../api/ChatbotApi";
import "./chatbot.css";


const createGreeting = (brideName, groomName) => ({
  role: "assistant",
  content:
    brideName && groomName
      ? `Assalam o Alaikum ${brideName} & ${groomName}! Welcome to WeddingWala. How can I help you plan your dream wedding?`
      : "Assalam o Alaikum! Welcome to WeddingWala. How can I help you plan your dream wedding?",
});

const quickActions = [
  "Suggest vendors",
  "What's next in my plan?",
  "Help with invitations",
];

// If your login uses a token in localStorage, it is sent automatically.
// If you use cookies instead, "credentials: include" handles it.
const authHeaders = () => {
  const token = localStorage.getItem("token");
  return {
    "Content-Type": "application/json",
    ...(token ? { Authorization: `Bearer ${token}` } : {}),
  };
};

const formatTime = (t) =>
  new Date(t).toLocaleString([], { month: "short", day: "numeric", hour: "numeric", minute: "2-digit" });
console.log("Chatbot file loaded");
export default function Chatbot() {
  const [message, setMessage] = useState("");
  const [loading, setLoading] = useState(false);
  const [chatId, setChatId] = useState(() => crypto.randomUUID());
  const [messages, setMessages] = useState([
  createGreeting("", ""),
]);
  const [chats, setChats] = useState([]);
  const messagesRef = useRef(null);
  const [sidebarOpen, setSidebarOpen] = useState(false);

  const [couple, setCouple] = useState({
  bride_name: "",
  groom_name: "",
});
  
  // load sidebar chats
 const loadChats = async () => {
  try {
    const res = await fetch(`${API}/chats`, { headers: authHeaders(), credentials: "include" });
    
    const data = await res.json();
    
    setChats(Array.isArray(data) ? data : []);
  } catch (e) {
    console.log("chats error:", e);
    setChats([]);
  }
};

  useEffect(() => {
    loadChats();
  }, []);

  useEffect(() => {
  const fetchCoupleProfile = async () => {
    const token = localStorage.getItem("token");

    if (!token) return;

    try {
      const res = await fetch("http://localhost:5000/api/profile", {
        headers: {
          Authorization: `Bearer ${token}`,
        },
      });

      const data = await res.json();

      if (!res.ok) {
        throw new Error(data.message || "Failed to load wedding profile");
      }

      const profile = data.profile;

      const brideName = profile?.bride_name || "";
      const groomName = profile?.groom_name || "";

      setCouple({
        bride_name: brideName,
        groom_name: groomName,
      });

      // Update initial chatbot greeting with actual couple names
      setMessages((prev) => {
        if (prev.length === 1 && prev[0].role === "assistant") {
          return [createGreeting(brideName, groomName)];
        }

        return prev;
      });
    } catch (error) {
      console.error("Couple profile fetch error:", error);
    }
  };

  fetchCoupleProfile();
}, []);

  // scroll only the chat box (not the whole page) to the newest message
  useEffect(() => {
    const el = messagesRef.current;
    if (el) el.scrollTo({ top: el.scrollHeight, behavior: "smooth" });
  }, [messages, loading]);

  const handleNewChat = () => {
  setChatId(crypto.randomUUID());
  setMessages([
  createGreeting(couple.bride_name, couple.groom_name),
]);
  setMessage("");
  setSidebarOpen(false);
};

const openChat = async (id) => {
  if (loading) return;
  try {
    const res = await fetch(`${API}/chats/${id}`, { headers: authHeaders(), credentials: "include" });
    const rows = await res.json();
    setChatId(id);
    setMessages([
  createGreeting(couple.bride_name, couple.groom_name),
  ...rows.map((r) => ({role: r.role,content: r.content,vendors: r.vendors || [],links: r.role === "assistant" && /invitations/i.test(r.content)? [{ label: "Open Invitations", to: "/Invitations" }]: [],})),]);
    setSidebarOpen(false);
  } catch {
    /* ignore */
  }
};

  const handleSend = async (text = message) => {
    if (typeof text !== "string" || !text.trim() || loading) return;

    const next = [...messages, { role: "user", content: text }];
    setMessages(next);
    setMessage("");
    setLoading(true);

    try {
      const res = await fetch(`${API}/chat`, {
        method: "POST",
        headers: authHeaders(),
        credentials: "include",
        body: JSON.stringify({
  chat_id: chatId,

  couple: {
    bride_name: couple.bride_name,
    groom_name: couple.groom_name,
  },

  messages: next.map(({ role, content }) => ({
    role,
    content,
  })),
}),
      });
      const data = await res.json();
      setMessages([...next, { role: "assistant", content: data.reply, vendors: data.vendors || [], links: data.links || [] }]);
      loadChats(); // refresh sidebar so the new chat appears
    } catch {
      setMessages([...next, { role: "assistant", content: "Connection problem, please try again." }]);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="zoya-page">
      {/* Top Nav */}
      <div className="zoya-navbar">
        <Navbar/>
      </div>

      {/* Main content */}
      <main className="zoya-main">
        <p className="zoya-eyebrow">YOUR PERSONAL ASSISTANT</p>
        <h1 className="zoya-title">Chat with Zoya</h1>

        <div className="zoya-panel">
        {sidebarOpen && (
        <div className="zoya-backdrop" onClick={() => setSidebarOpen(false)} />
        )}
          {/* Sidebar */}
          <aside className={`zoya-sidebar ${sidebarOpen ? "open" : ""}`}>
            <button className="zoya-new-chat" onClick={handleNewChat}>
              + New Chat
            </button>
            <p className="zoya-sidebar-label">PREVIOUS CHATS</p>
            <ul className="zoya-chat-list">
              {chats.length === 0 && (
                <li className="zoya-chat-item">
                  <p className="zoya-chat-time">No chats yet</p>
                </li>
              )}
              {chats.map((c) => (
                <li
                  key={c.chat_id}
                  className="zoya-chat-item"
                  style={{ cursor: "pointer" }}
                  onClick={() => openChat(c.chat_id)}
                >
                  <p className="zoya-chat-title">
                    {c.title ? (c.title.length > 28 ? c.title.slice(0, 28) + "..." : c.title) : "New chat"}
                  </p>
                  <p className="zoya-chat-time">{formatTime(c.last_time)}</p>
                </li>
              ))}
            </ul>
          </aside>

          {/* Chat window */}
          <section className="zoya-chat-window">
            <div className="zoya-chat-header">
              <div className="zoya-chat-header-left">
              <button className="zoya-icon-btn zoya-menu-btn"
                       aria-label="Toggle chat list"
                       aria-expanded={sidebarOpen}
                       onClick={() => setSidebarOpen((o) => !o)} >
                   ☰
              </button>
                <div className="zoya-bot-icon">✦</div>
                <div>
                  <p className="zoya-bot-name">Your Wedding Assistant</p>
                  <p className="zoya-bot-status">Online &amp; ready to help</p>
                </div>
              </div>
              {/* <div className="zoya-chat-header-right">
                <button className="zoya-icon-btn" aria-label="Search">🔍</button>
                <button className="zoya-icon-btn" aria-label="More options">⋮</button>
              </div> */}
            </div>

            <div className="zoya-messages" ref={messagesRef}>
              {messages.map((m, i) => (
                <React.Fragment key={i}>
                  <div
                    className={`zoya-message ${
                      m.role === "user" ? "zoya-message-user" : "zoya-message-bot"
                    }`}
                  >
                    {m.role === "assistant" && <div className="zoya-bot-icon small">✦</div>}
                    <div className="zoya-text">
                      <ReactMarkdown remarkPlugins={[remarkGfm]}>{m.content}</ReactMarkdown>
                      {m.links?.length > 0 && (
                        <div className="zoya-bubble-links">
                        {m.links.map((l) => (
                        <Link key={l.to} to={l.to} className="zoya-bubble-link">
                         {l.label}
                        </Link>
                          ))}
                      </div>
                       )}
                    </div>
                  </div>

                  {m.vendors?.length > 0 && (
                    <div className="zoya-vendor-cards">
                      {m.vendors.map((v) => (
                        <div className="zoya-vendor-card" key={v.id}>
                          <div
                            className="zoya-vendor-image"
                            style={{ backgroundImage: v.image ? `url(${v.image})` : undefined }}
                          >
                            <span className="zoya-vendor-tag">{v.category}</span>
                          </div>
                          <div className="zoya-vendor-info">
                            <p className="zoya-vendor-name">{v.name}</p>
                            <p className="zoya-vendor-price">{v.price_label}</p>
                            <Link
                              to={`/Vendor_Profile_Page/${v.category}/${v.id}`}
                              className="zoya-view-profile"
                            >
                              View Profile
                            </Link>
                          </div>
                        </div>
                      ))}
                    </div>
                  )}
                  
                </React.Fragment>
              ))}

              {loading && (
                <div className="zoya-message zoya-message-bot">
                  <div className="zoya-bot-icon small">✦</div>
                  <p>Your Wedding Assistant is typing…</p>
                </div>
              )}

              <div className="zoya-quick-actions">
                {quickActions.map((action) => (
                  <button key={action} className="zoya-quick-btn" onClick={() => handleSend(action)}>
                    {action}
                  </button>
                ))}
              </div>
            </div>

            <div className="zoya-input-bar">
              {/* <button className="zoya-icon-btn" aria-label="Attach">📎</button> */}
              <input
                type="text"
                placeholder="Ask anything about your wedding..."
                value={message}
                maxLength={1000}
                onChange={(e) => setMessage(e.target.value)}
                onKeyDown={(e) => e.key === "Enter" && handleSend()}
              />
              <button
                className="zoya-send-btn"
                onClick={() => handleSend()}
                aria-label="Send"
                disabled={loading}
              >
                ➤
              </button>
            </div>
          </section>
        </div>
      </main>

      {/* Footer */}
       <footer className="zoya-footer">
        <p>WeddingWala &copy; 2024 WeddingWala. Elegance in every tradition.</p>
        <div className="zoya-footer-links">
          <a href="#privacy">Privacy Policy</a>
          <a href="#terms">Terms of Service</a>
          <a href="#contact">Contact Us</a>
        </div>
      </footer> 
    </div>
  );
}