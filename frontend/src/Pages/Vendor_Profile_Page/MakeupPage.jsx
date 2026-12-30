import { useParams, Navigate } from "react-router-dom";
import { useState, useEffect } from "react";
import Navbar from "../../components/Vendors_Component/Navbar/Navbar";
import Footer from "../../components/Vendors_Component/footer/Footer";
import ImageGallery from "../../components/Vendors_Component/ImageGallery/ImageGallery";
import VendorInfoHeader from "../../components/Vendors_Component/VendorInfoHeader/VendorInfoHeader";
import InfoCardsGrid from "../../components/Vendors_Component/InfoCardsGrid/InfoCardsGrid";
import AboutSection from "../../components/Vendors_Component/AboutSection/AboutSection";
import BookingSidebar from "../../components/Vendors_Component/BookingSidebar/BookingSidebar";
import MenuPackagesTable from "../../components/Vendors_Component/MenuPackagesTable/MenuPackagesTable";
import EnhancementsList from "../../components/Vendors_Component/EnhancementsList/EnhancementsList";
import ReviewsSection from "../../components/Vendors_Component/ReviewsSection/ReviewsSection";
import FAQSection from "../../components/Vendors_Component/FAQSection/FAQSection";
import AmenitiesSection from "../../components/Vendors_Component/AmenitiesSection/AmenitiesSection";
import useBookNow from "../../hooks/useBookNow";
import "./tokens.css";
import "./PageLayout.css";

const API = "http://localhost:5000/api";

/** Route: /Vendor_Profile_Page/makeup/:id */
export default function MakeupPage() {
  const { id } = useParams();
  const [vendor, setVendor] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);

  // hooks must run on every render, so this stays ABOVE the early returns
  const handleBookNow = useBookNow(vendor);

  useEffect(() => {
    let ignore = false;

    setLoading(true);
    setError(false);
    setVendor(null);

    fetch(`${API}/vendors/makeup/${id}`)
      .then((res) => res.json())
      .then((data) => {
        if (ignore) return;
        if (data.success) setVendor(data.data);
        else setError(true);
        setLoading(false);
      })
      .catch((err) => {
        console.error("Error fetching makeup details:", err);
        if (ignore) return;
        setError(true);
        setLoading(false);
      });

    return () => {
      ignore = true;
    };
  }, [id]);

  if (loading) return <div className="vp-loading">Loading...</div>;
  if (error || !vendor) return <Navigate to="/" replace />;

  const details = vendor.categoryDetails || {};

  const packages = (details.packages || []).map((p) => ({
    name: p.name,
    profile: p.profile,
    price: p.price,
    highlight: !!p.is_highlighted,
  }));

  const enhancements = (details.addons || []).map((a) => ({
    name: a.addon_name,
    price: a.price,
  }));

  const images = (vendor.images || []).map((img) => img.image_url);

  const infoCards = [
    { label: "Artist Type", value: details.artist_type || "N/A", icon: "palette" },
    { label: "Experience", value: details.experience_years ? `${details.experience_years} Years` : "N/A", icon: "clock" },
    { label: "Starting Price", value: vendor.price_label || "N/A", icon: "sparkles" },
    { label: "Location", value: vendor.location || "N/A", icon: "building" },
  ];

  const booking = {
    priceLabel: "Starting from",
    priceValue: vendor.price_label,
  };

  const reviews = (vendor.reviews || []).map((r) => ({
    name: r.reviewer_name,
    eventType: r.event_type,
    rating: r.rating,
    comment: r.comment,
  }));

  return (
    <div className="vp-page">
      <Navbar breadcrumbLabel={vendor.breadcrumbLabel || "Makeup"} breadcrumbHref="/makeup" />

      <main className="vp-page__main">
        <ImageGallery images={images} vendorName={vendor.name} />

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
            <AmenitiesSection amenities={vendor.amenities || []} />
          </div>

          <div className="vp-page__side-col">
            <div className="vp-page__side-col-sticky">
              <BookingSidebar booking={booking} onBookNow={handleBookNow} vendorId={vendor.id} />
            </div>
          </div>
        </div>

        <div className="vp-page__full-width">
          {packages.length > 0 && (
            <MenuPackagesTable title="Signature Packages" packages={packages} />
          )}
          {enhancements.length > 0 && <EnhancementsList items={enhancements} />}
          <ReviewsSection title="What Brides Say" reviews={reviews} />
          <FAQSection faqs={vendor.faqs || []} />
        </div>
      </main>

      <Footer />
    </div>
  );
}