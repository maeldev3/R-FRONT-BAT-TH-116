import axios from "axios";
import { api } from "../config/route.config";

let token = localStorage.getItem("token");
const headers = {
  "Content-Type": "application/json",
  "Authorization": "Bearer " + token,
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