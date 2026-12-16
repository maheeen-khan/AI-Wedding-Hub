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
import EnhancementsList from "../../components/Vendors_Component/EnhancementsList/EnhancementsList";
import ImportantNotice from "../../components/Vendors_Component/ImportantNotice/ImportantNotice";
import ReviewsSection from "../../components/Vendors_Component/ReviewsSection/ReviewsSection";
import FAQSection from "../../components/Vendors_Component/FAQSection/FAQSection";
import FleetListing from "../../components/Vendors_Component/FleetListing/FleetListing";
import AddonsTable from "../../components/Vendors_Component/AddonsTable/AddonsTable";
import AmenitiesSection from "../../components/Vendors_Component/AmenitiesSection/AmenitiesSection"
import {carRentalData} from "./data/carRentalData"
import "./tokens.css";
import "./PageLayout.css";
import { CarRentalDetailPage } from '../../api/VendorDetailPages/VendorDetailPage.jsx';


/** Route: /vendor/car-rental/:id */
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

  const handleBookNow = (formData) => {
    console.log("Car rental booking submitted:", { vendorId: vendor.id, ...formData });
  };

  return (
    <div className="vp-page">
      <Navbar breadcrumbLabel={vendor.breadcrumbLabel} breadcrumbHref="/vendors/car-rental" />

      <main className="vp-page__main">
        <ImageGallery images={vendor.images?.map(img => img.image_url) || []} vendorName={vendor.name} />

        <div className="vp-page__columns">
          <div className="vp-page__main-col">
            <VendorInfoHeader
              tags={vendor.tags}
              name={vendor.name}
              location={vendor.location}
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
                booking={vendor.booking}
                config={vendor.bookingConfig}
                onBookNow={handleBookNow}
              />
            </div>
          </div>
        </div>

        <div className="vp-page__full-width">
          <AddonsTable
            title="Event Packages"
            columns={vendor.eventPackagesColumns}
            rows={vendor.eventPackages}
          />
          <AmenitiesSection title="Service Coverage" amenities={vendor.serviceAreas} />
          <ReviewsSection title="What Couples Say" reviews={vendor.reviews} />
          <FAQSection faqs={vendor.faqs} />
        </div>
      </main>

      <Footer />
    </div>
  );
}
