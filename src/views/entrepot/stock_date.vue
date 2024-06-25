<template>
    <div>
      <h1>Stock à une Date Spécifique</h1>
      <input type="date" class="form-control" v-model="date" @change="fetchStockAtDate">
      <table>
        <thead>
          <tr>
            <th>Produit ID</th>
            <th>Quantité</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="produit in produits" :key="produit.id">
            <td>{{ produit.id }}</td>
            <td>{{ produit.pivot.quantite }}</td>
          </tr>
        </tbody>
      </table>
    </div>
  </template>
  
  <script setup>
  import { ref, onMounted, watch, computed } from 'vue';
    import { useRouter } from 'vue-router';
    import { apiClient } from "@/config/api.config";
    import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Stock à date' });
  const date = ref('');
  const produits =ref([]);
  
  const fetchStockAtDate= async()=> {
        const entrepotId = 1; // Remplacez par l'ID de l'entrepôt concerné
        try {
          const response = await axios.get(`/entrepots/${entrepotId}/stock-date`, {
            params: { date: date.value }
          });
          this.produits = response.data.produits;
        } catch (error) {
          console.error('Erreur lors de la récupération du stock:', error);
        }
      }
  </script>
  
  <style scoped>
  /* Ajoutez ici vos styles */
  </style>
  