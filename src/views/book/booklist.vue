<template>
  <div class="ml-5 mr-5 mb-5">
    <h1>Livres</h1>

    <div v-if="isLoading" class="loading-indicator">
      Loading...
    </div>
    <b-container fluid v-else >
      <b-row>
        <b-col cols="12" md="6" lg="3" v-for="book in books.slice(0, 8)" :key="book.id" class="mb-4 ">
          <b-card no-body class="book-card" @mouseenter="showDetails(book)" @mouseleave="hideDetails(book)">
            <div class="card-img" :style="{ backgroundImage: 'url(' + book.image + ')' }"></div>
            <div class="card-body mb-4">
              <router-link :to="{ name: 'BookDetail', params: { id: book.id } }" class="stretched-link">
                <h5 class="card-title">{{ book.title }}</h5>
                <p class="card-text">Auteur: {{ book.author }}</p>
              </router-link>
            </div>
            <div v-if="book.showDetails" class="book-details">
              <router-link :to="{ name: 'BookDetail', params: { id: book.id } }" class="stretched-link"></router-link>
              <p>{{ book.description }}</p>
              <p>{{ book.status }}</p>
            </div>
          </b-card>
        </b-col>
      </b-row>
    </b-container>
    
  </div>
</template>

<script setup>
import { computed, onMounted } from 'vue';
import { useStore } from 'vuex';
import '@/assets/css/book.css';

const store = useStore();

const books = computed(() => store.getters.allBooks);

const isLoading = computed(() => store.getters.isLoading);


const showDetails = (book) => {
  book.showDetails = true;
};

const hideDetails = (book) => {
  book.showDetails = false;
};

onMounted(() => {
  store.dispatch('fetchBooks');
});
</script>

<style scoped>
.loading-indicator {
  position: fixed;
  top: 0;
  left: 0;
  width: 100vw; 
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background-color: rgba(255, 255, 255, 0.8);
  z-index: 9999;
}
</style>









