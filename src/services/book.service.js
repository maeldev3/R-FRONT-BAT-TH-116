import axios from "axios";
import { api } from "../config/route.config";

let token = localStorage.getItem("token");
const headers = {
  "Content-Type": "application/json",
  "Authorization": "Bearer " + token,
};

export const getbook = (data) => {
    return axios
    .get(api.book,{headers})
    .then((response) => {
      return response.data;
    })
    .catch((error) => {
      return error.response.data;
    });
};