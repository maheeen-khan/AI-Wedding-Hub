const API_URL = "http://localhost:5000/api";

export const createWeddingProfile = async (data, token) => {
    console.log("API sending data:", data);
  const response = await fetch(`${API_URL}/profile`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${token}`,
    },
    body: JSON.stringify(data),
  });

  const result = await response.json();

  if (!response.ok) {
    throw new Error(result.message || "Failed to save wedding profile.");
  }

  return result;
};

