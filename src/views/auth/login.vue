<template>
  <div class="form auth-boxed">
      <div class="form-container outer">
          <div class="form-form">
              <div class="form-form-wrap">
                  <div class="form-container">
                      <div class="form-content">
                          <h1 class="">S'identifier</h1>
                          <p class="">Connectez-vous à votre compte pour continuer.</p>

                          <form class="text-start" @submit.prevent="login">
                              <div class="form">
                                  <div id="username-field" class="field-wrapper input">
                                      <label for="username">E-MAIL</label>
                                      <svg
                                          xmlns="http://www.w3.org/2000/svg"
                                          width="24"
                                          height="24"
                                          viewBox="0 0 24 24"
                                          fill="none"
                                          stroke="currentColor"
                                          stroke-width="2"
                                          stroke-linecap="round"
                                          stroke-linejoin="round"
                                          class="feather feather-user"
                                      >
                                          <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                          <circle cx="12" cy="7" r="4"></circle>
                                      </svg>
                                      <input type="email" v-model="email" class="form-control" placeholder="e.x maeldev3@gmail.com"  required/>
                                  </div>

                                  <div id="password-field" class="field-wrapper input mb-2">
                                      <div class="d-flex justify-content-between">
                                          <label for="password">MOT DE PASSE</label>
                                          <router-link to="/forgot-password" class="forgot-pass-link">Mot de passe oublié ?</router-link>
                                      </div>
                                      <svg
                                          xmlns="http://www.w3.org/2000/svg"
                                          width="24"
                                          height="24"
                                          viewBox="0 0 24 24"
                                          fill="none"
                                          stroke="currentColor"
                                          stroke-width="2"
                                          stroke-linecap="round"
                                          stroke-linejoin="round"
                                          class="feather feather-lock"
                                      >
                                          <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                                          <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                                      </svg>
                                      <input :type="pwd_type" v-model="password" class="form-control" required placeholder="Mot de passe" />
                                      <svg
                                          @click="set_pwd_type"
                                          xmlns="http://www.w3.org/2000/svg"
                                          width="24"
                                          height="24"
                                          viewBox="0 0 24 24"
                                          fill="none"
                                          stroke="currentColor"
                                          stroke-width="2"
                                          stroke-linecap="round"
                                          stroke-linejoin="round"
                                          id="toggle-password"
                                          class="feather feather-eye"
                                      >
                                          <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                          <circle cx="12" cy="12" r="3"></circle>
                                      </svg>
                                  </div>
                                  <div class="d-sm-flex justify-content-between">
                                      <div class="field-wrapper">
                                          <button type="submit" class="btn btn-primary" :disabled="isLoading">
                                            <span v-if="isLoading" class="spinner-border spinner-border-sm mr-3" role="status" aria-hidden="true"></span>
                                            <span v-if="isLoading"> Veuillez patienter...</span>
                                            <span v-else>Se Connecter</span>
                                          </button>
                                      </div>
                                  </div>

                                 

                                  <!-- <div class="division">
                                      <span>OR</span>
                                  </div>

                                  <div class="social">
                                      <a href="javascript:void(0);" class="btn social-fb">
                                          <svg
                                              xmlns="http://www.w3.org/2000/svg"
                                              width="24"
                                              height="24"
                                              viewBox="0 0 24 24"
                                              fill="none"
                                              stroke="currentColor"
                                              stroke-width="2"
                                              stroke-linecap="round"
                                              stroke-linejoin="round"
                                              class="feather feather-facebook"
                                          >
                                              <path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z"></path>
                                          </svg>
                                          <span class="brand-name">Facebook</span>
                                      </a>
                                      <a href="javascript:void(0);" class="btn social-github">
                                          <svg
                                              xmlns="http://www.w3.org/2000/svg"
                                              width="24"
                                              height="24"
                                              viewBox="0 0 24 24"
                                              fill="none"
                                              stroke="currentColor"
                                              stroke-width="2"
                                              stroke-linecap="round"
                                              stroke-linejoin="round"
                                              class="feather feather-github"
                                          >
                                              <path
                                                  d="M9 19c-5 1.5-5-2.5-7-3m14 6v-3.87a3.37 3.37 0 0 0-.94-2.61c3.14-.35 6.44-1.54 6.44-7A5.44 5.44 0 0 0 20 4.77 5.07 5.07 0 0 0 19.91 1S18.73.65 16 2.48a13.38 13.38 0 0 0-7 0C6.27.65 5.09 1 5.09 1A5.07 5.07 0 0 0 5 4.77a5.44 5.44 0 0 0-1.5 3.78c0 5.42 3.3 6.61 6.44 7A3.37 3.37 0 0 0 9 18.13V22"
                                              ></path>
                                          </svg>
                                          <span class="brand-name">Github</span>
                                      </a>
                                  </div> -->

                                  <div v-if="error" class="alert alert-danger mt-3" role="alert">
                                    {{ error }}
                                  </div>

                                  <p class="signup-link">Pas inscrit ? <router-link  to="/register">Créer un nouveau compte</router-link></p>
                              </div>
                          </form>
                      </div>
                  </div>
              </div>
          </div>
      </div>
  </div>
