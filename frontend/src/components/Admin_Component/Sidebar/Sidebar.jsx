
import "./Sidebar.css";
import { useNavigate } from "react-router-dom";
import { useAuth } from "../../../context/AuthContext.jsx";
import { toast } from "sonner";

const navItems = [
  { label: "Dashboard", icon: "⊞" },
  { label: "Manage Vendors", icon: "🏪" },
  { label: "Manage Users", icon: "👤" },
];

export default function Sidebar({
  activeNav,
  setActiveNav,
  isOpen,
  onClose,
}) {
  const { logout } = useAuth();
  const navigate = useNavigate();

  const handleNavClick = (label) => {
    setActiveNav(label);

    if (onClose) onClose();
  };

  // Logout functionality
  const handleLogout = () => {
    logout();
    toast.success("You have been logged out successfully!");
    navigate("/login", { replace: true });
  };

  return (
    <>
      {isOpen && (
        <div
          className="sidebar__overlay"
          onClick={onClose}
          aria-hidden="true"
        />
      )}

      <aside className={`sidebar${isOpen ? " sidebar--open" : ""}`}>
        <button
          className="sidebar__close"
          onClick={onClose}
          aria-label="Close menu"
        >
          ✕
        </button>

        <div className="sidebar__brand">
          <span className="sidebar__brand-icon">💍</span>

          <div className="sidebar__brand-text">
            <div className="sidebar__brand-name">WeddingWala</div>
            <div className="sidebar__brand-sub">ADMIN PANEL</div>
          </div>
        </div>

        <nav className="sidebar__nav">
          {navItems.map((item) => (
            <button
              key={item.label}
              className={`sidebar__nav-item${
                activeNav === item.label
                  ? " sidebar__nav-item--active"
                  : ""
              }`}
              onClick={() => handleNavClick(item.label)}
              title={item.label}
            >
              <span className="sidebar__nav-icon">{item.icon}</span>
              <span className="sidebar__nav-label">{item.label}</span>
            </button>
          ))}
        </nav>

        <div className="sidebar__footer">
          <button className="sidebar__nav-item" title="Settings">
            <span className="sidebar__nav-icon">⚙️</span>
            <span className="sidebar__nav-label">Settings</span>
          </button>

          <button className="sidebar__nav-item" title="Support">
            <span className="sidebar__nav-icon">❓</span>
            <span className="sidebar__nav-label">Support</span>
          </button>

          {/* Logout Button */}
          <button
            className="sidebar__logout"
            title="Logout"
            onClick={handleLogout}
          >
            <span className="sidebar__nav-icon">↪</span>
            <span className="sidebar__nav-label">Logout</span>
          </button>
        </div>
      </aside>
    </>
  );
}
