import { useNavigate } from 'react-router-dom';

export default function NoRecommendation({ reason, area }) {
  const navigate = useNavigate();

  const messages = {
    'no-profile': 'Fill in your wedding profile to get recommendations.',
    'no-area': `No recommendations available in ${area} yet.`,
    'no-match': 'No options match your budget or guest count.',
    'not-selected': "You haven't selected this service in your wedding profile.",
  };

  return (
    <p className="text-center">
      {messages[reason] || 'No recommendations yet.'}{' '}
      <button
        className="btn btn-link p-0 text-dark align-baseline"
        onClick={() => navigate('/setup-profile')}
      >
        {reason === 'no-profile' ? 'Set up profile' : 'Edit profile'}
      </button>
    </p>
  );
}