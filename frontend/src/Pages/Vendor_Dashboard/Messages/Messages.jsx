import React, { useState, useEffect, useRef, useMemo, useCallback } from "react";
import Sidebar from "../../../components/Vendor_Dashboard_Component/Sidebar";
import Navbar from "../../../components/Vendor_Dashboard_Component/Navbar";
import "../VendorDashboard/VendorDashboard.css";
import "./Messages.css";

const API_BASE = "http://localhost:5000/api/vendors/dashboard";
const POLL_MS = 5000; // how often to check for new messages
const AVATAR_COLORS = ["aa", "hs", "mb", "uf"];

/* ---------- helpers ---------- */
async function request(path, { method = "GET", body } = {}) {
  const token = localStorage.getItem("token");
  const res = await fetch(`${API_BASE}${path}`, {
    method,
    headers: {
      Authorization: `Bearer ${token}`,
      ...(body ? { "Content-Type": "application/json" } : {}),
    },
    body: body ? JSON.stringify(body) : undefined,
  });

  let data = null;
  try {
    data = await res.json();
  } catch {
    /* empty response */
  }
  if (!res.ok) throw new Error(data?.message || `Request failed (${res.status})`);
  return data;
}

const initials = (name = "") =>
  name.split(" ").filter((w) => /[A-Za-z]/.test(w[0])).map((w) => w[0]).join("").toUpperCase().slice(0, 2);
const sameDay = (a, b) => new Date(a).toDateString() === new Date(b).toDateString();
const fmtTime = (d) => new Date(d).toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" });
const fmtListTime = (d) => {
  if (!d) return "";
  if (sameDay(d, new Date())) return fmtTime(d);
  if (sameDay(d, new Date(Date.now() - 86400000))) return "Yesterday";
  return new Date(d).toLocaleDateString([], { day: "numeric", month: "short" });
};
const fmtDayLabel = (d) => {
  if (sameDay(d, new Date())) return "Today";
  if (sameDay(d, new Date(Date.now() - 86400000))) return "Yesterday";
  return new Date(d).toLocaleDateString([], { day: "numeric", month: "long", year: "numeric" });
};

