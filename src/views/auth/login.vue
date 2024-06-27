<template>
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

// Define reactive state variables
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
  /* background-image: url('https://images.unsplash.com/photo-1544717305-996b815c338c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=MnwzNjUyOXwwfDF8c2VhcmNofDF8fGJvb2t8ZW58MHx8fHwxNjIzNzcyNzYx&ixlib=rb-1.2.1&q=80&w=400'); Replace with your image path */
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

</style>
