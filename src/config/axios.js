// // resources/js/axios.js
// import axios from 'axios';

// axios.defaults.baseURL = process.env.MIX_APP_URL || 'http://localhost:8000/api/';
// axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest';
// axios.defaults.withCredentials = true;

// // Intercept requests to add the Authorization header
// axios.interceptors.request.use(config => {
//     const token = localStorage.getItem('auth_token');
//     if (token) {
//         config.headers['Authorization'] = `Bearer ${token}`;
//     }
//     return config;
// });

// export default axios;


// resources/js/config/api.config.js
import axios from 'axios';

const apiClient = axios.create({
  baseURL: process.env.MIX_APP_URL || 'http://localhost:8000/api/',
  headers: {
    'Content-Type': 'application/json',
  },
  withCredentials: true,
});

apiClient.interceptors.request.use(config => {
  const token = localStorage.getItem('auth_token');
  if (token) {
    config.headers['Authorization'] = `Bearer ${token}`;
  }
  return config;
});

export { apiClient };
