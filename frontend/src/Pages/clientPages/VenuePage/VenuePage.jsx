import React, { useState, useEffect } from 'react'
import VenueCard from '../clientComponents/VenueCard.jsx';
import banquet1 from '../../../assets/banquet1.png';
import banquet2 from '../../../assets/banquet2.png';
import banquet3 from '../../../assets/banquet3.png';
import venueDivider from '../../../assets/venue-divider.png';
import banquet4 from '../../../assets/banquet4.png';
import { useNavigate } from 'react-router-dom';
import { getVenues } from '../../../api/VendorsApi.jsx';
import './VenuePage.css';



const ITEMS_PER_PAGE = 25;


const VenuePage = () => {
  const navigate = useNavigate();


  const [venues, setVenues] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [currentPage, setCurrentPage] = useState(1);

  useEffect(() => {
    const fetchVenues = async () => {
      try {
        setLoading(true);
        const venuesData = await getVenues();


        console.log("Complete API response:", venuesData);
        console.log("Venue data:", venuesData.data);

        setVenues(venuesData.data);
      } catch (err) {
        setError("Failed to fetch venues.");
      } finally {
        setLoading(false);
      }
    };

    fetchVenues();
  }, []);

  if (loading) {
    return <h3>Loading venues...</h3>;
  }

  if (error) {
    return <h3>{error}</h3>;
  }


  const totalPages = Math.ceil(venues.all.length / ITEMS_PER_PAGE);
  const paginatedVenues = venues.all.slice(
    (currentPage - 1) * ITEMS_PER_PAGE,
    currentPage * ITEMS_PER_PAGE
  );

  return (
    <>

      <div className="venues-page">


        <div className="container-xl pt-0 pb-3">
          {venues.recommended.length === 0 && (
             <p className="text-center">No recommendations yet. Fill in or adjust your{" "}
    <button className="btn btn-link p-0" onClick={() => navigate('/setup-profile')}>
      wedding profile
    </button>.
  </p>
)}

          {/* ── Recommended Section ── */}
          <div className="my-5">

            <div className="row g-3">
              {venues.recommended.slice(0, 3).map((venue) => (
                <div className="col-12 col-md-6 col-lg-4" key={venue.id}>
                  <VenueCard venue={venue} recommended={true} />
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
            <h5 className="section-heading mb-4">All Venues in Karachi</h5>
            <div className="row g-3">
              {paginatedVenues.map((venue) => (
                <div className="col-12 col-sm-6 col-lg-4" key={venue.id}>
                  <VenueCard venue={venue} recommended={false} />
                </div>
              ))}
            </div>

            {/* ── Pagination ── */}
            <div className="d-flex justify-content-center align-items-center gap-2 mt-5 pt-5">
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

        </div>

        {/* Floating action button */}
        <button type="button" className="ww-fab" aria-label="AI Assistant" title='Need Wedding Ideas? Ask AI' onClick={() => navigate('/Chatbot')}>
          <i className="bi bi-stars"></i>
        </button>
      </div>



    </>
  )
}

export default VenuePage