import React, { useState, useEffect } from "react";
import { useParams, Navigate } from "react-router-dom";
import Navbar from "../../components/Vendors_Component/Navbar/Navbar";
import Footer from "../../components/Vendors_Component/footer/Footer";
import ImageGallery from "../../components/Vendors_Component/ImageGallery/ImageGallery";
import VendorInfoHeader from "../../components/Vendors_Component/VendorInfoHeader/VendorInfoHeader";
import InfoCardsGrid from "../../components/Vendors_Component/InfoCardsGrid/InfoCardsGrid";
import AboutSection from "../../components/Vendors_Component/AboutSection/AboutSection";
import BookingSidebar from "../../components/Vendors_Component/BookingSidebar/BookingSidebar";
import MenuPackagesTable from "../../components/Vendors_Component/MenuPackagesTable/MenuPackagesTable";
import ReviewsSection from "../../components/Vendors_Component/ReviewsSection/ReviewsSection";
import FAQSection from "../../components/Vendors_Component/FAQSection/FAQSection";
import AddonsTable from "../../components/Vendors_Component/AddonsTable/AddonsTable";
import AmenitiesSection from "../../components/Vendors_Component/AmenitiesSection/AmenitiesSection";
import { CateringDetailPage } from "../../api/VendorDetailPages/VendorDetailPage.jsx";
import useBookNow from "../../hooks/useBookNow";
import "./tokens.css";
import "./PageLayout.css";

/** Route: /Vendor_Profile_Page/catering/:id */
export default function CateringPage() {
  const { id } = useParams();
  const [vendor, setVendor] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);

  // hooks must run on every render, so this stays ABOVE the early returns
  const handleBookNow = useBookNow(vendor);

  useEffect(() => {
    const fetchCateringDetails = async () => {
      setLoading(true);
      try {
        const details = await CateringDetailPage(id);
        if (details?.data) setVendor(details.data);
        else setError(true);
      } catch (err) {
        console.error("Error fetching catering details:", err);
        setError(true);
      } finally {
        setLoading(false);
      }
    };

    fetchCateringDetails();
  }, [id]);

  if (loading) return <div className="vp-loading">Loading...</div>;
  if (error || !vendor) return <Navigate to="/" replace />;

  const details = vendor.categoryDetails || {};

  const infoCards = [
    { label: "Pax Range", value: details.min_pax ? `${details.min_pax}+ Persons` : "N/A", icon: "users" },
    { label: "Service Type", value: details.service_type || "N/A", icon: "utensils" },
    { label: "Buffet/Live", value: details.buffet_live || "N/A", icon: "sparkles" },
    { label: "Staffing", value: details.staffing_notice || "N/A", icon: "clock" },
  ];

  const booking = {
    priceLabel: "Starts from",
    priceValue: vendor.price_label,
  };

  const packages = (details.packages || []).map((p) => ({
    name: p.name,
    profile: p.profile,
    price: p.price,
    highlight: !!p.is_highlighted,
  }));

  const addonRows = (details.addons || []).map((a) => [a.addon_name, a.price]);

  const reviews = (vendor.reviews || []).map((r) => ({
    name: r.reviewer_name,
    eventType: r.event_type,
    rating: r.rating,
    comment: r.comment,
  }));

  return (
    <div className="vp-page">
      <Navbar breadcrumbLabel="Catering" breadcrumbHref="/catering" />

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
          {packages.length > 0 && <MenuPackagesTable packages={packages} />}
          {addonRows.length > 0 && (
            <AddonsTable
              title="Event Add-ons"
              columns={["Add-on", "Price"]}
              rows={addonRows}
            />
          )}
          <ReviewsSection title="Guest Experiences" reviews={reviews} />
          <FAQSection faqs={vendor.faqs} />
        </div>
      </main>

      <Footer />
    </div>
  );
}