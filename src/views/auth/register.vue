<!-- <template>
  <div class="d-flex justify-content-center align-items-center min-vh-100">
    <div class="col-11 col-sm-8 col-md-6 col-lg-5 col-xl-4">
      <div class="card card-outline mt-5">
        <div class="card-header text-center bg-primary text-white">
          <a href="#" class="h1"><b>Créer un Compte</b></a>
        </div>
        <div class="card-body">
          <p class="login-box-msg">Register a new membership</p>

          <form @submit.prevent="register">
            <div class="input-group mb-3">
              <input v-model="name" type="text" class="form-control" placeholder="Full name" required>
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-user"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <input v-model="email" type="email" class="form-control" placeholder="Email" required>
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-envelope"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <input v-model="password" :type="showPassword ? 'text' : 'password'" class="form-control" placeholder="Password" required>
              <div class="input-group-append">
                <div class="input-group-text" @click="togglePasswordVisibility" style="cursor: pointer;">
                  <span :class="showPassword ? 'fas fa-eye' : 'fas fa-lock'"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <input v-model="passwordConfirmation" :type="showPassword ? 'text' : 'password'" class="form-control" placeholder="Retype password" required>
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-lock"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <select v-model="role" class="form-control" required>
                <option value="" disabled>Select role</option>
                <option value="user">User</option>
                <option value="admin">Admin</option>
              </select>
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-user-tag"></span>
                </div>
              </div>
            </div>
            <div class="row">
              <div class="col-8">
                <div class="icheck-primary">
                  <input type="checkbox" v-model="agreeTerms" id="agreeTerms" required>
                  <label for="agreeTerms">
                    I agree to the <a href="#">terms</a>
                  </label>
                </div>
              </div>
              <div class="col-4">
                <button type="submit" class="btn btn-primary btn-block">
                  <i class="fas fa-user-plus mr-2"></i> Register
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
import '@/assets/plugins/fontawesome-free/css/all.min.css';
import '@/assets/plugins/icheck-bootstrap/icheck-bootstrap.min.css';
import '@/assets/dist/css/adminlte.min.css';

// Form data
const name = ref('');
const email = ref('');
const password = ref('');
const passwordConfirmation = ref('');
const role = ref('');
const agreeTerms = ref(false);
const showPassword = ref(false);
const error = ref('');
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

  try {
    const response = await apiLogin.post('/register', {
      name: name.value,
      email: email.value,
      password: password.value,
      password_confirmation: passwordConfirmation.value,
      role: role.value,
    });

    // Handle success
    alert('Registration successful! Please login.');
    router.push({ name: 'login' });
  } catch (err) {
    // Handle error
    console.log('err.response',err.response);
    error.value = 'Registration failed: ' + (err.response?.data?.message || err.message);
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
  <div class="d-flex justify-content-center align-items-center min-vh-100">
    <div class="col-11 col-sm-8 col-md-6 col-lg-5 col-xl-4">
      <div class="card card-outline mt-5">
        <div class="card-header text-center bg-primary text-white">
          <a href="#" class="h1"><b>Créer un Compte</b></a>
        </div>
        <div class="card-body">
          <p class="login-box-msg">Register a new membership</p>

          <form @submit.prevent="register">
            <div class="input-group mb-3">
              <input v-model="name" type="text" class="form-control" placeholder="Full name" required :disabled="loading">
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
              <input v-model="password" :type="showPassword ? 'text' : 'password'" class="form-control" placeholder="Password" required :disabled="loading">
              <div class="input-group-append">
                <div class="input-group-text" @click="togglePasswordVisibility" style="cursor: pointer;">
                  <span :class="showPassword ? 'fas fa-eye' : 'fas fa-lock'"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <input v-model="passwordConfirmation" :type="showPassword ? 'text' : 'password'" class="form-control" placeholder="Retype password" required :disabled="loading">
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-lock"></span>
                </div>
              </div>
            </div>
            <div class="input-group mb-3">
              <select v-model="role" class="form-control" required :disabled="loading">
                <option value="" disabled>Select role</option>
                <option value="user">User</option>
                <option value="admin">Admin</option>
              </select>
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-user-tag"></span>
                </div>
              </div>
            </div>
            <div class="row">
              <div class="col-8">
                <div class="icheck-primary">
                  <input type="checkbox" v-model="agreeTerms" id="agreeTerms" required :disabled="loading">
                  <label for="agreeTerms">
                    I agree to the <a href="#">terms</a>
                  </label>
                </div>
              </div>
              <div class="col-4">
                <button type="submit" class="btn btn-primary btn-block" :disabled="loading">
                  <i v-if="loading" class="fas fa-spinner fa-spin mr-2"></i>
                  <i v-else class="fas fa-user-plus mr-2"></i>
                  {{ loading ? 'Registering...' : 'Register' }}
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
import '@/assets/plugins/fontawesome-free/css/all.min.css';
import '@/assets/plugins/icheck-bootstrap/icheck-bootstrap.min.css';
import '@/assets/dist/css/adminlte.min.css';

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
    showMessage('Registration successful! Please login.');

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

