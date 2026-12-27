
import React, { useState, useEffect } from "react";
import { Link, NavLink, useLocation, useNavigate } from "react-router-dom";
import SearchModal from "./SearchModal.jsx";
import { useAuth } from "../../../context/AuthContext.jsx";
import { toast } from "sonner";
import "../LandingPage/LandingPage.css";

const VENDOR_LINKS = [
  { to: "/venue", label: "Venue" },
  { to: "/catering", label: "Catering" },
  { to: "/photography", label: "Photography" },
  { to: "/decor", label: "Decor" },
  { to: "/makeup", label: "Makeup" },
  { to: "/car-rental", label: "Car Rental" },
];

const LINKS = [
  { to: "/", label: "Home", end: true },
  { to: "/Chatbot", label: "AI Planner" },
  { to: "/Invitation", label: "Invitations" },
  { to: "/contact-us", label: "Contact Us" },
];

const Navbar = () => {
  const { user, logout } = useAuth();
  const navigate = useNavigate();
  const { pathname } = useLocation();

  const [open, setOpen] = useState(false);
  const [vendorDropdownOpen, setVendorDropdownOpen] = useState(false);

  useEffect(() => {
    setOpen(false);
    setVendorDropdownOpen(false);
  }, [pathname]);

  const handleLogout = () => {
    logout();
    toast.success("You have been logged out successfully!");
    navigate("/login", { replace: true });
  };

  const isVendorActive = VENDOR_LINKS.some(
    (item) => pathname === item.to
  );

  return (
    <>
      <SearchModal />

      <nav className="navbar navbar-expand-lg custom-navbar">
        <div className="container navbar-container">

          {/* Logo */}
          <Link className="navbar-brand logo" to="/">
            Wedding<span>Hub</span>
          </Link>

          {/* Mobile Toggle */}
          <button
            className={`navbar-toggler custom-toggler ${
              open ? "toggler-open" : ""
            }`}
            type="button"
            aria-label="Toggle navigation"
            aria-expanded={open}
            aria-controls="navbarNav"
            onClick={() => setOpen(!open)}
          >
            <span></span>
            <span></span>
            <span></span>
          </button>

          {/* Navigation */}
          <div
            className={`collapse navbar-collapse ${open ? "show" : ""}`}
            id="navbarNav"
          >
            <ul className="navbar-nav mx-auto nav-menu">

              {/* Normal Links */}
              {LINKS.slice(0, 1).map((item) => (
                <li className="nav-item" key={item.to}>
                  <NavLink
                    to={item.to}
                    end={item.end}
                    className={({ isActive }) =>
                      `nav-link custom-nav-link ${
                        isActive ? "active-link" : ""
                      }`
                    }
                  >
                    {item.label}
                  </NavLink>
                </li>
              ))}

              {/* Vendors Dropdown */}
              <li className="nav-item vendor-dropdown">
                <button
                  type="button"
                  className={`nav-link custom-nav-link vendor-dropdown-toggle ${
                    isVendorActive ? "active-link" : ""
                  }`}
                  onClick={() =>
                    setVendorDropdownOpen(!vendorDropdownOpen)
                  }
                  aria-expanded={vendorDropdownOpen}
                >
                  Vendors &nbsp;
                  <i
                    className={`bi ${
                      vendorDropdownOpen
                        ? "bi-chevron-up"
                        : "bi-chevron-down"
                    }`}
                  ></i>
                </button>

                {vendorDropdownOpen && (
                  <ul className="vendor-dropdown-menu">
                    {VENDOR_LINKS.map((item) => (
                      <li key={item.to}>
                        <NavLink
                          to={item.to}
                          className={({ isActive }) =>
                            `vendor-dropdown-item ${
                              isActive ? "active" : ""
                            }`
                          }
                        >
                          {item.label}
                        </NavLink>
                      </li>
                    ))}
                  </ul>
                )}
              </li>

              {/* Remaining Normal Links */}
              {LINKS.slice(1).map((item) => (
                <li className="nav-item" key={item.to}>
                  <NavLink
                    to={item.to}
                    className={({ isActive }) =>
                      `nav-link custom-nav-link ${
                        isActive ? "active-link" : ""
                      }`
                    }
                  >
                    {item.label}
                  </NavLink>
                </li>
              ))}

            </ul>

            {/* Right Actions */}
            <div className="nav-actions">
              {user ? (
                <>
                  <button
                    className="search-btn"
                    type="button"
                    aria-label="Search"
                    data-bs-toggle="modal"
                    data-bs-target="#searchModal"
                  >
                    <i className="bi bi-search"></i>
                  </button>

                  <button onClick={handleLogout} className="signup-btn">
                    Logout
                  </button>
                </>
              ) : (
                <>
                  <button
                    type="button"
                    onClick={() => navigate("/login")}
                    className="login-btn"
                  >
                    Login
                  </button>

                  <button
                    type="button"
                    onClick={() => navigate("/sign-up")}
                    className="signup-btn"
                  >
                    Sign Up
                    <i className="bi bi-arrow-up-right"></i>
                  </button>
                </>
              )}
            </div>
          </div>
        </div>
      </nav>
    </>
  );
};

export default Navbar;
