import React, { useState, useEffect } from "react";
import { useParams, Navigate } from "react-router-dom";
import Navbar from "../../components/Vendors_Component/Navbar/Navbar";
import Footer from "../../components/Vendors_Component/footer/Footer";
import ImageGallery from "../../components/Vendors_Component/ImageGallery/ImageGallery";
import VendorInfoHeader from "../../components/Vendors_Component/VendorInfoHeader/VendorInfoHeader";
import InfoCardsGrid from "../../components/Vendors_Component/InfoCardsGrid/InfoCardsGrid";
import AboutSection from "../../components/Vendors_Component/AboutSection/AboutSection";
import BookingSidebar from "../../components/Vendors_Component/BookingSidebar/BookingSidebar";
import AmenitiesSection from "../../components/Vendors_Component/AmenitiesSection/AmenitiesSection";
import PricingSection from "../../components/Vendors_Component/PricingSection/PricingSection";
import ReviewsSection from "../../components/Vendors_Component/ReviewsSection/ReviewsSection";
import FAQSection from "../../components/Vendors_Component/FAQSection/FAQSection";
import { VenueDetailPage } from "../../api/VendorDetailPages/VendorDetailPage.jsx";
import useBookNow from "../../hooks/useBookNow";
import ReviewForm from "../../components/Vendors_Component/ReviewsSection/ReviewForm.jsx";
import "./tokens.css";
import "./PageLayout.css";

const fmt = (n) => Number(n).toLocaleString("en-US", { maximumFractionDigits: 0 });

/** Route: /Vendor_Profile_Page/venue/:id */
export default function VenuePage() {
  const { id } = useParams();
  const [vendor, setVendor] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);

  // hooks must run on every render, so this stays ABOVE the early returns
  const handleBookNow = useBookNow(vendor);

  useEffect(() => {
    const fetchVenueDetails = async () => {
      setLoading(true);
      try {
        const details = await VenueDetailPage(id);
        if (details?.data) setVendor(details.data);
        else setError(true);
      } catch (err) {
        console.error("Error fetching venue details:", err);
        setError(true);
      } finally {
        setLoading(false);
      }
    };

    fetchVenueDetails();
  }, [id]);
  const [reviewRows, setReviewRows] = useState([]);
  const [reviewVersion, setReviewVersion] = useState(0);

useEffect(() => {
  fetch(`http://localhost:5000/api/reviews/${id}`)
    .then((res) => (res.ok ? res.json() : []))
    .then(setReviewRows)
    .catch(console.error);
}, [id, reviewVersion]);
  if (loading) return <div className="vp-loading">Loading...</div>;
  if (error || !vendor) return <Navigate to="/" replace />;

  const details = vendor.categoryDetails || {};

  const infoCards = [
    { label: "Venue Type", value: details.venue_type || "N/A", icon: "building" },
    {
      label: "Capacity",
      value: details.capacity_min ? `${details.capacity_min} - ${details.capacity_max} Guests` : "N/A",
      icon: "users",
    },
    {
      label: "Parking Slots",
      value: details.parking_slots ? `${details.parking_slots} Vehicles` : "N/A",
      icon: "parking",
    },
    { label: "Catering", value: details.catering_policy || "N/A", icon: "utensils" },
  ];

  const booking = {
    priceLabel: "Price starts from",
    priceValue: vendor.price_label,
  };

  // both shapes are included, because the PricingSection component may use either
  const pricing = {
    rangeLabel: "PRICE PER HEAD RANGE",
    range: `PKR ${fmt(vendor.price_min)} - ${fmt(vendor.price_max)}`,
    note: "*Prices vary based on menu selection and guest count",
    price_min: vendor.price_min,
    price_max: vendor.price_max,
    sampleMenu: [],
  };

  const reviews = (vendor.reviews || []).map((r) => ({
    name: r.reviewer_name,
    eventType: r.event_type,
    rating: r.rating,
    comment: r.comment,
  }));
 
  return (
    <div className="vp-page">
      <Navbar breadcrumbLabel="Wedding Venues" breadcrumbHref="/venue" />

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
              
              <BookingSidebar booking={booking} onBookNow={handleBookNow}  vendorId={vendor.id} />
            </div>
          </div>
        </div>

        <div className="vp-page__full-width">
          <PricingSection pricing={pricing} />
         <ReviewsSection reviews={reviewRows}>
        <ReviewForm vendorId={id} onAdded={() => setReviewVersion((v) => v + 1)} />
        </ReviewsSection>
          <FAQSection faqs={vendor.faqs} />
        </div>
      </main>

      <Footer />
    </div>
  );
}