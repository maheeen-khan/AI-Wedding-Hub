
import { useState } from "react";
import { useNavigate } from "react-router-dom";
import "./Login_Page.css";
import { useAuth } from "../../../context/AuthContext";
import { toast } from "sonner";

const Logo = () => (
  <svg width="48" height="60" viewBox="0 0 48 60" fill="none" xmlns="http://www.w3.org/2000/svg">
    <ellipse cx="24" cy="16" rx="10" ry="14" fill="white" opacity="0.95" />
    <ellipse cx="24" cy="44" rx="10" ry="14" fill="#C1453A" opacity="0.85" />
    <ellipse cx="24" cy="30" rx="5" ry="5" fill="white" opacity="0.6" />
  </svg>
);

const EyeIcon = ({ open }) => (
  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
    {open ? (
      <>
        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
        <circle cx="12" cy="12" r="3" />
      </>
    ) : (
      <>
        <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94" />
        <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19" />
        <line x1="1" y1="1" x2="23" y2="23" />
      </>
    )}
  </svg>
);

const CoupleIcon = () => (
  <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z" />
  </svg>
);

const VendorIcon = () => (
  <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
    <rect x="2" y="7" width="20" height="14" rx="2" ry="2" />
    <path d="M16 7V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v2" />
    <line x1="12" y1="12" x2="12" y2="16" />
    <line x1="10" y1="14" x2="14" y2="14" />
  </svg>
);

const FlowerIcon = () => (
  <svg width="36" height="36" viewBox="0 0 32 32" fill="none" xmlns="http://www.w3.org/2000/svg">
    {[0, 60, 120, 180, 240, 300].map((deg, i) => (
      <ellipse
        key={i}
        cx="16"
        cy="9"
        rx="4"
        ry="8"
        transform={`rotate(${deg} 16 16)`}
        fill="#C1453A"
        opacity="0.5"
      />
    ))}
    <circle cx="16" cy="16" r="4" fill="#C1453A" opacity="0.6" />
  </svg>
);

export default function Login_Page() {
  const { login } = useAuth();
  const navigate = useNavigate();

  const [showPassword, setShowPassword] = useState(false);
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [activeTab] = useState("login");
  const [userType, setUserType] = useState("couple");
const [isAdminLogin, setIsAdminLogin] = useState(false);
  const [error, setError] = useState("");

  


const handleLogin = async (e) => {
  e.preventDefault();
  setError("");

  try {
    const response = await login({
      email,
      password,
      expectedRole: isAdminLogin
        ? "admin"
        : userType === "couple"
        ? "client"
        : "vendor",
    });

    if (!response.success) {
      setError(response.message);
      toast.error(response.message);
      return;
    }

    const role = response.data.role;

    toast.success("Login successful! Welcome back.");

    setTimeout(() => {
      if (role === "admin") {
        navigate("/admin/dashboard", { replace: true });
      } else if (role === "vendor") {
        navigate("/vendor_dashboard", { replace: true });
      } else if (role === "client") {
        navigate("/", { replace: true });
      }
    }, 1000);

  } catch (error) {
    console.error("Login error:", error);

    const message =
      error.message || "An error occurred. Please try again.";

    setError(message);
    toast.error(message);
  }
};


  return (
    <form onSubmit={handleLogin}>
      <div className="ww-root">
        <div className="ww-page">

          {/* LEFT PANEL */}
          <div className="ww-left">
            <div className="ww-left-overlay" />

            <div className="ww-brand-row">
              <Logo />
              <span className="ww-brand-name">WeddingWala</span>
            </div>

            <h1 className="ww-tagline">Your Journey Begins Here</h1>

            <div className="ww-divider" />

            <p className="ww-trust">
              "Trusted by 500+ couples in Karachi."
            </p>

            <div className="ww-flower">
              <FlowerIcon />
            </div>
          </div>

          {/* RIGHT PANEL */}
          <div className="ww-right">

            <nav className="ww-nav">
              <button
                type="button"
                className={`ww-nav-btn ${activeTab === "login" ? "active" : ""}`}
                onClick={() => navigate("/login")}
              >
                Login
              </button>

              <button
                type="button"
                className="ww-nav-btn"
                onClick={() => navigate("/sign-up")}
              >
                Register
              </button>
            </nav>

            <div className="ww-card">

              <h2 className="ww-card-title">Welcome Back</h2>

              <p className="ww-card-subtitle">
                Login to continue planning your perfect day.
              </p>
             
{/* COUPLE / VENDOR SELECTION */}

{!isAdminLogin ? (
  <>
    <div className="wwr-type-toggle">

      <button
        className={`wwr-type-btn ${
          userType === "couple" ? "active" : ""
        }`}
        onClick={() => setUserType("couple")}
        type="button"
      >
        <CoupleIcon />
        I am a Couple
      </button>

      <button
        className={`wwr-type-btn ${
          userType === "vendor" ? "active" : ""
        }`}
        onClick={() => setUserType("vendor")}
        type="button"
      >
        <VendorIcon />
        I am a Vendor
      </button>

    </div>

    {/* ADMIN LOGIN LINK */}

    <div className="ww-admin-link-wrapper">
      <button
        type="button"
        className="ww-admin-link"
        onClick={() => {
          setIsAdminLogin(true);
          setError("");
        }}
      >
        Login as Admin
      </button>
    </div>
  </>
) : (
  <div className="ww-admin-login-heading">
    <span>Admin Login</span>

    <button
      type="button"
      className="ww-back-login"
      onClick={() => {
        setIsAdminLogin(false);
        setError("");
      }}
    >
      Back to user login
    </button>
  </div>
)}

              {/* EMAIL */}
              <div className="ww-field-group">
                <label className="ww-label">Email Address</label>

                <div className="ww-input-wrapper">
                  <input
                    type="email"
                    placeholder="amina@example.com"
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    className="ww-input"
                    required
                  />
                </div>
              </div>

              {/* PASSWORD */}
              <div className="ww-field-group">
                <label className="ww-label">Password</label>

                <div className="ww-input-wrapper">
                  <input
                    type={showPassword ? "text" : "password"}
                    placeholder="••••••••"
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    className="ww-input"
                    required
                  />

                  <button
                    className="ww-eye-btn"
                    onClick={() => setShowPassword((v) => !v)}
                    type="button"
                    aria-label={showPassword ? "Hide password" : "Show password"}
                  >
                    <EyeIcon open={showPassword} />
                  </button>
                </div>
              </div>

              {/* ERROR */}
              {error && (
                <p className="text-danger small fst-italic mt-2">
                  {error}
                </p>
              )}

              {/* LOGIN BUTTON */}
              <button className="ww-login-btn" type="submit">
                Login
              </button>

              <div className="ww-or-row">
                <div className="ww-or-line" />
                <span className="ww-or-text">OR</span>
                <div className="ww-or-line" />
              </div>

              {/* SIGNUP LINK */}
                          <div className="ww-signup-row">
              Don't have an account?

              <span href="#"
                className="ww-signup-link"
                onClick={e => { e.preventDefault(); navigate("/sign-up"); }}>
                <a>
                  Sign Up
                </a>
              </span>
            </div>

            </div>

            <footer className="ww-footer">
              © 2024 WeddingWala. Crafted with love.
            </footer>

          </div>
        </div>
      </div>
    </form>
  );
};
