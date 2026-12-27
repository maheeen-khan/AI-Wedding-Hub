import React, { useState, useEffect, useRef, useMemo, useCallback } from "react";
import { useNavigate } from "react-router-dom";
import { useSearchParams } from "react-router-dom";
import Navbar from '../clientPages/clientComponents/Navbar'
import "./Client_Side_Chatbox_Page.css";

/*
  Chat page for couples (users with role "client").
  Route example: /client/messages
  Open a specific chat with /client/messages?c=<conversationId>

  Render it under your client navbar like your other client pages.
  If the chat is too tall or short for the screen, change --cm-nav-height
  at the top of ClientMessages.css to your navbar's height.
*/

const API_BASE = "http://localhost:5000/api/chat";
const POLL_MS = 5000; // how often to check for new messages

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

export default function ClientMessages() {
  const [params] = useSearchParams();
  const initialId = Number(params.get("c")) || null;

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

  const openConversation = useCallback(
    (id) => {
      activeRef.current = id;
      setActiveId(id);
      setDraft("");
      setConversations((prev) => prev.map((c) => (c.id === id ? { ...c, unread: 0 } : c)));
      loadThread(id);
    },
    [loadThread]
  );

  const closeConversation = () => {
    activeRef.current = null;
    setActiveId(null);
  };

  // first load, then open the chat from ?c=<id> if there is one
  useEffect(() => {
    (async () => {
      await loadList();
      if (initialId) openConversation(initialId);
    })();
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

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
  const handleSend = async () => {
    const text = draft.trim();
    const active = conversations.find((c) => c.id === activeId);
    if (!text || !active) return;

    const id = active.id;
    const temp = { id: `tmp-${Date.now()}`, sender: "couple", text, created_at: new Date().toISOString() };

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
      .filter((c) => (c.vendor_name || "").toLowerCase().includes(q))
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
    <>
    <Navbar/>
    
    <div className="cm-page">
      
      {error && (
        <p className="cm-error" role="alert">
          Error: {error}
        </p>
      )}

      <div className={`cm-shell ${active ? "cm-open" : ""}`}>
        {/* ---------- conversation list ---------- */}
        <aside className="cm-list" aria-label="Conversations">
          <div className="cm-list-head">
            <h2>Messages</h2>
            <input
              type="search"
              className="cm-search"
              placeholder="Search vendors"
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              aria-label="Search vendors"
            />
          </div>

          <ul className="cm-items">
            {loadingList && <li className="cm-empty-list">Loading...</li>}
            {!loadingList && visibleConversations.length === 0 && (
              <li className="cm-empty-list">No conversations yet</li>
            )}
            {visibleConversations.map((c) => (
              <li key={c.id}>
                <button
                  className={`cm-item ${c.id === activeId ? "active" : ""}`}
                  onClick={() => openConversation(c.id)}
                >
                  <span className={`cm-avatar c${c.id % 4}`}>{initials(c.vendor_name)}</span>
                  <span className="cm-item-body">
                    <span className="cm-item-top">
                      <span className="cm-item-name">{c.vendor_name}</span>
                      <span className={`cm-item-time ${c.unread ? "has-unread" : ""}`}>
                        {fmtListTime(c.last_at)}
                      </span>
                    </span>
                    <span className="cm-item-bottom">
                      <span className="cm-item-preview">{c.last_message || "No messages yet"}</span>
                      {c.unread > 0 && <span className="cm-unread">{c.unread}</span>}
                    </span>
                  </span>
                </button>
              </li>
            ))}
          </ul>
        </aside>

        {/* ---------- open chat ---------- */}
        <section className="cm-window" aria-label="Chat">
          {!active ? (
            <div className="cm-placeholder">
              <h3>Select a vendor to start chatting</h3>
              <p>Pick a conversation on the left to continue talking to your vendor.</p>
            </div>
          ) : (
            <>
              <header className="cm-head">
                <button className="cm-back" onClick={closeConversation} aria-label="Back to conversations">
                  ←
                </button>
                <span className={`cm-avatar c${active.id % 4}`}>{initials(active.vendor_name)}</span>
                <h3>{active.vendor_name}</h3>
              </header>

              <div className="cm-thread">
                {thread.length === 0 && (
                  <div className="cm-day">
                    <span>No messages yet. Say hello!</span>
                  </div>
                )}
                {thread.map((row) =>
                  row.type === "day" ? (
                    <div key={row.key} className="cm-day">
                      <span>{row.label}</span>
                    </div>
                  ) : (
                    <div
                      key={row.key}
                      className={`cm-bubble ${row.message.sender === "couple" ? "mine" : "theirs"}`}
                    >
                      <p>{row.message.text}</p>
                      <time>{fmtTime(row.message.created_at)}</time>
                    </div>
                  )
                )}
                <div ref={bottomRef} />
              </div>

              <div className="cm-composer">
                <textarea
                  rows={1}
                  value={draft}
                  onChange={(e) => setDraft(e.target.value)}
                  onKeyDown={handleKeyDown}
                  placeholder="Type a message"
                  aria-label="Type a message"
                  maxLength={2000}
                />
                <button className="cm-send" onClick={handleSend} disabled={!draft.trim()}>
                  Send
                </button>
              </div>
            </>
          )}
        </section>
      </div>
      
    </div>
    </>
  );
}