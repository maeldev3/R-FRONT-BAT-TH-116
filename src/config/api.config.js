import { useRouter } from 'vue-router';
import axios from 'axios';
const router = useRouter();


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




// export const apiLogin = axios.create({
//   baseURL: 'http://localhost:8000/api/',
// });











// export const apiClient = axios.create({
//   baseURL: 'http://localhost:8000/api/',
//   headers: {
//     'Content-Type': 'application/json',
//   },
// });

// Improved interceptor for authorization and error handling
// apiClient.interceptors.request.use(config => {
//   const token = localStorage.getItem('auth_token');
//   if (token) {
//     config.headers['Authorization'] = `Bearer ${token}`;
//   }
//   return config;
// }, error => {
//   return Promise.reject(error);
// });

// apiClient.interceptors.response.use(response => {
//   // Handle successful responses (optional)
//   return response;
// }, error => {
//   console.log('error global',error);
  
//   if (error.response && error.response.status === 401) {
//     router.push('/login'); 
//     console.error('Unauthorized access!'); // Log the error for debugging
//     // (Example using Vuetify's v-snackbar component)
//     // this.$snackbar.open({
//     //   text: 'You are not authorized to perform this action.',
//     //   color: 'error',
//     // });
//   }
//   return Promise.reject(error);
// });









// export const apiLogin = axios.create({
//   baseURL: 'https://bakendbibliotheque.vercel.app/api/api/', // Assuming login endpoint
// });

// export const apiClient = axios.create({
//   baseURL: 'https://bakendbibliotheque.vercel.app/api/api/',
//   headers: {
//     'Content-Type': 'application/json',
//   },
// });

// // Improved interceptor for authorization and error handling
// apiClient.interceptors.response.use(response => {
//   // Handle successful responses (optional)
//   return response;
// }, error => {
//   if (!error.response) {
//     // Gérer les erreurs de réseau
//     console.error('Network Error:', error);
//     // Afficher une alerte ou rediriger vers une page d'erreur spécifique
//     alert('Network error, please try again later.');
//   } else if (error.response.status === 401) {
//     // Rediriger vers la page de login pour les erreurs 401
//     router.push('/login'); // Assurez-vous que la route '/login' existe dans votre routeur
//   }
  
//   return Promise.reject(error);
// });
