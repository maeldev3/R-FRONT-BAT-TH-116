<template>
    <div class="forgot-password">
      <p>Mot de passe oublié</p>
      <form @submit.prevent="submitEmail">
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
        <button type="submit" :disabled="isLoading">
          <span v-if="isLoading">Envoi...</span>
          <span v-else>Envoyer</span>
        </button>
        <p v-if="errorMessage" class="error-message">{{ errorMessage }}</p>
      </form>
    </div>
  </template>
  
  <script setup>
  import { ref } from 'vue';
  import { apiLogin } from "@/config/api.config";
  import { useRouter } from 'vue-router';
  
  

    
      const email = ref('');
      const isLoading = ref(false);
      const errorMessage = ref('');

      const router = useRouter();
  
      const submitEmail = async () => {
        isLoading.value = true;
        errorMessage.value = '';
        try {
         const resetToken =  await sendResetEmail(email.value);
          router.push({ name: 'ResetPassword', params: { token: resetToken } });
          errorMessage.value = 'Un e-mail de réinitialisation a été envoyé à votre adresse.';
        } catch (error) {
            console.log('error',error.response.data.message)
          handleApiError(error);
        } finally {
          isLoading.value = false;
        }
      };
  
      const sendResetEmail = async (email) => {
       const resetToken = await apiLogin.post('/forgot-password', { email });
         router.push({ name: 'ResetPassword', params: { token: resetToken } }); // Corrected route name

      };
  
      const handleApiError = (error) => {
        if (error.response) {
          // Erreurs de la base de données ou du serveur
        //   switch (error.response.status) {
        //     case 400:
        //       errorMessage.value = 'Adresse e-mail non valide. Veuillez vérifier et réessayer.';
        //       break;
        //     case 404:
        //       errorMessage.value = 'Adresse e-mail non trouvée. Veuillez vérifier et réessayer.';
        //       break;
        //     case 500:
        //       errorMessage.value = 'Erreur du serveur. Veuillez réessayer plus tard.';
        //       break;
        //     default:
        //       errorMessage.value = 'Une erreur est survenue. Veuillez réessayer.';
        //   }
        errorMessage.value =  error.response.data.message;
        } else if (error.request) {
          // Erreurs de réseau ou sans réponse
          errorMessage.value = 'Impossible de contacter le serveur. Veuillez vérifier votre connexion.';
        } else {
          // Erreurs de configuration de la requête ou autres erreurs
          errorMessage.value = 'Une erreur est survenue. Veuillez réessayer.';
        }
      };
  
    
  </script>
  
  <style scoped>
  .forgot-password {
    max-width: 400px;
    margin: 50px auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 10px;
    background-color: #f9f9f9;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
  }
  
  .forgot-password p {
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
  </style>
  