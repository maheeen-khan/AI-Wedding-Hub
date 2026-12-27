import { useNavigate } from "react-router-dom";
import "./Unauthorized.css";

const Unauthorized = () => {
  const navigate = useNavigate();

  return (
    <div className="unauthorized-container">
      <div className="unauthorized-card">

        <div className="unauthorized-icon">
          <span>403</span>
        </div>

        <p className="unauthorized-label">ACCESS RESTRICTED</p>

        <h1>Access Denied</h1>

        <p className="unauthorized-description">
          Sorry, you don't have permission to access this page.
          Please return to your dashboard or go back to the homepage.
        </p>

        <div className="unauthorized-actions">
          <button
            className="unauthorized-primary"
            onClick={() => navigate("/")}
          >
            Go to Homepage
          </button>

          <button
            className="unauthorized-secondary"
            onClick={() => navigate(-1)}
          >
            Go Back
          </button>
        </div>

        <p className="unauthorized-footer">
          WeddingWala · Making Your Dream Wedding Special
        </p>

      </div>
    </div>
  );
};

export default Unauthorized;