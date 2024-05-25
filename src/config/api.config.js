

export const baseUrl = "http://localhost:8000/api/"



import axios from 'axios';
// https://bakendbibliotheque.vercel.app/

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


// export const baseUrl = "https://bakendbibliotheque.vercel.app/api/api/"



// import axios from 'axios';
// // https://bakendbibliotheque.vercel.app/

// export const apiClient = axios.create({
//   baseURL: 'https://bakendbibliotheque.vercel.app/api/api/',
//   headers: {
//     'Content-Type': 'application/json',
//     'Authorization': `Bearer ${localStorage.getItem('auth_token')}`
//   }
// });


// export const apiLogin = axios.create({
//   baseURL: 'https://bakendbibliotheque.vercel.app/api/api/',
// });
