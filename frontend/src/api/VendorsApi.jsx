import axios from "axios";

const API_URL = "http://localhost:5000/api/vendors";

const fetchVendors = async (category) => {
  const token = localStorage.getItem("token");
  const response = await axios.get(`${API_URL}/${category}`, {
    headers: token ? { Authorization: `Bearer ${token}` } : {},
    withCredentials: true,
  });
  return response.data;
};

export const getVenues = () => fetchVendors("venue");
export const getCatering = () => fetchVendors("catering");
export const getPhotography = () => fetchVendors("photography");
export const getDecor = () => fetchVendors("decor");
export const getMakeup = () => fetchVendors("makeup");
export const getCarRental = () => fetchVendors("car-rental");