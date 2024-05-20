<!-- <template>
  <div>
    <h1>Livres Emprunters</h1>
    <div v-if="isLoading" class="spinner-border text-info" role="status">
      <span class="visually-hidden"></span>
    </div>
    <div v-if="hasError" class="alert alert-danger" role="alert">
      {{ hasError }}
    </div>
    <ul v-if="!isLoading && !hasError" class="list-group">
      <li v-for="borrow in allBorrows" :key="borrow.id" class="list-group-item">
        <router-link :to="{ name: 'BorrowDetail', params: { id: borrow.id } }">
          <div class="d-flex align-items-center">
            <img :src="borrow.book.image" alt="Book Image" class="book-image me-3" />
            <div>
              <h5>{{ borrow.book.title }} - {{ borrow.book.author }}</h5>
              <p>Emprunté par : {{ borrow.user.name }}</p>
              <p>Emprunté le : {{ borrow.borrowed_at }}</p>
              <p>Retour prévu le : {{ borrow.return_at }}</p>
            </div>
          </div>
        </router-link>
      </li>
    </ul>
  </div>
</template>

<script setup>
import { computed, onMounted } from 'vue';
import { useStore } from 'vuex';

const store = useStore();

const allBorrows = computed(() => store.getters['borrows/allBorrows']);
const isLoading = computed(() => store.getters['borrows/isLoading']);
const hasError = computed(() => store.getters['borrows/hasError']);

const fetchBorrows = () => {
  store.dispatch('borrows/fetchBorrows');
};

onMounted(() => {
  fetchBorrows();
});
</script>

<style scoped>
.spinner-border {
  margin: 20px auto;
  display: block;
}
.alert {
  margin-top: 20px;
}
.list-group-item {
  display: flex;
  flex-direction: column;
  align-items: start;
}
.book-image {
  width: 100px;
  height: auto;
  border-radius: 5px;
}
</style> -->

<template>
  <div class="container mb-5">
    <h1 class="mb-4">Livres Empruntés</h1>
    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-info" role="status">
        <span class="visually-hidden"></span>
      </div>
    </div>
    <div v-if="hasError" class="alert alert-danger" role="alert">
      {{ hasError }}
    </div>
    <ul v-if="!isLoading && !hasError" class="list-group">
      <li v-for="borrow in allBorrows" :key="borrow.id" class="list-group-item p-3 mb-3 shadow-sm">
        <router-link :to="{ name: 'BorrowDetail', params: { id: borrow.id } }" class="text-decoration-none text-dark">
          <div class="d-flex align-items-center">
            <img :src="borrow.book.image" alt="Book Image" class="book-image me-3" />
            <div class="ml-5">
              <h5 class="mb-1">{{ borrow.book.title }}</h5>
              <p class="mb-1 text-muted">{{ borrow.book.author }}</p>
              <p class="mb-0">Emprunté par : <strong>{{ borrow.user.name }}</strong></p>
              <small class="text-muted">Emprunté le : {{ borrow.borrowed_at }}</small>
              <br>
              <small class="text-muted">Retour prévu le : {{ borrow.return_at }}</small>
            </div>
          </div>
        </router-link>
      </li>
    </ul>
  </div>
</template>

<script setup>
import { computed, onMounted } from 'vue';
import { useStore } from 'vuex';
// import { format } from 'date-fns';
// import { fr } from 'date-fns/locale';

const store = useStore();

const allBorrows = computed(() => store.getters['borrows/allBorrows']);
const isLoading = computed(() => store.getters['borrows/isLoading']);
const hasError = computed(() => store.getters['borrows/hasError']);

const fetchBorrows = () => {
  store.dispatch('borrows/fetchBorrows');
};

// const formatDate = (date) => {
//   return format(new Date(date), 'dd MMMM yyyy', { locale: fr });
// };

onMounted(() => {
  fetchBorrows();
});
</script>

<style scoped>
.container {
  max-width: 800px;
}

.spinner-border {
  margin: 20px auto;
}

.alert {
  margin-top: 20px;
}

.list-group-item {
  display: flex;
  flex-direction: column;
  align-items: start;
  border-radius: 8px;
}

.book-image {
  width: 100px;
  height: auto;
  border-radius: 5px;
}
</style>

