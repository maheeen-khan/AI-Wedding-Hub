import { useState } from 'react'
import { BrowserRouter, Routes, Route, Navigate } from "react-router-dom";
import './App.css'
import LandingPage from './Pages/clientPages/LandingPage/LandingPage'
import Login_Page from './Pages/Login_SignUp/Login_Page/Login_Page'
import SignUp_Page from './Pages/Login_SignUp/SignUp_Page/Signup_Page'
import VenuePage from './Pages/clientPages/VenuePage/VenuePage.jsx';
import Admin_Layout from './Pages/Admin/Admin_Layout/Admin_Layout.jsx'
import Admin_Dashboard from './Pages/Admin/Admin_Dashboard/Admin_Dashboard.jsx'
import Manage_Vendors from './Pages/Admin/Manage_Vendors/Manage_Vendors.jsx'
import Manage_Users from './Pages/Admin/Manage_Users/Manage_Users.jsx'
import CateringPage from './Pages/clientPages/CateringPage/CateringPage.jsx';
import PhotographyPage from './Pages/clientPages/PhotographyPage/PhotographyPage.jsx';
import BasePage from './Pages/clientPages/BasePage/BasePage.jsx';
import PhotographChild from './Pages/clientPages/PhotographyPage/PhotographyPage.jsx';
import DecorPage from './Pages/clientPages/DecorPage/DecorPage.jsx';
import MakeupPage from './Pages/clientPages/MakeupPage/MakeupPage.jsx';
import CarRentalPage from './Pages/clientPages/CarRentalPage/CarRentalPage.jsx';
import SetupProfilePage from './Pages/clientPages/SetupProfilePage/SetupProfilePage.jsx';
import AIChatbot from './Pages/AIChatbot/chatbot.jsx';
import BookingConfirmation from './Pages/SubPages/BookingConfirmationPage/BookingConfirmation.jsx';

import VendorProfileRouter from './Pages/Vendor_Profile_Page/VendorProfileRouter.jsx';
import Services1 from './Pages/clientPages/clientComponents/Services1.jsx';
import Invitation from './Pages/Invitation/Invitation.jsx';
import ContactUs from './Pages/clientPages/ContactUsPage/ContactUs.jsx';
import VendorDashboard from './Pages/Vendor_Dashboard/VendorDashboard/VendorDashboard.jsx';
import RegisterBusiness from './Pages/Vendor_Dashboard/Register_Business/Register_Business.jsx';
import My_Bookings from "./Pages/Vendor_Dashboard/My_Bookings/AllRequest.jsx";
import Messages from './Pages/Vendor_Dashboard/Messages/Messages.jsx';
import Reviews from './Pages/Vendor_Dashboard/Reviews/Reviews.jsx';
import Payments from './Pages/Vendor_Dashboard/Payments/Payments.jsx';
import ClientMessages from './Pages/Client_Side_Chatbox_Page/Client_Side_Chatbox_Page.jsx';
function App() {
  const [count, setCount] = useState(0)

  return (
    <>
      <BrowserRouter>
        <Routes>
          
          <Route path="/login" element={<Login_Page />} />
          <Route path="/sign-up" element={<SignUp_Page />} />
          <Route path='/setup-profile' element={<SetupProfilePage />} />
          <Route path='/' element={<LandingPage />} />
          
          <Route path='/Vendor_Profile_Page/:type/:id' element={<VendorProfileRouter />} />
          <Route path="/client/messages" element={<ClientMessages />} />
          <Route path='/vendors' element={<Services1 />} />
          <Route path="/Chatbot" element={<AIChatbot />} />
          <Route path="/Invitation" element={<Invitation />} />


          <Route path='/contact-us' element={<BasePage mainheading={'Contact Us'} subhead={'We would love to hear from you! Please fill out the form below and we will get back to you as soon as possible.'}  recommendation='False'><ContactUs/></BasePage>} />


          <Route path='/venue' element={<BasePage mainheading={'Wedding Venues in Karachi'} subhead={'Showing venues matching your budget and guest count.'}><VenuePage /></BasePage>} />

          <Route path='/catering' element={<BasePage mainheading={'Catering Services in Karachi'} subhead={'Showing caterers matching your budget and guest count. From traditional Biryanis to gourmet fusion cuisines.'}><CateringPage /></BasePage>} />

          <Route path='/photography' element={<BasePage mainheading={'Wedding Photographers in Karachi'} subhead={'Capturing heritage, joy, and the timeless elegance of your celebrations with the finest photography talent in the city.'}><PhotographyPage /></BasePage>} />

          <Route path='/decor' element={<BasePage mainheading={'Wedding Decor in Karachi'} subhead={"Discover the most exquisite stage setups, floral arrangements, and thematic designs from Karachi's top-tier wedding decorators, tailored to your unique cultural heritage."}><DecorPage /></BasePage>} />

          <Route path='/makeup' element={<BasePage mainheading={'Bridal Makeup Artists in Karachi'} subhead={"Discover elite beauty specialists curated to match your heritage style, budget, and specific wedding festivities."}><MakeupPage /></BasePage>} />

          <Route path='/car-rental' element={<BasePage mainheading={'Wedding Car Rental in Karachi'} subhead={"Showing car services matching your budget and events. From vintage classics to modern luxury, arrive in style."}><CarRentalPage /></BasePage>} />

        <Route path='/base' element={<BasePage/>}/>

        <Route path='/booking-confirmation/:id' element={<BookingConfirmation/>}/>
        <Route path='/vendor_dashboard' element={<VendorDashboard/>}/>
        <Route path="/vendor_requests" element={<My_Bookings/>} />
        <Route path='/register-business' element={<RegisterBusiness />} />
        <Route path="/vendor_messages" element={<Messages />} />
        <Route path="/vendor_payments" element={<Payments />} />
        <Route path="/vendor_reviews" element={<Reviews />} />
          <Route path='/admin' element={<Admin_Layout />}>
          <Route index element={<Navigate to="dashboard" replace />} />
          <Route path='dashboard' element={<Admin_Dashboard />} />
          <Route path='vendors' element={<Manage_Vendors />} />
          <Route path='users' element={<Manage_Users />} />
        </Route>

      </Routes>
    </BrowserRouter>

    </>
  )
}

export default App;




