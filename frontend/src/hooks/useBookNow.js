import { useNavigate } from "react-router-dom";

export default function useBookNow(vendor) {
  const navigate = useNavigate();

  return async (form) => {
    console.log("useBookNow called", vendor?.id, form);  
    const token = localStorage.getItem("token");
    if (!token) {
      alert("Please log in to book a vendor");
      navigate("/login");
      return;
    }

    const res = await fetch("http://localhost:5000/api/bookings", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify({
        vendor_id: vendor.id,
        event_type: form.eventType || "",
        event_date: form.eventDate,
        guests: form.guestCount || null,
        note: form.notes || "",
      }),
    });

    const data = await res.json();
    if (res.ok) navigate(`/booking-confirmation/${data.bookingId}`);
    else alert(data.message || "Booking failed");
  };
}