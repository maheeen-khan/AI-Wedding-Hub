
import { useNavigate } from "react-router-dom";

export default function useBookNow(vendor) {
  const navigate = useNavigate();

  return async (form) => {
    const token = localStorage.getItem("token");

    if (!token) {
      alert("Please log in to book a vendor.");
      navigate("/login");
      return;
    }

    try {
      const bookingData = {
        vendor_id: vendor.id,
        event_type: form.eventType || "",
        event_date: form.eventDate,
        guests: form.guestCount ? Number(form.guestCount) : null,
        note: form.notes?.trim() || "",
      };

      console.log("Booking data being sent:", bookingData);

      const res = await fetch(
        "http://localhost:5000/api/bookings",
        {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            Authorization: `Bearer ${token}`,
          },
          body: JSON.stringify(bookingData),
        }
      );

      const data = await res.json();

      if (!res.ok) {
        throw new Error(data.message || "Booking failed.");
      }

      alert("Booking request submitted successfully!");

      navigate(`/booking-confirmation/${data.bookingId}`);

      return data;
    } catch (error) {
      console.error("Booking error:", error);
      alert(error.message || "Something went wrong.");
      throw error;
    }
  };
}
