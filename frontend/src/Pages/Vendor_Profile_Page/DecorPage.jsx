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
import AmenitiesSection from "../../components/Vendors_Component/AmenitiesSection/AmenitiesSection";
import { DecorDetailPage } from "../../api/VendorDetailPages/VendorDetailPage.jsx";
import useBookNow from "../../hooks/useBookNow";
import "./tokens.css";
import "./PageLayout.css";

/** Route: /Vendor_Profile_Page/decor/:id */
export default function DecorPage() {
  const { id } = useParams();
  const [vendor, setVendor] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);

  // hooks must run on every render, so this stays ABOVE the early returns
  const handleBookNow = useBookNow(vendor);

  useEffect(() => {
    const fetchDecorDetails = async () => {
      setLoading(true);
      try {
        const details = await DecorDetailPage(id);
        if (details?.data) setVendor(details.data);
        else setError(true);
      } catch (err) {
        console.error("Error fetching decor details:", err);
        setError(true);
      } finally {
        setLoading(false);
      }
    };

    fetchDecorDetails();
  }, [id]);

  if (loading) return <div className="vp-loading">Loading...</div>;
  if (error || !vendor) return <Navigate to="/" replace />;

  const details = vendor.categoryDetails || {};

  const infoCards = [
    { label: "Decor Type", value: details.decor_type || "N/A", icon: "sparkles" },
    { label: "Style", value: details.theme || "N/A", icon: "palette" },
    { label: "Starting Price", value: vendor.price_label || "N/A", icon: "clock" },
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

  const reviews = (vendor.reviews || []).map((r) => ({
    name: r.reviewer_name,
    eventType: r.event_type,
    rating: r.rating,
    comment: r.comment,
  }));

  return (
    <div className="vp-page">
      <Navbar breadcrumbLabel="Wedding Decor" breadcrumbHref="/decor" />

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
              <BookingSidebar booking={booking} onBookNow={handleBookNow} vendorId={vendor.id}/>
            </div>
          </div>
        </div>

        <div className="vp-page__full-width">
          {tiers.length > 0 && <PackageTiers title="Packages" tiers={tiers} />}
          <ReviewsSection title="What Couples Say" reviews={reviews} />
          <FAQSection faqs={vendor.faqs} />
        </div>
      </main>

      <Footer />
    </div>
  );
}