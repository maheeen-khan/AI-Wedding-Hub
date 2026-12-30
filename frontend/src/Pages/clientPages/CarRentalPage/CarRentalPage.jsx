import React, { useState, useEffect } from 'react'
import CateringCard from '../clientComponents/CateringCard.jsx';
import car1 from '../../../assets/car1.png';
import { useNavigate } from 'react-router-dom';
import venueDivider from '../../../assets/venue-divider.png'
import { getCarRental } from '../../../api/VendorsApi.jsx';


const ITEMS_PER_PAGE = 25;


const CarRentalPage = () => {
  const navigate = useNavigate();

  const [carRental, setCarRental] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  const [currentPage, setCurrentPage] = useState(1);

  useEffect(() => {
    const fetchCarRental = async () => {
      setLoading(true);
      try {
        const carRentalData = await getCarRental();
        console.log("Complete API response:", carRentalData);
        console.log("Car rental data:", carRentalData.data);

        setCarRental(carRentalData.data);
      } catch (err) {
        setError("Failed to fetch car rental data");
      } finally {
        setLoading(false);
      }
    };

    fetchCarRental();
  }, []);

  if (loading) {
    return <h3>Loading venues...</h3>;
  }

  if (error) {
    return <h3>{error}</h3>;
  }

  
  const totalPages = Math.ceil(carRental.all.length / ITEMS_PER_PAGE);
  const paginatedCar = carRental.all.slice(
    (currentPage - 1) * ITEMS_PER_PAGE,
    currentPage * ITEMS_PER_PAGE
  );

  return (
    <>
      <div className="container-xl py-4">
{/* ── Recommended Section ── */}
<div className="my-4">
  {carRental.recommended.length === 0 && (
    <p className="text-center">
      No recommendations yet. Fill in or adjust your{" "}
      <button
        className="btn btn-link p-0 text-dark align-baseline"
        onClick={() => navigate('/setup-profile')}
      >
        wedding profile
      </button>.
    </p>
  )}

  <div className="row g-3">
    {carRental.recommended.map((car) => (
      <div className="col-12 col-md-6 col-lg-4" key={car.id}>
        <CateringCard caterer={car} recommended={true} eventlabel={true} type="car-rental" />
      </div>
    ))}
  </div>
</div>

        {/* ── Divider ── */}
        <div className="d-flex align-items-center justify-content-center my-5">
          <img src={venueDivider} alt="Divider" className='img-fluid venue-divider' width={300} />
        </div>

        {/* ── All Venues Section ── */}
        <div>
          <h5 className="section-heading mb-4">All Car Rentals in Karachi</h5>
          <div className="row g-3">
            {paginatedCar.map((car) => (
              <div className="col-12 col-sm-6 col-lg-4" key={car.id}>
                <CateringCard caterer={car} recommended={false} events={true} type='car-rental' />
              </div>
            ))}
          </div>

          {/* ── Pagination ── */}
          <div className="d-flex justify-content-center align-items-center gap-2 mt-5 py-5">
            <button
              className="page-btn"
              onClick={() => setCurrentPage((p) => Math.max(p - 1, 1))}
              disabled={currentPage === 1}
            >
              Previous
            </button>
            {Array.from({ length: totalPages }, (_, i) => i + 1).map((p) => (
              <button
                key={p}
                className={`page-num ${currentPage === p ? "page-active" : ""}`}
                onClick={() => setCurrentPage(p)}
              >
                {p}
              </button>
            ))}
            <button
              className="page-btn"
              onClick={() => setCurrentPage((p) => Math.min(p + 1, totalPages))}
              disabled={currentPage === totalPages}
            >
              Next
            </button>
          </div>
        </div>
        {/* Floating action button */}
        <button type="button" className="ww-fab" aria-label="AI Assistant" title='Need Wedding Ideas? Ask AI' onClick={() => navigate('/Chatbot')}>
          <i className="bi bi-stars"></i>
        </button>
      </div>
    </>
  )
}

export default CarRentalPage