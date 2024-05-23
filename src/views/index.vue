<template>
  <div>
    <h1>Tableau de Bord Administrateur</h1>
    <!-- <div>
      <h2>Statistiques</h2>
      <p v-if="books">Total des livres: {{ books.length }}</p>
      <p v-if="borrows">Total des emprunts: {{ borrows.length }}</p>
      <p v-if="overdueBorrows.length">Livres en retard: {{ overdueBorrows.length }}</p>
    </div> -->
  </div>
</template>

<script>
import { mapGetters } from 'vuex';

export default {
  watch: {
  },
  name: 'AdminDashboard',
  // computed: {
  //   ...mapGetters(['allBooks', 'allBorrows']),
  //   books() {
  //     return this.allBooks;
  //   },
  //   borrows() {
  //     return this.allBorrows;
  //   },
  //   overdueBorrows() {
  //     return this.borrows ? this.borrows.filter(borrow => new Date(borrow.return_date) < new Date()) : [];
  //   },
  // },
  // methods: {
  //   fetchData() {
  //     this.$store.dispatch('fetchBooks');
  //     this.$store.dispatch('fetchBorrows');
  //   },
  // },
  // mounted() {
  //   this.fetchData();
  // },
};
</script>