export default function Messages() {
  const [sidebarOpen, setSidebarOpen] = useState(false);

  const [conversations, setConversations] = useState([]); // list on the left
  const [threads, setThreads] = useState({}); // { [conversationId]: messages[] }
  const [activeId, setActiveId] = useState(null);
  const [loadingList, setLoadingList] = useState(true);
  const [search, setSearch] = useState("");
  const [draft, setDraft] = useState("");
  const [error, setError] = useState(null);

  const activeRef = useRef(null); // latest activeId, used by the polling timer
  const bottomRef = useRef(null);

  /* ---------- load data ---------- */
  const loadList = useCallback(async () => {
    try {
      const list = await request("/conversations");
      // the open chat is already being read, so never show it as unread
      setConversations(list.map((c) => (c.id === activeRef.current ? { ...c, unread: 0 } : c)));
    } catch (err) {
      console.error(err);
      setError(err.message);
    } finally {
      setLoadingList(false);
    }
  }, []);

  const loadThread = useCallback(async (id) => {
    try {
      const messages = await request(`/conversations/${id}/messages`);
      setThreads((prev) => ({ ...prev, [id]: messages }));
    } catch (err) {
      console.error(err);
      setError(err.message);
    }
  }, []);

  useEffect(() => {
    loadList();
  }, [loadList]);

  /* poll for new messages while the tab is visible */
  useEffect(() => {
    const timer = setInterval(() => {
      if (document.hidden) return;
      loadList();
      if (activeRef.current) loadThread(activeRef.current);
    }, POLL_MS);
    return () => clearInterval(timer);
  }, [loadList, loadThread]);

  /* ---------- actions ---------- */
  const openConversation = (id) => {
    activeRef.current = id;
    setActiveId(id);
    setDraft("");
    setConversations((prev) => prev.map((c) => (c.id === id ? { ...c, unread: 0 } : c)));
    loadThread(id);
  };

  const closeConversation = () => {
    activeRef.current = null;
    setActiveId(null);
  };

  const handleSend = async () => {
    const text = draft.trim();
    const active = conversations.find((c) => c.id === activeId);
    if (!text || !active) return;

    const id = active.id;
    const temp = { id: `tmp-${Date.now()}`, sender: "vendor", text, created_at: new Date().toISOString() };

    // show the message straight away
    setDraft("");
    setError(null);
    setThreads((prev) => ({ ...prev, [id]: [...(prev[id] || []), temp] }));
    setConversations((prev) =>
      prev.map((c) => (c.id === id ? { ...c, last_message: text, last_at: temp.created_at } : c))
    );

    try {
      const saved = await request(`/conversations/${id}/messages`, { method: "POST", body: { text } });
      setThreads((prev) => {
        const rest = (prev[id] || []).filter((m) => m.id !== temp.id);
        // a poll may already have brought the saved message in
        return { ...prev, [id]: rest.some((m) => m.id === saved.id) ? rest : [...rest, saved] };
      });
    } catch (err) {
      console.error(err);
      setError(err.message);
      setThreads((prev) => ({ ...prev, [id]: (prev[id] || []).filter((m) => m.id !== temp.id) }));
      setDraft(text); // put the text back so it can be retried
    }
  };

  const handleKeyDown = (e) => {
    if (e.key === "Enter" && !e.shiftKey) {
      e.preventDefault();
      handleSend();
    }
  };

  /* ---------- derived data ---------- */
  const active = conversations.find((c) => c.id === activeId) || null;
  const activeMessages = threads[activeId] || [];

  useEffect(() => {
    bottomRef.current?.scrollIntoView({ block: "end" });
  }, [activeId, activeMessages.length]);

  const visibleConversations = useMemo(() => {
    const q = search.trim().toLowerCase();
    return conversations
      .filter((c) => (c.couple_name || "").toLowerCase().includes(q))
      .sort((a, b) => new Date(b.last_at || 0) - new Date(a.last_at || 0));
  }, [conversations, search]);

  // group the open chat by day
  const thread = useMemo(() => {
    const out = [];
    activeMessages.forEach((m, i) => {
      const prev = activeMessages[i - 1];
      if (!prev || !sameDay(prev.created_at, m.created_at)) {
        out.push({ type: "day", key: `d-${m.id}`, label: fmtDayLabel(m.created_at) });
      }
      out.push({ type: "msg", key: m.id, message: m });
    });
    return out;
  }, [activeMessages]);

  return (
    <div className="app">
      <Sidebar open={sidebarOpen} onClose={() => setSidebarOpen(false)} />

      <main className="main">
        <Navbar onMenuClick={() => setSidebarOpen((v) => !v)} />

        <div className="content">
          {error && (
            <p style={{ color: "#9c2b2b", margin: "0 0 12px" }} role="alert">
              Error: {error}
            </p>
          )}

          <div className={`chat-shell ${active ? "chat-open" : ""}`}>
            {/* ---------- conversation list ---------- */}
            <aside className="chat-list" aria-label="Conversations">
              <div className="chat-list-head">
                <h2>Messages</h2>
                <input
                  type="search"
                  className="chat-search"
                  placeholder="Search couples"
                  value={search}
                  onChange={(e) => setSearch(e.target.value)}
                  aria-label="Search couples"
                />
              </div>

              <ul className="chat-items">
                {loadingList && <li className="chat-empty-list">Loading...</li>}
                {!loadingList && visibleConversations.length === 0 && (
                  <li className="chat-empty-list">No conversations yet</li>
                )}
                {visibleConversations.map((c) => (
                  <li key={c.id}>
                    <button
                      className={`chat-item ${c.id === activeId ? "active" : ""}`}
                      onClick={() => openConversation(c.id)}
                    >
                      <span className={`couple-avatar chat-avatar ${AVATAR_COLORS[c.id % AVATAR_COLORS.length]}`}>
                        {initials(c.couple_name)}
                      </span>
                      <span className="chat-item-body">
                        <span className="chat-item-top">
                          <span className="chat-item-name">{c.couple_name}</span>
                          <span className={`chat-item-time ${c.unread ? "has-unread" : ""}`}>
                            {fmtListTime(c.last_at)}
                          </span>
                        </span>
                        <span className="chat-item-bottom">
                          <span className="chat-item-preview">{c.last_message}</span>
                          {c.unread > 0 && <span className="chat-unread">{c.unread}</span>}
                        </span>
                      </span>
                    </button>
                  </li>
                ))}
              </ul>
            </aside>

            {/* ---------- open chat ---------- */}
            <section className="chat-window" aria-label="Chat">
              {!active ? (
                <div className="chat-placeholder">
                  <h3>Select a couple to start chatting</h3>
                  <p>Pick a conversation on the left to read and reply to their messages.</p>
                </div>
              ) : (
                <>
                  <header className="chat-head">
                    <button className="chat-back" onClick={closeConversation} aria-label="Back to conversations">
                      ←
                    </button>
                    <span className={`couple-avatar chat-avatar ${AVATAR_COLORS[active.id % AVATAR_COLORS.length]}`}>
                      {initials(active.couple_name)}
                    </span>
                    <h3>{active.couple_name}</h3>
                  </header>

                  <div className="chat-thread">
                    {thread.map((row) =>
                      row.type === "day" ? (
                        <div key={row.key} className="chat-day">
                          <span>{row.label}</span>
                        </div>
                      ) : (
                        <div
                          key={row.key}
                          className={`chat-bubble ${row.message.sender === "vendor" ? "mine" : "theirs"}`}
                        >
                          <p>{row.message.text}</p>
                          <time>{fmtTime(row.message.created_at)}</time>
                        </div>
                      )
                    )}
                    <div ref={bottomRef} />
                  </div>

                  <div className="chat-composer">
                    <textarea
                      rows={1}
                      value={draft}
                      onChange={(e) => setDraft(e.target.value)}
                      onKeyDown={handleKeyDown}
                      placeholder="Type a message"
                      aria-label="Type a message"
                      maxLength={2000}
                    />
                    <button className="btn-gold chat-send" onClick={handleSend} disabled={!draft.trim()}>
                      Send
                    </button>
                  </div>
                </>
              )}
            </section>
          </div>
        </div>

        {/* <footer className="footer">
          WeddingWiz — © 2024 WeddingWiz · Privacy Policy · Terms of Service · Support
        </footer> */}
      </main>
    </div>
  );
}