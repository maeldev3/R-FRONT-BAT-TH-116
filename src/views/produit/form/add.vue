<template>
    <div class="container mt-5">
      <h1 class="mb-4">Ajouter un produit</h1>
      <form @submit.prevent="addProduct" class="needs-validation" novalidate>
        <div class="mb-3">
          <label for="numeros_series" class="form-label">Numéros de série</label>
          <input type="text" class="form-control" id="numeros_series" v-model="product.numeros_series" required>
          <div class="invalid-feedback">Le numéro de série est requis.</div>
        </div>
        <div class="mb-3">
          <label for="image" class="form-label">Image URL</label>
          <input type="text" class="form-control" id="image" v-model="product.image">
        </div>
        <div class="mb-3">
          <label for="prix" class="form-label">Prix</label>
          <input type="number" class="form-control" id="prix" v-model="product.prix" required>
          <div class="invalid-feedback">Le prix est requis.</div>
        </div>
        <div class="mb-3">
          <label for="ref" class="form-label">Référence</label>
          <input type="text" class="form-control" id="ref" v-model="product.ref">
        </div>
        <div class="mb-3">
          <label for="refsociete" class="form-label">Référence société</label>
          <input type="text" class="form-control" id="refsociete" v-model="product.refsociete">
        </div>
        <div class="mb-3">
          <label for="facture" class="form-label">Facture</label>
          <input type="text" class="form-control" id="facture" v-model="product.facture">
        </div>
        <div class="mb-3">
          <label for="status" class="form-label">Statut</label>
          <input type="text" class="form-control" id="status" v-model="product.status">
        </div>
        <button type="submit" class="btn btn-primary">Ajouter Produit</button>
      </form>
    </div>
  </template>
  
  <script setup>
  import { ref } from 'vue';
  import { apiClient } from "@/config/api.config";
  import { useRouter } from 'vue-router';

  import { useMeta } from '@/composables/use-meta';
    useMeta({ title: 'Nouveau produit' });

const router = useRouter();
  
  const product = ref({
    numeros_series: '',
    image: '',
    prix: null,
    ref: '',
    refsociete: '',
    facture: '',
    status: ''
  });
  
  const addProduct = async () => {
    try {
      const response = await apiClient.post('/produits', product.value);
      console.log(response.data); // Affiche la réponse du serveur (id du produit créé, etc.)
      // Réinitialiser le formulaire après soumission réussie
      product.value = {
        numeros_series: '',
        image: '',
        prix: null,
        ref: '',
        refsociete: '',
        facture: '',
        status: ''
      };
      router.push('/produit'); 
    //   alert('Produit ajouté avec succès!');
    } catch (error) {
      console.error(error);
      alert('Une erreur est survenue lors de l\'ajout du produit.');
    }
  };
  </script>
  
  <style>
  /* Ajoutez des styles personnalisés au besoin */
  </style>
  