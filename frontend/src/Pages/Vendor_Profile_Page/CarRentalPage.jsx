import { useParams, Navigate, useNavigate } from "react-router-dom";
import { useState, useEffect } from "react";
import Navbar from "../../components/Vendors_Component/Navbar/Navbar";
import Footer from "../../components/Vendors_Component/footer/Footer";
import ImageGallery from "../../components/Vendors_Component/ImageGallery/ImageGallery";
import VendorInfoHeader from "../../components/Vendors_Component/VendorInfoHeader/VendorInfoHeader";
import InfoCardsGrid from "../../components/Vendors_Component/InfoCardsGrid/InfoCardsGrid";
import AboutSection from "../../components/Vendors_Component/AboutSection/AboutSection";
import BookingSidebar from "../../components/Vendors_Component/BookingSidebar/BookingSidebar";
import AmenitiesSection from "../../components/Vendors_Component/AmenitiesSection/AmenitiesSection";
import ReviewsSection from "../../components/Vendors_Component/ReviewsSection/ReviewsSection";
import FAQSection from "../../components/Vendors_Component/FAQSection/FAQSection";
import "./tokens.css";
import "./PageLayout.css";
import { CarRentalDetailPage } from '../../api/VendorDetailPages/VendorDetailPage.jsx';

const API = "http://localhost:5000/api";

/** Route: /Vendor_Profile_Page/car-rental/:id */
export default function CarRentalPage() {
  const { id } = useParams();
  const [carRentalDetails, setCarRentalDetails] = useState(null);

  useEffect(() => {
    const fetchCarRentalDetails = async () => {
      try {
        const details = await CarRentalDetailPage(id);
        console.log("API response:", details);
        console.log("API data:", details.data);
        console.log("API images:", details.data?.images);
        setCarRentalDetails(details.data);
      } catch (error) {
        console.error("Error fetching car rental details:", error);
      }
    };

    fetchCarRentalDetails();
  }, [id]);

  if (!carRentalDetails) {
    return <p>Loading...</p>;
  }
  const vendor = carRentalDetails;

  const infoCards =  [
    { label: "Car Model", value: `${vendor.categoryDetails.car_model}`, icon: "car" },
    { label: "Car Type", value: `${vendor.categoryDetails.car_type}`, icon: "sparkles" },
    { label: "Driver", value: `${vendor.categoryDetails.with_driver == 1 ? 'Included' : 'Not Included'}`, icon: "driver" },
    { label: "Decoration", value: "Bridal Style Available", icon: "palette" },
  ]

  if (loading) return <div className="vp-loading">Loading...</div>;
  if (error || !vendor) return <Navigate to="/" replace />;

  const details = vendor.categoryDetails || {};
  const images = (vendor.images || []).map((img) => img.image_url);

  const infoCards = [
    { label: "Car Model", value: details.car_model || "N/A", icon: "car" },
    { label: "Car Type", value: details.car_type || "N/A", icon: "car" },
    { label: "Fuel Type", value: details.fuel_type || "N/A", icon: "fuel" },
    { label: "Chauffeur", value: details.with_driver ? "Included" : "Self Drive", icon: "driver" },
  ];

  const booking = {
    priceLabel: "Starting from",
    priceValue: vendor.price_label,
  };

  const bookingConfig = {
    primaryLabel: "Book Now",
    secondaryLabel: "Check Availability",
    fields: [
      { name: "eventDate", type: "date", label: "Event Date" },
      { name: "pickupLocation", type: "text", label: "Pickup Location", placeholder: "e.g. DHA Phase 5, Karachi" },
    ],
  };

  const reviews = (vendor.reviews || []).map((r) => ({
    name: r.reviewer_name,
    eventType: r.event_type,
    rating: r.rating,
    comment: r.comment,
  }));

  const handleBookNow = async (form) => {
    const token = localStorage.getItem("token");

    if (!token) {
      alert("Please log in to book.");
      navigate("/login");
      return;
    }

    if (!form.eventDate) {
      alert("Please select an event date.");
      return;
    }

    // couple_name is NOT sent from here by default.
    // The backend looks up the logged-in user's name in MySQL using the token.
    // If your form has a "coupleName" input, it is sent as an optional override.
    const bookingData = {
      vendor_id: vendor.id,
      couple_name: form.coupleName || undefined,
      event_type: form.eventType || "",
      event_date: form.eventDate,
      guests: form.guestCount ? Number(form.guestCount) : null,
      note: form.notes || "",
    };
    console.log("bookingData:", bookingData);

    try {
      const res = await fetch(`${API}/bookings`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Authorization: `Bearer ${token}`,
        },
        body: JSON.stringify(bookingData),
      });
      const data = await res.json();
      console.log("booking response:", data);

      if (res.status === 401 || res.status === 403) {
        localStorage.removeItem("token");
        alert("Your session expired. Please log in again.");
        navigate("/login");
        return;
      }

      if (res.ok) navigate(`/booking-confirmation/${data.bookingId}`);
      else alert(data.message || "Booking failed");
    } catch (err) {
      console.error(err);
      alert("Something went wrong. Please try again.");
    }
  };

  return (
    <div className="vp-page">
      <Navbar breadcrumbLabel="Car Rental" breadcrumbHref="/car-rental" />

      <main className="vp-page__main">
        <ImageGallery images={vendor.images?.map(img => img.image_url) || []} vendorName={vendor.name} />

        <div className="vp-page__columns">
          <div className="vp-page__main-col">
            <VendorInfoHeader
              tags={vendor.tags}
              name={vendor.name}
              location={`${vendor.location}, ${vendor.city}`}
              rating={vendor.rating}
              reviewCount={vendor.review_count}
            />
            {infoCards.length > 0 && <InfoCardsGrid cards={infoCards} />}
            
            <AboutSection vendorName={vendor.name} about={vendor.about} />

            <AmenitiesSection amenities={vendor.amenities} />
            
            <FleetListing cars={vendor.fleet} />
          </div>

          <div className="vp-page__side-col">
            <div className="vp-page__side-col-sticky">
              <BookingSidebar
                booking={booking}
                config={bookingConfig}
                onBookNow={handleBookNow}
              />
            </div>
          </div>
        </div>

        <div className="vp-page__full-width">
          {(vendor.amenities || []).length > 0 && (
            <AmenitiesSection title="What's Included" amenities={vendor.amenities} />
          )}
          <ReviewsSection title="What Couples Say" reviews={reviews} />
          <FAQSection faqs={vendor.faqs} />
        </div>
      </main>

      <Footer />
    </div>
  );
}