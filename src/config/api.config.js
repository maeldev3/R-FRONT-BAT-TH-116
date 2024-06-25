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

//<img src="@/assets/dist/img/logo-electro.png" class="img-circle elevation-2" alt="User Image">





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

// import axios from 'axios';

// export const apiClient = axios.create({
//   baseURL: 'http://localhost:8000/api/',
//   headers: {
//     'Content-Type': 'application/json',
//   },
// });

// // Improved interceptor for authorization and error handling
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
//   // Handle errors, including unauthorized access
//   if (error.response && error.response.status === 401) {
//     // Show a Vue.js 3 pop-up notification (using a library like Vuetify or custom implementation)
//     console.error('Unauthorized access!'); // Log the error for debugging
//     // Display a pop-up notification using your preferred library or method
//     // (Example using Vuetify's v-snackbar component)
//     // this.$snackbar.open({
//     //   text: 'You are not authorized to perform this action.',
//     //   color: 'error',
//     // });
//   }
//   return Promise.reject(error);
// });







// import axios from 'axios';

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
//   console.log('error global',error);  
//   // Handle errors, including unauthorized access
//   if (error.response && error.response.status === 401) {
//     // Show a Vue.js 3 pop-up notification (using a library or custom implementation)
//     console.error('Unauthorized access!'); // Log the error for debugging
//     // Display a pop-up notification using your preferred library or method
//     // (Example using Vuetify's v-snackbar component)
   
//   }
//   return Promise.reject(error);
// });
