import React from 'react'
import { useLocation } from 'react-router-dom';
import Navbar from '../clientComponents/Navbar2';
import Footer from '../clientComponents/Footer';

// which hero photo each category page uses (images are set in LandingPage.css)
const HERO_BY_PATH = {
    '/venue': 'hero-venue',
    '/catering': 'hero-catering',
    '/photography': 'hero-photography',
    '/decor': 'hero-decor',
    '/makeup': 'hero-makeup',
    '/car-rental': 'hero-car',
};

const BasePage = ({ mainheading, subhead, children, recommendation = 'True' }) => {
    const { pathname } = useLocation();
    const heroClass = HERO_BY_PATH[pathname] || 'hero-venue';

    return (
        <>
            <Navbar />

            <div className="venues-page">

                {/* ── Hero Banner ── */}
                <div className={`vendor-hero ${heroClass}`}>
                    <h1 className="hero-title">{mainheading}</h1>
                    <p className="hero-sub">{subhead}</p>
                </div>

                <div className="container-xl py-4">

                    {/* ── Recommended Section ── */}
                    <div className="my-4">
                        {recommendation === 'True' && (
                            <>
                                <div className="d-flex align-items-center gap-2 mb-1">
                                    <span className="recommended-star">&#9733;</span>
                                    <h4 className="section-heading mb-0">Recommended for You</h4>
                                </div>
                                <p className="section-sub mb-1 ps-2">
                                    Based on your wedding profile and preferences
                                </p>
                            </>
                        )}
                        <div className="row g-3">
                            {children}
                        </div>
                    </div>

                </div>
            </div>

            <Footer />
        </>
    )
}

export default BasePage