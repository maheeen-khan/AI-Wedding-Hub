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
import { makeupData } from "./data/makeupData";
import "./tokens.css";
import "./PageLayout.css";
import { MakeupDetailPage } from '../../api/VendorDetailPages/VendorDetailPage.jsx';
import AmenitiesSection from "../../components/Vendors_Component/AmenitiesSection/AmenitiesSection"; 


/** Route: /vendor/makeup/:id */
export default function MakeupPage() {
  const { id } = useParams();

   const [makeupDetails, setMakeupDetails] = useState(null);
  
    useEffect(() => {
      const fetchMakeupDetails = async () => {
        try {
          const details = await MakeupDetailPage(id);
          console.log("API response:", details);
          console.log("API data:", details.data);
          console.log("API images:", details.data?.images);
          setMakeupDetails(details.data);
        } catch (error) {
          console.error("Error fetching makeup details:", error);
        }
      };
  
      fetchMakeupDetails();
    }, [id]);
  
    if (!makeupDetails) {
      return <p>Loading...</p>;
    }
  
     const vendor = makeupDetails;

     const infoCards = [
    { label: "Style Specialist", value: "Non-Clumpy Application", icon: "sparkles" },
    { label: "Trial Session", value: "Available", icon: "clock" },
    { label: "Brands Used", value: "MAC, Huda Beauty", icon: "palette" },
    { label: "Travel", value: "On-site Available", icon: "car" },
  ]

  const handleBookNow = (formData) => {
    console.log("Makeup booking submitted:", { vendorId: vendor.id, ...formData });
  };

  return (
    <div className="vp-page">
      <Navbar breadcrumbLabel={vendor.breadcrumbLabel} breadcrumbHref="/makeup" />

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
            <InfoCardsGrid cards={infoCards} />
            <AboutSection vendorName={vendor.name} about={vendor.about} />

            <AmenitiesSection amenities={vendor.amenities} />
            
          </div>

          <div className="vp-page__side-col">
            <div className="vp-page__side-col-sticky">
              <BookingSidebar
              />
            </div>
          </div>
        </div>

        <div className="vp-page__full-width">
          <MenuPackagesTable title="Signature Packages" packages={vendor.signaturePackages} />
          <EnhancementsList items={vendor.enhancements} />
          <ImportantNotice text={vendor.importantNotice} />
          <ReviewsSection title="What Brides Say" reviews={vendor.reviews} />
          <FAQSection faqs={vendor.faqs} />
        </div>
      </main>

      <Footer />
    </div>
  );
}
