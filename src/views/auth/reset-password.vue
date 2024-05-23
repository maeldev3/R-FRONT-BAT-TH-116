<template>
    <div class="reset-password">
      <p>Réinitialiser le mot de passe</p>
      <form @submit.prevent="submitReset">
        <div class="form-group">
          <label for="email">Adresse e-mail</label>
          <input
            type="email"
            id="email"
            v-model="email"
            required
            placeholder="Entrez votre adresse e-mail"
          />
        </div>
        <div class="form-group">
          <label for="password">Nouveau mot de passe</label>
          <input
            type="password"
            id="password"
            v-model="password"
            required
            placeholder="Entrez votre nouveau mot de passe"
          />
        </div>
        <div class="form-group">
          <label for="password_confirmation">Confirmer le mot de passe</label>
          <input
            type="password"
            id="password_confirmation"
            v-model="passwordConfirmation"
            required
            placeholder="Confirmez votre nouveau mot de passe"
          />
        </div>
        <button type="submit" :disabled="isLoading">
          <span v-if="isLoading">Envoi...</span>
          <span v-else>Réinitialiser</span>
        </button>
        <p v-if="errorMessage" class="error-message">{{ errorMessage }}</p>
        <p v-if="successMessage" class="success-message">{{ successMessage }}</p>
      </form>
    </div>
  </template>
  
  <script>
  import { ref } from 'vue';
  import { apiLogin } from "@/config/api.config";

  
  export default {
    setup() {
      const email = ref('');
      const password = ref('');
      const passwordConfirmation = ref('');
      const isLoading = ref(false);
      const errorMessage = ref('');
      const successMessage = ref('');
      
      const submitReset = async () => {
        isLoading.value = true;
        errorMessage.value = '';
        successMessage.value = '';
        const token = this.$route.params.token;
        try {
          const response = await apiLogin.post('/reset-password', {
            token,
            email: email.value,
            password: password.value,
            password_confirmation: passwordConfirmation.value,
          });
          successMessage.value = 'Votre mot de passe a été réinitialisé avec succès.';
        } catch (error) {
          if (error.response) {
            errorMessage.value = error.response.data.message || 'Une erreur est survenue. Veuillez réessayer.';
          } else {
            errorMessage.value = 'Impossible de contacter le serveur. Veuillez vérifier votre connexion.';
          }
        } finally {
          isLoading.value = false;
        }
      };
  
      return {
        email,
        password,
        passwordConfirmation,
        isLoading,
        errorMessage,
        successMessage,
        submitReset,
      };
    },
  };
  </script>
  
  <style scoped>
  .reset-password {
    max-width: 400px;
    margin: 50px auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 10px;
    background-color: #f9f9f9;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
  }
  
  .reset-password p {
    font-size: 1.5em;
    margin-bottom: 20px;
    text-align: center;
  }
  
  .form-group {
    margin-bottom: 15px;
  }
  
  .form-group label {
    display: block;
    margin-bottom: 5px;
  }
  
  .form-group input {
    width: 100%;
    padding: 8px;
    box-sizing: border-box;
    border: 1px solid #ccc;
    border-radius: 5px;
  }
  
  button {
    width: 100%;
    padding: 10px;
    background-color: #3085d6;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 1em;
  }
  
  button:hover {
    background-color: #2874c5;
  }
  
  button:disabled {
    background-color: #a0a0a0;
    cursor: not-allowed;
  }
  
  .error-message {
    color: red;
    text-align: center;
    margin-top: 15px;
  }
  
  .success-message {
    color: green;
    text-align: center;
    margin-top: 15px;
  }
  </style>
  