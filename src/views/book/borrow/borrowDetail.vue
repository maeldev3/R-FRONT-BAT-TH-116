<template>
    <div>
      <h1>Détail de l'Emprunt {{ borrow }} </h1>
      <p>Livre: {{ borrow.book.title }}</p>
      <p>Emprunté par: {{ borrow.user.name }}</p>
      <p>Date d'emprunt: {{ borrow.borrow_date }}</p>
      <p>Date de retour: {{ borrow.return_date }}</p>
    </div>
  </template>
  
  <script>
  import { mapGetters } from 'vuex';
  
  export default {
    name: 'BorrowDetail',
    computed: {
      ...mapGetters(['singleBorrow']),
    },
    methods: {
      fetchBorrow() {
        this.$store.dispatch('fetchBorrow', this.$route.params.id);
      },
    },
    mounted() {
      this.fetchBorrow();
    },
  };
  </script>
  