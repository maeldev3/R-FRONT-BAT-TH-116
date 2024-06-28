<!-- <template>
  <div class="d-flex justify-content-center align-items-center min-vh-100">
    <div class="col-11 col-sm-8 col-md-6 col-lg-5 col-xl-4">
      <div class="card card-outline mt-5">
        <div class="card-header text-center bg-primary text-white">
          <a href="#" class="h1"><b>Créer un Compte</b></a>
        </div>
        <div class="card-body">
          <p class="login-box-msg"></p>

          <form @submit.prevent="register">
            <div class="input-group mb-3">
              <input v-model="name" type="text" class="form-control" placeholder="Nom complet" required :disabled="loading">
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-user"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <input v-model="email" type="email" class="form-control" placeholder="Email" required :disabled="loading">
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-envelope"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <input v-model="password" :type="showPassword ? 'text' : 'password'" class="form-control" placeholder="Mot de passe" required :disabled="loading">
              <div class="input-group-append">
                <div class="input-group-text" @click="togglePasswordVisibility" style="cursor: pointer;">
                  <span :class="showPassword ? 'fas fa-eye' : 'fas fa-lock'"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <input v-model="passwordConfirmation" :type="showPassword ? 'text' : 'password'" class="form-control" placeholder="Confirmer le mot de passe" required :disabled="loading">
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-lock"></span>
                </div>
              </div>
            </div>
            <div class="row">
              <div class="col-7">
                <div class="icheck-primary">
                  <input type="checkbox" v-model="agreeTerms" id="agreeTerms" required :disabled="loading">
                  <label for="agreeTerms">
                    J'accepte les <a href="#">conditions </a>
                  </label>
                </div>
              </div>
              <div class="col-5">
                <button type="submit" class="btn btn-primary btn-block" :disabled="loading">
                  <i v-if="loading" class="fas fa-spinner fa-spin mr-2"></i>
                  <i v-else class="fas fa-user-plus mr-2"></i>
                  {{ loading ? 'Chargement...' : 'Enrgistrement' }}
                </button>
              </div>
            </div>
          </form>

          <div v-if="error" class="alert alert-danger mt-3" role="alert">
            {{ error }}
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import { apiLogin } from "../../config/api.config";
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Inscription' });

// Form data
const name = ref('');
const email = ref('');
const password = ref('');
const passwordConfirmation = ref('');
const role = ref('');
const agreeTerms = ref(false);
const showPassword = ref(false);
const error = ref('');
const loading = ref(false);
const router = useRouter();

// Toggle password visibility
const togglePasswordVisibility = () => {
  showPassword.value = !showPassword.value;
};

// Form submission handler
const register = async () => {
  // Reset error message
  error.value = '';

  // Check if passwords match
  if (password.value !== passwordConfirmation.value) {
    error.value = 'Passwords do not match.';
    return;
  }

  // Check if terms are agreed
  if (!agreeTerms.value) {
    error.value = 'You must agree to the terms.';
    return;
  }

  const showMessage = (msg = '', type = 'success') => {
        const toast = window.Swal.mixin({
            toast: true,
            position: 'top',
            showConfirmButton: false,
            timer: 3000,
        });
        toast.fire({
            icon: type,
            title: msg,
            padding: '10px 20px',
        });
    };

  // Set loading state
  loading.value = true;

  try {
    const response = await apiLogin.post('/register', {
      name: name.value,
      email: email.value,
      password: password.value,
      password_confirmation: passwordConfirmation.value,
      role: role.value,
    });

    // Handle success
    // alert('Registration successful! Please login.');
    showMessage('Enregistrement succees!');

    router.push({ name: 'login' });
  } catch (err) {
    // Handle error
    console.log('err.response', err.response);
    error.value = 'Registration failed: ' + (err.response?.data?.message || err.message);
  } finally {
    // Reset loading state
    loading.value = false;
  }

 
};
</script>

<style scoped>
.min-vh-100 {
  min-height: 100vh;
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
}

