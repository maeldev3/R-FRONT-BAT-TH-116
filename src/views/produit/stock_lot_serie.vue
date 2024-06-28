<template>
  <div class="product-list">
    <h1>Produits triés par Stock, Lot et Série</h1>
    <div v-if="isLoading" class="loading">
      <div class="spinner-grow text-secondary align-self-center">Loading...</div>

    </div>

    <div v-else>
      <div class="row">
    <div v-for="product in products" :key="product.id" class="col-lg-3 col-md-4 col-sm-6 product-card">
        <!-- <img 
          :src="product.image || 'https://via.placeholder.com/150'" 
          alt="Image du Produit" 
          class="product-image"
        > -->
        <div class="product-details">
          <h2 class="product-name">{{ product.ref }}</h2>
          <p class="product-info">Numéro de Série : <span>{{ product.numeros_series }}</span></p>
          <p class="product-info">Prix : <span>{{ product.prix }}</span></p>
          <p class="product-info">Référence de la Société : <span>{{ product.refsociete }}</span></p>
          <p class="product-info">Quantité en Stock : <span>{{ product.stock.quantite }}</span></p>
          <p class="product-info">Lot en Stock : <span>{{ product.stock.lot }}</span></p>
        </div>
      </div>
    </div>
  </div>
  </div>
</template>
  
  
  <script setup>
  import { computed, ref,onMounted } from 'vue';
  import { useRouter } from 'vue-router';
  import { apiClient } from "@/config/api.config";
  import apexchart from 'vue3-apexcharts';
  import { useStore } from 'vuex';
  import { useMeta } from '@/composables/use-meta';
  import '@/assets/css/produit/list.css';
  useMeta({ title: 'Produit stock lot serie' });
  const isLoading = ref(false);
  const products = ref([]);
  
  const getProduit = async () => {
  isLoading.value = true; // Set loading flag to false after request
  try {
  const produitResponse = await apiClient.get('/produits/sortByStock');
  products.value =  produitResponse.data;
  } catch (error) {
  console.error('Error fetching invoices:', error);
  }finally {
  isLoading.value = false; // Set loading flag to false after request
  }
  };
  
  onMounted(()=>{
  getProduit();
  })
  
  
  </script>
  
  