import { useCallback, useEffect, useState } from "react";
import { useParams } from "react-router-dom";
import { Star } from "lucide-react";
import ReviewForm from "./ReviewForm";
import "./ReviewsSection.css";

function StarRating({ rating }) {
  return (
    <div className="vp-reviews__stars">
      {Array.from({ length: 5 }).map((_, i) => (
        <Star
          key={i}
          size={14}
          className={
            i < rating ? "vp-reviews__star vp-reviews__star--filled" : "vp-reviews__star"
          }
        />
      ))}
    </div>
  );
}

export default function ReviewsSection({ title = "Couple Reviews" }) {
  const { id } = useParams(); // vendor id from the URL
  const [reviews, setReviews] = useState([]);
  const [showForm, setShowForm] = useState(false);

  const loadReviews = useCallback(() => {
    fetch(`http://localhost:5000/api/reviews/${id}`)
      .then((res) => (res.ok ? res.json() : []))
      .then(setReviews)
      .catch(console.error);
  }, [id]);

  useEffect(() => {
    loadReviews();
  }, [loadReviews]);

  return (
    <section className="vp-reviews mt-5">
      <div className="vp-reviews__header">
        <h2 className="vp-reviews__title">{title}</h2>
        <button
          type="button"
          className="vp-reviews__write-btn"
          onClick={() => setShowForm((open) => !open)}
        >
          {showForm ? "Close" : "Write a review"}
        </button>
      </div>

      {showForm && <ReviewForm vendorId={id} onAdded={loadReviews} />}

      <div className="vp-reviews__list">
        {reviews.length === 0 && <p>No reviews yet.</p>}
        {reviews.map((review) => (
          <div key={review.id} className="vp-reviews__card">
            <div className="vp-reviews__card-top">
              <div className="vp-reviews__author">
                <div className="vp-reviews__avatar">
                  {review.reviewer_name?.trim().charAt(0).toUpperCase()}
                </div>
                <div>
                  <p className="vp-reviews__name">{review.reviewer_name}</p>
                  <p className="vp-reviews__event-type">{review.event_type}</p>
                </div>
              </div>
              <StarRating rating={review.rating} />
            </div>
            <p className="vp-reviews__comment">{review.comment}</p>
          </div>
        ))}
      </div>
    </section>
  );
}