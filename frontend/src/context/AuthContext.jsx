
import { createContext, useContext, useEffect, useState } from "react";
import { loginUser, signupUser, getCurrentUser } from "../api/AuthApi";

const AuthContext = createContext(null);

export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);

  // Check existing login session when application loads
  useEffect(() => {
    const checkAuth = async () => {
      const token = localStorage.getItem("token");

      if (!token) {
        setUser(null);
        setLoading(false);
        return;
      }

      try {
        const response = await getCurrentUser();

        if (response.success) {
          setUser(response.data.user || response.data);
        } else {
          localStorage.removeItem("token");
          setUser(null);
        }
      } catch (error) {
        localStorage.removeItem("token");
        setUser(null);
      } finally {
        setLoading(false);
      }
    };

    checkAuth();
  }, []);

  // Login
  const login = async (credentials) => {
    const response = await loginUser(credentials);

    if (!response.success) {
      return response;
    }

    const token = response.data.token;

    if (!token) {
      return {
        success: false,
        message: "Authentication token was not received."
      };
    }

    localStorage.setItem("token", token);

    try {
      const userResponse = await getCurrentUser();

      if (!userResponse.success) {
        localStorage.removeItem("token");
        return userResponse;
      }

      const currentUser = userResponse.data.user || userResponse.data;

      setUser(currentUser);

      return {
        success: true,
        data: currentUser,
        message: response.message
      };
    } catch (error) {
      localStorage.removeItem("token");

      return {
        success: false,
        message: "Unable to retrieve user information."
      };
    }
  };

  // Signup
  const signup = async (userData) => {
    return await signupUser(userData);
  };

  // Logout
  const logout = () => {
    localStorage.removeItem("token");
    setUser(null);
  };

  const value = {
    user,
    loading,
    isAuthenticated: !!user,
    login,
    signup,
    logout
  };

  return (
    <AuthContext.Provider value={value}>
      {children}
    </AuthContext.Provider>
  );
};

// Custom hook
export const useAuth = () => {
  const context = useContext(AuthContext);

  if (!context) {
    throw new Error("useAuth must be used inside AuthProvider");
  }

  return context;
};
