export const baseUrl = "http://localhost:8000/api/"

import axios from 'axios';

export const apiClient = axios.create({
  baseURL: 'http://localhost:8000/api/',
  headers: {
    'Content-Type': 'application/json',
    'Authorization': `Bearer ${localStorage.getItem('auth_token')}`
  }
});


export const apiLogin = axios.create({
  baseURL: 'http://localhost:8000/api/',
});
