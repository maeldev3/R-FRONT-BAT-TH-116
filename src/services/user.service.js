import axios from "axios";
import { api } from "../config/route.config";

let token = localStorage.getItem("token");
const headers = {
  "Content-Type": "application/json",
  "Authorization": "Bearer " + token,
};

export  const sbstrname = (user) => {
  let initials = '';

  // Check for name and extract first letter (if it exists)
  if (user.name) {
    initials += user.name[0].toUpperCase();
  }

  // Check for firstname and extract first letter (if it exists)
  if (user.firstname) {
    initials += user.firstname[0].toUpperCase();
  }

  return initials || ''; // Return empty string if initials is still empty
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