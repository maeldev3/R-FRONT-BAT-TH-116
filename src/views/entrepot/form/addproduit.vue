<template>
    <div class="add-product-form">
      <h2>Ajouter un produit à l'entrepôt</h2>
      <form @submit.prevent="submitForm">
        <div>
          <div class="form-group mb-2">
            <label for="produit_id">Choix produit</label>
          <select name="" class="form-control" id="" v-model="form.produit_id">
            <option :value="item.id" v-for="item of product" :key="item.id"> {{ item.refsociete }} - {{ item.numeros_series }}</option>
          </select>
          </div>
          
         <div class="form-group mb-2">
          <label for="produit_id">Choix entrepot</label>
          <select name="" class="form-control" id="" v-model="form.entrepot_id">
            <option :value="item.id" v-for="item of entrepot" :key="item.id"> {{ item.nom }}</option>
          </select>
        </div>

        </div>
        <div>
          <label for="quantite">Quantité:</label>
          <input v-model="form.quantite" type="number" min="1" id="quantite" required />
        </div>
        <button type="submit" class="btn btn-primary" :disabled="statusbtn">
          <span v-if="!statusbtn">Envoyer</span>
          <span v-else>
            <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
            Chargement...
          </span>
        </button>

      </form>
      <div v-if="message" class="message">{{ message }}</div>
    </div>
  </template>
  
  <script setup>
  import { ref, onMounted, watch, computed } from 'vue';
  import { apiClient } from "@/config/api.config";
  import { useMeta } from '@/composables/use-meta';
  useMeta({ title: 'Ajouter produit entrepôt' });
  const product=ref([]);
  const entrepot=ref([]);
  const statusbtn = ref(false);
  const form = ref({
    produit_id: null,
    entrepot_id: null,
    quantite: 0
  })
  
  const message = ref('')
  
  const resetForm = () => {
    form.value.produit_id = null;
    form.value.entrepot_id = null;
    form.value.quantite = '';
  };

  const submitForm = async () => {
    statusbtn.value = true;
    try {
      console.log('form',form.value)
      const response = await apiClient.post(`/entrepots/${form.value.entrepot_id}/add-produit`, form.value)
      message.value = response.data.message
      statusbtn.value = false;
      resetForm();
    } catch (error) {
      message.value = 'Erreur lors de l\'ajout du produit'
      statusbtn.value = false;
    }
  }
  onMounted(async()=>{
    const entrepotResponse = await apiClient.get('/entrepots/fitreinfo');
    console.log('entrepotResponse.value',entrepotResponse);
    entrepot.value = entrepotResponse.data;
    console.log('entrepot',entrepot.value);
    const produitResponse = await apiClient.get('/produits/filtreinfo');
    product.value = produitResponse.data;
    
  })

  </script>
  
  <style scoped>
  .add-product-form {
    max-width: 500px;
    margin: auto;
    padding: 1rem;
    border: 1px solid #ccc;
    border-radius: 5px;
    background-color: #f9f9f9;
  }
  .add-product-form h2 {
    margin-bottom: 1rem;
  }
  .add-product-form div {
    margin-bottom: 0.5rem;
  }
  .add-product-form label {
    display: block;
    margin-bottom: 0.25rem;
  }
  .add-product-form input {
    width: 100%;
    padding: 0.5rem;
    box-sizing: border-box;
  }
  .add-product-form button {
    padding: 0.5rem 1rem;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
  }
  .add-product-form button:hover {
    background-color: #0056b3;
  }
  .message {
    margin-top: 1rem;
    padding: 0.5rem;
    border: 1px solid green;
    border-radius: 5px;
    background-color: #d4edda;
    color: green;
  }
  </style>
  