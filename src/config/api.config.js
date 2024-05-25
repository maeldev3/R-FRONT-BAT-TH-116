import axios from 'axios';

export const apiLogin = axios.create({
  baseURL: 'https://bakendbibliotheque.vercel.app/api/api/',
});




export const apiClient = axios.create({
  baseURL: 'https://bakendbibliotheque.vercel.app/api/api/',
  headers: {
    'Content-Type': 'application/json',
  }
});

// Ajouter un intercepteur pour inclure le token dans chaque requête
apiClient.interceptors.request.use(config => {
  const token = localStorage.getItem('auth_token');
  if (token) {
    config.headers['Authorization'] = `Bearer ${token}`;
  }
  return config;
}, error => {
  return Promise.reject(error);
});





// export const apiLogin = axios.create({
//   baseURL: 'http://localhost:8000/api/',
// });


// import axios from 'axios';


// export const apiClient = axios.create({
//   baseURL: 'http://localhost:8000/api/',
//   headers: {
//     'Content-Type': 'application/json',
//   }
// });

// // Ajouter un intercepteur pour inclure le token dans chaque requête
// apiClient.interceptors.request.use(config => {
//   const token = localStorage.getItem('auth_token');
//   if (token) {
//     config.headers['Authorization'] = `Bearer ${token}`;
//   }
//   return config;
// }, error => {
//   return Promise.reject(error);
// });