</template>
<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import store from '@/store';
import { showMessage } from "@/services/swal.js";
import { useMeta } from '@/composables/use-meta';
import { apiLogin } from "@/config/api.config";
useMeta({ title: 'Connexion' });
import '@/assets/sass/authentication/auth-boxed.scss';
// import CryptoJS from 'crypto-js';
// const SECRET_KEY = ref('gtB7xZQVNiIScRinu/jgftzkGSi9NxBq+RSsJWwcDdI=');
import { encryptData, decryptData } from '@/services/encryptionService.js';
  
  const pwd_type = ref('password');

  const set_pwd_type = () => {
      if (pwd_type.value === 'password') {
          pwd_type.value = 'text';
      } else {
          pwd_type.value = 'password';
      }
  };


const email = ref('');
const password = ref('');
const remember = ref(false);
const isLoading = ref(false);
const error = ref('');
const showPassword = ref(false);

const router = useRouter();

const togglePasswordVisibility = () => {
  showPassword.value = !showPassword.value;
};


const login = async () => {
  isLoading.value = true;
  error.value = '';

  try {
    const response = await apiLogin.post('/login', {
      email: email.value,
      password: password.value,
      remember: remember.value,
    });
    console.log('response.data', response.data);
    const { user, token } = response.data;

    showMessage('Vous êtes connecté !');

    // Stocker le token dans localStorage ou cookie
    localStorage.setItem('auth_token', token);
    let userStingify = JSON.stringify(user);
    localStorage.setItem('user', userStingify);

    // Commit l'utilisateur au store Vuex
    store.commit('setUser', user);

    // Rediriger vers le tableau de bord ou la page d'accueil
    router.push({ name: 'dashboard' });

    // Déconnexion automatique après 30 minutes
    setTimeout(() => {
      localStorage.removeItem('auth_token');
      localStorage.removeItem('user');
      store.commit('clearUser');
      showMessage('Votre session a expiré. Veuillez vous reconnecter.');
      router.push({ name: 'login' });
    }, 30 * 60 * 1000);

  } catch (err) {
    if (err.response && err.response.status === 403) {
      // Si l'erreur est 403, le compte est bloqué
      error.value = 'Votre compte est désactivé. Veuillez contacter l\'administrateur.';
    } else {
      // Autres erreurs (ex. : mauvais identifiants)
      error.value = 'Échec de la connexion. Veuillez vérifier votre adresse e-mail et votre mot de passe, puis réessayer.';
    }
    console.error('Login failed:', err.message);
  } finally {
    isLoading.value = false;
  }
};



// const login = async () => {
//   isLoading.value = true;
//   error.value = '';
  
//   try {
//     // generateSecretKey();
//     const response = await apiLogin.post('/login', {
//       email: email.value,
//       password: password.value,
//       remember: remember.value,
//     });
//     console.log('response.data',response.data);
//     const { user, token } = response.data;
//     // store.commit('setToken', token);  // Use the appropriate mutation
//     showMessage('Vous êtes connecté !');

    
//     // Store the token in localStorage or cookie
//     localStorage.setItem('auth_token', token);
   
//     let userStingify = JSON.stringify(user);
//     //const encryptedUser = encryptData(user);
//     // let userStingify = JSON.stringify(encryptedUser);
//     //let userParse = JSON.parse(userStingify);

//     // console.log('userStingify',userStingify);
//     // console.log('userParse',userParse);

//     localStorage.setItem('user',userStingify);

//     // Commit the user to the Vuex store
//     store.commit('setUser', user);
//     // Redirect to the dashboard or home page
//     router.push({ name: 'dashboard' });

//     setTimeout(() => {
//       localStorage.removeItem('auth_token');
//       localStorage.removeItem('user');
//       store.commit('clearUser');  // Assuming you have a mutation to clear the user
//       showMessage('Votre session a expiré. Veuillez vous reconnecter.');
//       router.push({ name: 'login' });
//     }, 30 * 60 * 1000)

//   } catch (err) {
//     console.error('Login failed:', err.message);
//     error.value = 'Échec de la connexion. Veuillez vérifier votre adresse e-mail et votre mot de passe, puis réessayer.';
//   } finally {
//     isLoading.value = false;
//   }
// };


const generateSecretKey = () => {
  const array = new Uint8Array(32); // Crée un tableau de 32 octets (256 bits)
  crypto.getRandomValues(array); // Remplit le tableau avec des valeurs aléatoire
  return btoa(String.fromCharCode.apply(null, array));
};

// Exemple d'utilisation
// const secretKey = generateSecretKey();
// console.log('crypte key',secretKey);
</script>
