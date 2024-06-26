<template>
    <div class="d-flex justify-content-center">
    <div class="col-md-5">
      <h3>Transfert de Stock</h3>
      <form @submit.prevent="transferStock">
        <div class="mb-3">
          <label for="source-entrepot" class="form-label">Entrepôt Source</label>
          <select id="source-entrepot" class="form-control" v-model="sourceEntrepot" required>
            <option :value="entrepot.id" v-for="entrepot in entrepots" :key="entrepot.id">{{ entrepot.nom }}</option>
          </select>
        </div>
        <div class="mb-3">
          <label for="destination-entrepot" class="form-label">Entrepôt Destination</label>
          <select id="destination-entrepot" class="form-control" v-model="destinationEntrepot" required>
            <option :value="entrepot.id" v-for="entrepot in entrepots" :key="entrepot.id">{{ entrepot.nom }}</option>
          </select>
        </div>
        <div class="mb-3">
          <label for="produit" class="form-label">Produit</label>
          <select id="produit" class="form-control" v-model="produit" required>
            <option :value="produit.id" v-for="produit in produits" :key="produit.id">{{ produit.refsociete }} - {{ produit.numeros_series }}</option>
          </select>
        </div>
        <div class="mb-3">
          <label for="quantite" class="form-label">Quantité</label>
          <input type="number" id="quantite" class="form-control" v-model="quantite" min="1" required />
        </div>
        <button type="submit" class="btn btn-primary">Transférer</button>
      </form>
      <div v-if="message" class="alert alert-success mt-3">{{ message }}</div>
      <div v-if="error" class="alert alert-danger mt-3">{{ error }}</div>
    </div>
</div>
  </template>
  
  <script setup>
  import { ref, onMounted } from 'vue';
  import { apiClient } from "@/config/api.config";
  
  // State variables
  const entrepots = ref([]);
  const produits = ref([]);
  const sourceEntrepot = ref(null);
  const destinationEntrepot = ref(null);
  const produit = ref(null);
  const quantite = ref(1);
  const message = ref('');
  const error = ref('');
  
  // Fetch entrepots and produits on component mount
  onMounted(async () => {
    try {
      const entrepotsResponse = await apiClient.get('/entrepots');
      entrepots.value = entrepotsResponse.data;
  
      const produitsResponse = await apiClient.get('/produits');
      produits.value = produitsResponse.data;
    } catch (err) {
      console.error('Erreur lors de la récupération des entrepôts et produits:', err);
    }
  });
  
  const resetForm = () => {
    form.value.nom = '';
    form.value.adresse = '';
    form.value.numeros_series = '';
    form.value.refsociete = '';
  };
  
  // Function to transfer stock
  const transferStock = async () => {
    try {
    
    const response = await apiClient.post(`/entrepots/${sourceEntrepot.value}/transfer/${destinationEntrepot.value}`, {
        
        produit_id: produit.value,
        quantite: quantite.value,
      });

      message.value = response.data.message;
      error.value = '';
    } catch (err) {
      message.value = '';
      error.value = 'Erreur lors du transfert du stock: ' + err.response.data.error;
    }
  };
  </script>
  
  
  