<template>
  <div class="container mt-5">
    <div v-if="book" class="row justify-content-center">
      <div class="col-md-8 mb-5">
        <div class="card">
          <img v-if="book.image" :src="book.image" class="card-img-top" alt="Book Image"/>
          <div class="card-body">
            <h5 class="card-title">{{ book.title }}</h5>
            <h6 class="card-subtitle mb-2 text-muted">{{ book.author }}</h6>
            <p class="card-text">{{ book.description }}</p>
            <span class="badge bg-info">{{ book.status }}</span>
          </div>
        </div>
      </div>
    </div>
    <div v-else class="row justify-content-center">
  <div class="col-md-8 text-center">
    <!-- Spinner animé -->
    <div class="spinner-container">
      <div class="spinner-border text-info" role="status">
        <span class="visually-hidden"></span>
      </div>
    </div>
    <!-- Message de chargement -->
    <div class="loading-message">
      Chargement en cours...
    </div>
  </div>
</div>
  </div>
</template>

<script setup>
import { computed, onMounted } from 'vue';
import { useStore } from 'vuex';
import { useRoute } from 'vue-router';

const store = useStore();
const route = useRoute();

const book = computed(() => store.getters.singleBook);

const fetchBook = () => {
  store.dispatch('fetchBook', route.params.id);
};

onMounted(() => {
  fetchBook();
});
</script>

<style scoped>
/* Style du conteneur du spinner */
.spinner-container {
  display: flex;
  justify-content: center;
  align-items: center;
  margin-top: 1rem;
}

/* Style du message de chargement */
.loading-message {
  margin-top: 0.5rem;
  color: #6c757d; /* Couleur de texte grise */
}

</style>
