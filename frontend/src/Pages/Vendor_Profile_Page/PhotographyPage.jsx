import React, { useState, useEffect } from "react";
import { useParams, Navigate } from "react-router-dom";
import Navbar from "../../components/Vendors_Component/Navbar/Navbar";
import Footer from "../../components/Vendors_Component/footer/Footer";
import ImageGallery from "../../components/Vendors_Component/ImageGallery/ImageGallery";
import VendorInfoHeader from "../../components/Vendors_Component/VendorInfoHeader/VendorInfoHeader";
import InfoCardsGrid from "../../components/Vendors_Component/InfoCardsGrid/InfoCardsGrid";
import AboutSection from "../../components/Vendors_Component/AboutSection/AboutSection";
import BookingSidebar from "../../components/Vendors_Component/BookingSidebar/BookingSidebar";
import ReviewsSection from "../../components/Vendors_Component/ReviewsSection/ReviewsSection";
import FAQSection from "../../components/Vendors_Component/FAQSection/FAQSection";
import PackageTiers from "../../components/Vendors_Component/PackageTiers/PackageTiers";
import PortfolioGrid from "../../components/Vendors_Component/PortfolioGrid/PortfolioGrid";
import AmenitiesSection from "../../components/Vendors_Component/AmenitiesSection/AmenitiesSection";
import { PhotographyDetailPage } from "../../api/VendorDetailPages/VendorDetailPage.jsx";
import useBookNow from "../../hooks/useBookNow";
import "./tokens.css";
import "./PageLayout.css";

/** Route: /Vendor_Profile_Page/photography/:id */
export default function PhotographyPage() {
  const { id } = useParams();
  const [vendor, setVendor] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);

  // hooks must run on every render, so this stays ABOVE the early returns
  const handleBookNow = useBookNow(vendor);

  useEffect(() => {
    const fetchPhotographyDetails = async () => {
      setLoading(true);
      try {
        const details = await PhotographyDetailPage(id);
        if (details?.data) setVendor(details.data);
        else setError(true);
      } catch (err) {
        console.error("Error fetching photography details:", err);
        setError(true);
      } finally {
        setLoading(false);
      }
    };

    fetchPhotographyDetails();
  }, [id]);

  if (loading) return <div className="vp-loading">Loading...</div>;
  if (error || !vendor) return <Navigate to="/" replace />;

  const details = vendor.categoryDetails || {};

  const infoCards = [
    { label: "Coverage", value: details.coverage_type || "N/A", icon: "clock" },
    { label: "Equipment", value: details.equipment || "N/A", icon: "camera" },
    { label: "Delivery", value: details.delivery_days ? `${details.delivery_days} days` : "N/A", icon: "clock" },
    { label: "Team Size", value: details.team_size ? `${details.team_size} professionals` : "N/A", icon: "users" },
  ];

  const booking = {
    priceLabel: "Starting from",
    priceValue: vendor.price_label,
  };

  const tiers = (details.packages || []).map((p) => ({
    name: p.name,
    price: p.price,
    features: (p.profile || "")
      .split(",")
      .map((f) => f.trim())
      .filter(Boolean),
    highlight: !!p.is_highlighted,
    ctaLabel: `Select ${p.name}`,
  }));

  const portfolio = (vendor.images || []).map((img) => ({
    src: img.image_url,
    alt: img.alt_text || `${vendor.name} portfolio`,
  }));

  const reviews = (vendor.reviews || []).map((r) => ({
    name: r.reviewer_name,
    eventType: r.event_type,
    rating: r.rating,
    comment: r.comment,
  }));

  return (
    <div className="vp-page">
      <Navbar breadcrumbLabel="Photography" breadcrumbHref="/photography" />

      <main className="vp-page__main">
        <ImageGallery
          images={vendor.images?.map((img) => img.image_url) || []}
          vendorName={vendor.name}
        />

        <div className="vp-page__columns">
          <div className="vp-page__main-col">
            <VendorInfoHeader
              tags={vendor.tags}
              name={vendor.name}
              location={`${vendor.location}, ${vendor.city}`}
              rating={vendor.rating}
              reviewCount={vendor.review_count}
            />
            <InfoCardsGrid cards={infoCards} />
            <AboutSection vendorName={vendor.name} about={vendor.about} />
            {vendor.amenities?.length > 0 && (
              <AmenitiesSection amenities={vendor.amenities} />
            )}
          </div>

          <div className="vp-page__side-col">
            <div className="vp-page__side-col-sticky">
              <BookingSidebar booking={booking} onBookNow={handleBookNow} vendorId={vendor.id} />
            </div>
          </div>
        </div>

        <div className="vp-page__full-width">
          {tiers.length > 0 && <PackageTiers title="Packages" tiers={tiers} />}
          {portfolio.length > 0 && <PortfolioGrid images={portfolio} />}
          <ReviewsSection title="What Couples Say" reviews={reviews} />
          <FAQSection faqs={vendor.faqs} />
        </div>
      </main>

      <Footer />
    </div>
  );
}