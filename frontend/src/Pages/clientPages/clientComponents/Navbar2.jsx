import React, { useState, useEffect } from "react";
import { Link, NavLink, useLocation } from "react-router-dom";
import coupleDp from "../../../assets/coupleDp.png";
import SearchModal from "./SearchModal";
import "../LandingPage/LandingPage.css";

const LINKS = [
  { to: "/venue", label: "Venues" },
  { to: "/catering", label: "Catering" },
  { to: "/photography", label: "Photography" },
  { to: "/decor", label: "Decor" },
  { to: "/makeup", label: "Makeup" },
  { to: "/car-rental", label: "Car Rental" },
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
        <div className="container">
          <Link className="navbar-brand logo" to="/">
            Wedding<span>Hub</span>
            <span>.</span>
          </Link>

          <button
            className={`navbar-toggler custom-toggler ${open ? "toggler-open" : ""}`}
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

          <div className={`collapse navbar-collapse ${open ? "show" : ""}`} id="navbarNav">
            <ul className="navbar-nav mx-auto nav-menu">
              {LINKS.map((item) => (
                <li className="nav-item" key={item.to}>
                  <NavLink
                    to={item.to}
                    className={({ isActive }) =>
                      `nav-link custom-nav-link ${isActive ? "active-link" : ""}`
                    }
                  >
                    {item.label}
                  </NavLink>
                </li>
              ))}
            </ul>

            <div className="nav-actions justify-content-center">
              <button
                className="search-btn"
                type="button"
                aria-label="Search"
                data-bs-toggle="modal"
                data-bs-target="#searchModal"
              >
                <i className="bi bi-search"></i>
              </button>

              <img src={coupleDp} alt="Couple" className="nav-avatar" />
            </div>
          </div>
        </div>
      </nav>
    </>
  );
};

export default Navbar;