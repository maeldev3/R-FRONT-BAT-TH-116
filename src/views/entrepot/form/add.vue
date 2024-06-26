<template>
    <div class="add-entrepot">
      <h1>Créer un Nouvel Entrepôt</h1>
      <form @submit.prevent="submitForm" class="entrepot-form">
        <div class="form-group">
          <label for="nom">Nom</label>
          <input type="text" v-model="form.nom" id="nom" />
        </div>
        <div class="form-group">
          <label for="adresse">Adresse</label>
          <input type="text" v-model="form.adresse" id="adresse" />
        </div>
        <!-- <div class="form-group">
          <label for="numeros_series">Numéros de Série</label>
          <input type="text" v-model="form.numeros_series" id="numeros_series" />
        </div>
        <div class="form-group">
          <label for="refsociete">Réf Société</label>
          <input type="text" v-model="form.refsociete" id="refsociete" />
        </div> -->
        <!-- <button type="submit" class="btn btn-primary">Créer Entrepôt</button> -->
        <button type="submit" class="btn btn-primary" :disabled="statusbtn">
          <span v-if="!statusbtn">Créer Entrepôt</span>
          <span v-else>
            <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
            Chargement...
          </span>
        </button>

      </form>
      <div v-if="message" :class="messageClass">{{ message }}</div>
    </div>
  </template>
  
  <script setup>
  import { ref } from 'vue';
  import axios from 'axios';
  import { apiClient } from "@/config/api.config";
  import { useMeta } from '@/composables/use-meta';
  useMeta({ title: 'Nouvel Entrêpot' });
  const statusbtn = ref(false);

  
  const form = ref({
    nom: '',
    adresse: '',
    numeros_series: '',
    refsociete: ''
  });
  const message = ref('');
  const messageClass = ref('');
  
  const submitForm = async () => {
    statusbtn.value = true;
    try {
      const response = await apiClient.post('/entrepots', form.value);
      message.value = 'Entrepôt créé avec succès!';
      messageClass.value = 'message-success';
      statusbtn.value = false;
      resetForm();
    } catch (error) {
      statusbtn.value = true;
      console.error('Erreur lors de la création de l\'entrepôt:', error);
      message.value = 'Erreur lors de la création de l\'entrepôt.';
      messageClass.value = 'message-error';
    }
  };
  
  const resetForm = () => {
    form.value.nom = '';
    form.value.adresse = '';
    form.value.numeros_series = '';
    form.value.refsociete = '';
  };
  </script>
  
  <style scoped>
  .add-entrepot {
    max-width: 600px;
    margin: 0 auto;
    padding: 1rem;
    border: 1px solid #ddd;
    border-radius: 5px;
    background-color: #f9f9f9;
  }
  
  .entrepot-form {
    display: flex;
    flex-direction: column;
  }
  
  .form-group {
    margin-bottom: 1rem;
  }
  
  .form-group label {
    margin-bottom: 0.5rem;
    display: block;
  }
  
  .form-group input {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ccc;
    border-radius: 3px;
  }
  
  .btn {
    padding: 0.5rem 1rem;
    border: none;
    border-radius: 3px;
    cursor: pointer;
  }
  
  .btn-primary {
    background-color: #007bff;
    color: white;
  }
  
  .message-success {
    color: green;
    margin-top: 1rem;
  }
  
  .message-error {
    color: red;
    margin-top: 1rem;
  }
  </style>
  