import axios from "axios";
import { api } from "../config/route.config";


export  const sbstrname = (user) => {
  let initials = '';
  if (user.name) {
    initials += user.name[0].toUpperCase();
  }
  if (user.firstname) {
    initials += user.firstname[0].toUpperCase();
  }

  return initials || ''; 
};

export const loginService = (data) => {
  return axios
    .post(api.login, data)
    .then((response) => {
      return response.data;
    })
    .catch((error) => {
      return error.response.data;
    });
};

export const registerService = (data) => {
  return axios
    .post(api.user, data)
    .then((response) => {
      return response.data;
    })
    .catch((error) => {
      return error.response.data;
    });
};

export const forgotPasswordService = (data) => {
  return axios
    .post(api.user, data, header)
    .then((response) => {
      return response.data;
    })
    .catch((error) => {
      return error.response.data;
    });
};

export const getUserPermissions = async () => {
  try {
      const response = await axios.get('/api/user-permissions');
      return response.data;
  } catch (error) {
      console.error('Error fetching user permissions:', error);
      throw error;
  }
};


