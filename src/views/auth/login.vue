<!-- <template>
  <div class="d-flex justify-content-center align-items-center min-vh-100 animated-background">
    <div class="card card-outline col-11 col-sm-8 col-md-6 col-lg-4 col-xl-3 p-0 shadow-lg">
      <div class="card-header text-center bg-primary text-white">
        <h6 class=""><b>Se Connecter</b></h6>
      </div>
      <div class="card-body">
        <p class="login-box-msg text-muted"></p>

        <form @submit.prevent="login">
          <div class="input-group mb-3">
            <input v-model="email" type="email" class="form-control" placeholder="Email" required>
            <div class="input-group-append">
              <div class="input-group-text">
                <span class="fas fa-envelope"></span>
              </div>
            </div>
          </div>
          <div class="input-group mb-3">
            <input v-model="password" :type="showPassword ? 'text' : 'password'" class="form-control" placeholder="Mot de passe" required>
            <div class="input-group-append">
              <div class="input-group-text" @click="togglePasswordVisibility" style="cursor: pointer;">
                <span :class="showPassword ? 'fas fa-eye' : 'fas fa-lock'"></span>
              </div>
            </div>
          </div>
          
          <div class="form-check mb-4">
            <input class="form-check-input" type="checkbox" v-model="remember" id="remember">
            <label class="form-check-label" for="remember">Se souvenir de moi</label>
          </div>

          <button type="submit" class="btn btn-primary btn-block" :disabled="isLoading">
            <span v-if="isLoading" class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
            <span v-if="isLoading"> Veuillez patienter...</span>
            <span v-else>Se Connecter</span>
          </button>
        </form>

        <div v-if="error" class="alert alert-danger mt-3" role="alert">
          {{ error }}
        </div>
        
        <router-link to="/forgot-password" class="text-muted d-block mt-4 text-center">Mot de passe oublié ?</router-link>
        <p class="mb-0 text-center">
          <router-link to="/register" class="text-muted">Créer un nouveau compte</router-link>
        </p>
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
useMeta({ title: 'Connexion' });


import { apiLogin } from "@/config/api.config";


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
    const { user, token } = response.data;
    // store.commit('setToken', token);  // Use the appropriate mutation
    showMessage('Vous êtes connecté !');

    // commit('auth/setToken', token);  
    // Store the token in localStorage or cookie
    localStorage.setItem('auth_token', token);
    // Commit the user to the Vuex store
    store.commit('setUser', user);
    // Redirect to the dashboard or home page
    router.push({ name: 'dashboard' });
  } catch (err) {
    console.error('Login failed:', err.message);
    error.value = 'Échec de la connexion. Veuillez vérifier votre adresse e-mail et votre mot de passe, puis réessayer.';
  } finally {
    isLoading.value = false;
  }
};
</script>

<style scoped>
.min-vh-100 {
  min-height: 100vh;
}

.animated-background {
  
  background-size: cover;
  background-position: center;
  animation: scrollBackground 30s linear infinite;
}

@keyframes scrollBackground {
  from {
    background-position: 0 0;
  }
  to {
    background-position: 100% 0;
  }
}

.card {
  background-color: rgba(255, 255, 255, 0.9);
}

.card-header {
  background: transparent;
  border-bottom: none;
}

.login-box-msg {
  margin-bottom: 1rem;
  font-weight: 500;
}

.spinner-border {
  width: 1rem;
  height: 1rem;
}

.alert {
  padding: 0.75rem 1.25rem;
  margin-bottom: 1rem;
  border: 1px solid transparent;
  border-radius: 0.25rem;
}

.btn-primary {
  background-color: #007bff;
  border-color: #007bff;
}

.btn-primary:hover {
  background-color: #0056b3;
  border-color: #0056b3;
}

.input-group-text {
  background-color: #e9ecef;
}

.input-group-text:hover {
  background-color: #ced4da;
  cursor: pointer;
}

</style> -->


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
                                      <input type="email" v-model="email" class="form-control" placeholder="e.x maeldev3@gmail.com" />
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
                                      <input :type="pwd_type" v-model="password" class="form-control" placeholder="Mot de passe" />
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
    console.log('response.data',response.data);
    const { user, token } = response.data;
    // store.commit('setToken', token);  // Use the appropriate mutation
    showMessage('Vous êtes connecté !');

    // commit('auth/setToken', token);  
    // Store the token in localStorage or cookie
    localStorage.setItem('auth_token', token);

    let userStingify = JSON.stringify(user)
    let userParse = JSON.parse(userStingify);
    // console.log('userStingify',userStingify);
    // console.log('userParse',userParse);

    localStorage.setItem('user',userStingify);

    // Commit the user to the Vuex store
    store.commit('setUser', user);
    // Redirect to the dashboard or home page
    router.push({ name: 'dashboard' });
  } catch (err) {
    console.error('Login failed:', err.message);
    error.value = 'Échec de la connexion. Veuillez vérifier votre adresse e-mail et votre mot de passe, puis réessayer.';
  } finally {
    isLoading.value = false;
  }
};

</script>
