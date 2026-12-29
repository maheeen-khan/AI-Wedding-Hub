import axios from "axios";

const API_URL = "http://localhost:5000/api/events";

// Save selected events
export const createEvents = async (events, token) => {
  const response = await axios.post(
    API_URL,
    { events },
    {
      headers: {
        Authorization: `Bearer ${token}`,
      },
    }
  );

  return response.data;
};

// Fetch saved events
export const getEvents = async (token) => {
  const response = await axios.get(API_URL, {
    headers: {
      Authorization: `Bearer ${token}`,
    },
  });

  return response.data;
};