.alert {
  padding: 0.75rem 1.25rem;
  margin-top: 1rem;
  border: 1px solid transparent;
  border-radius: 0.25rem;
  color: #721c24;
  background-color: #f8d7da;
  border-color: #f5c6cb;
}
</style>
 -->

 <template>
  <div class="form auth-boxed">
      <div class="form-container outer">
          <div class="form-form">
              <div class="form-form-wrap">
                  <div class="form-container">
                      <div class="form-content">
                          <h1 class="">S'inscrire</h1>
                          <p class="signup-link register">Vous avez déjà un compte? <router-link to="/login">S'identifier</router-link></p>
                          <form class="text-start" @submit.prevent="register">
                              <div class="form">

                                  <div id="username-field" class="field-wrapper input">
                                      <label for="username">NOM D'UTILISATEUR</label>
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
                                      <input type="text"  v-model="name"  class="form-control" placeholder="Nom" />
                                  </div>

                                  <div id="email-field" class="field-wrapper input">
                                      <label for="email">E-MAIL</label>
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
                                          class="feather feather-at-sign register"
                                      >
                                          <circle cx="12" cy="12" r="4"></circle>
                                          <path d="M16 8v5a3 3 0 0 0 6 0v-1a10 10 0 1 0-3.92 7.94"></path>
                                      </svg>
                                      <input type="email"  v-model="email" class="form-control" placeholder="Email" />
                                  </div>

                                  <div id="password-field" class="field-wrapper input mb-2">
                                      <div class="d-flex justify-content-between">
                                          <label for="password">MOT DE PASSE</label>
                                          <!-- <router-link to="/auth/pass-recovery-boxed" class="forgot-pass-link">Forgot Password?</router-link> -->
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

                                  <div id="password-field" class="field-wrapper input mb-2">
                                      <div class="d-flex justify-content-between">
                                          <label for="password">CONFIRMER LE MOT DE PASSE</label>
                                          <router-link to="/forgot-password" class="forgot-pass-link">Mot de passe oublié?</router-link>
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
                                      <input :type="pwd_type" v-model="passwordConfirmation" class="form-control" placeholder="Confirmer le mot de passe" />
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

                                  <div class="terms_condition mb-4">
                                      <div class="checkbox-outline-primary custom-control custom-checkbox">
                                          <input type="checkbox" :disabled="loading"  v-model="agreeTerms" class="custom-control-input" required value="true" id="chkTerms" />
                                          <label class="custom-control-label" for="chkTerms"> J'acceote les <a href="javascript:;"> conditions générales d'utilisation. </a></label>
                                      </div>
                                  </div>

                                  <div class="d-sm-flex justify-content-between">
                                      <div class="field-wrapper">
                                          

                                          <button type="submit" class="btn btn-primary" :disabled="loading">
                                            <i v-if="loading" class="fas fa-spinner fa-spin mr-2"></i>
                                            <i v-else class="fas fa-user-plus mr-2"></i>
                                            {{ loading ? 'Chargement...' : 'Se lancer' }}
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
                              </div>
                          </form>
                          <div v-if="error" class="alert alert-danger mt-3" role="alert">
                            {{ error }}
                          </div>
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
import { apiLogin } from "../../config/api.config";
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Inscription' });
import '@/assets/sass/authentication/auth-boxed.scss';
const pwd_type = ref('password');

  const set_pwd_type = () => {
      if (pwd_type.value === 'password') {
          pwd_type.value = 'text';
      } else {
          pwd_type.value = 'password';
      }
  };

// Form data
const name = ref('');
const email = ref('');
const password = ref('');
const passwordConfirmation = ref('');
const role = ref('');
const agreeTerms = ref(false);
const showPassword = ref(false);
const error = ref('');
const loading = ref(false);
const router = useRouter();

// Toggle password visibility
const togglePasswordVisibility = () => {
  showPassword.value = !showPassword.value;
};

// Form submission handler
const register = async () => {
  // Reset error message
  error.value = '';

  // Check if passwords match
  if (password.value !== passwordConfirmation.value) {
    error.value = 'Les mots de passe ne correspondent pas.';
    return;
  }

  // Check if terms are agreed
  if (!agreeTerms.value) {
    error.value = 'Vous devez accepter les conditions.';
    return;
  }

  const showMessage = (msg = '', type = 'success') => {
        const toast = window.Swal.mixin({
            toast: true,
            position: 'top',
            showConfirmButton: false,
            timer: 3000,
        });
        toast.fire({
            icon: type,
            title: msg,
            padding: '10px 20px',
        });
    };

  // Set loading state
  loading.value = true;

  try {
    const response = await apiLogin.post('/register', {
      name: name.value,
      email: email.value,
      password: password.value,
      password_confirmation: passwordConfirmation.value,
      role: role.value,
    });

    // Handle success
    // alert('Registration successful! Please login.');
    showMessage('Votre inscription a été finalisée avec succès!');

    router.push({ name: 'login' });
  } catch (err) {
    // Handle error
    console.log('err.response', err.response);
    error.value = 'Inscription échouée: ' + (err.response?.data?.message || err.message);
  } finally {
    // Reset loading state
    loading.value = false;
  }

 
};
</script>

