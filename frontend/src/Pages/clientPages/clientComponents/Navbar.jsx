
import React, { useState, useEffect } from "react";
import { Link, NavLink, useLocation } from "react-router-dom";
import SearchModal from "./SearchModal.jsx";
import "../LandingPage/LandingPage.css";


const LINKS = [
  { to: "/", label: "Home", end: true },
  { to: "/vendors", label: "Vendors" },
  { to: "/Chatbot", label: "AI Planner" },
  { to: "/Invitation", label: "Invitations" },
  { to: "/contact-us", label: "Contact Us" },
];

const Navbar = () => {
  const [open, setOpen] = useState(false);
  const { pathname } = useLocation();

  useEffect(() => {
    setOpen(false);
  }, [pathname]);

  return (
    <>
      <SearchModal />

      <nav className="navbar navbar-expand-lg custom-navbar">
        <div className="container navbar-container">

          {/* Logo */}
          <Link className="navbar-brand logo" to="/">
            Wedding<span>Hub</span>
            <span className="logo-dot">.</span>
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
            className={`collapse navbar-collapse ${
              open ? "show" : ""
            }`}
            id="navbarNav"
          >
            <ul className="navbar-nav mx-auto nav-menu">
              {LINKS.map((item) => (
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
            </ul>

            {/* Right Actions */}
            <div className="nav-actions">

              <button
                className="search-btn"
                type="button"
                aria-label="Search"
                data-bs-toggle="modal"
                data-bs-target="#searchModal"
              >
                <i className="bi bi-search"></i>
              </button>

              <Link className="login-link" to="/login">
                Login
              </Link>

              <Link className="signup-btn" to="/sign-up">
                Sign Up
                <i className="bi bi-arrow-up-right"></i>
              </Link>

            </div>
          </div>
        </div>
      </nav>
    </>
  );
};

export default Navbar;
