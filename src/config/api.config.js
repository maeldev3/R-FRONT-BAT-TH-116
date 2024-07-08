// import { useRouter } from 'vue-router';
import axios from 'axios';
// const router = useRouter();
import router from '@/router/index.js'; 
import Swal from 'sweetalert2';



export const apiLogin = axios.create({
  baseURL: 'https://bakendbibliotheque.vercel.app/api/api/',
});
export const apiClient = axios.create({
  baseURL: 'https://bakendbibliotheque.vercel.app/api/api/',
  headers: {
    'Content-Type': 'application/json',
  }
});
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
// export const apiClient = axios.create({
//   baseURL: 'http://localhost:8000/api/',
//   headers: {
//     'Content-Type': 'application/json',
//   }
// });
// apiClient.interceptors.request.use(config => {
//   const token = localStorage.getItem('auth_token');
//   if (token) {
//     config.headers['Authorization'] = `Bearer ${token}`;
//   }
//   return config;
// }, error => {
//   console.log('error global',error)
  // if (!error.response) {
  //   console.error('Network Error:', error);
  //   Swal.fire({
  //     icon: 'error',
  //     title: 'Erreur Réseau',
  //     text: 'Erreur de réseau, veuillez réessayer plus tard.'
  //   });
  // } else if (error.response.status === 401) {
  //   router.push('/login'); 
  // }
//   return Promise.reject(error);
// });


apiClient.interceptors.response.use(response => {
  return response;
}, error => {
  if (!error.response) {
    console.error('Network Error:', error);
    Swal.fire({
      icon: 'error',
      title: 'Erreur Réseau',
      text: 'Erreur de réseau, veuillez réessayer plus tard.'
    });
  } else if (error.response.status === 401) {
    Swal.fire({
      icon: 'error',
      title: 'Non Autorisé',
      text: 'Votre session a expiré. Veuillez vous reconnecter.'
    }).then(() => {
      router.push('/login');
    });
  } else if (error.response.status === 403) {
    Swal.fire({
      icon: 'error',
      title: 'Accès Refusé',
      text: 'Vous n\'avez pas les permissions nécessaires pour accéder à cette ressource.'
    });
  } else {
    Swal.fire({
      icon: 'error',
      title: 'Erreur',
      text: error.response.data.message || 'Une erreur est survenue. Veuillez réessayer plus tard.'
    });
  }
  return Promise.reject(error);
});















// export const apiLogin = axios.create({
//   baseURL: 'http://localhost:8000/api/',
// });
// export const apiClient = axios.create({
//   baseURL: 'http://localhost:8000/api/',
//   headers: {
//     'Content-Type': 'application/json',
//   },
// });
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
//   return response;
// }, error => {
  // if (!error.response) {
  //   console.error('Network Error:', error);
  //   Swal.fire({
  //     icon: 'error',
  //     title: 'Erreur Réseau',
  //     text: 'Erreur de réseau, veuillez réessayer plus tard.'
  //   });
    
    
  // } else if (error.response.status === 401) {
  //   router.push('/login'); 
  // }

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


// apiClient.interceptors.response.use(response => {
//   return response;
// }, error => {
//   if (!error.response) {
//     console.error('Network Error:', error);
//     Swal.fire({
//       icon: 'error',
//       title: 'Erreur Réseau',
//       text: 'Erreur de réseau, veuillez réessayer plus tard.'
//     });
    
//   } else if (error.response.status === 401) {
//     router.push('/login'); 
//   }
//   return Promise.reject(error);
// });
