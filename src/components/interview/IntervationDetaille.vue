<template>
  <div v-if="intervention">
    <h1>{{ intervention.name }}</h1>
    <p>User ID: {{ intervention.user_id }}</p>
    <p>Customer ID: {{ intervention.customer_id }}</p>
    <p>Materiel: {{ intervention.materiel }}</p>
    <p>Status: {{ intervention.status }}</p>
    <p>Superficie: {{ intervention.superficie }}</p>
    <p>Date: {{ intervention.date_heure_intervation }}</p>
    <p>Address: {{ intervention.address }}</p>
    <p>Email: {{ intervention.email }}</p>
    <p>Nature of Work: {{ intervention.nature_travaux }}</p>
    <button @click="editIntervention">Edit</button>
    <button @click="deleteIntervention">Delete</button>
  </div>
</template>

<script>
import axios from 'axios';

export default {
  data() {
    return {
      intervention: null
    };
  },
  methods: {
    fetchIntervention() {
      const id = this.$route.params.id;
      axios.get(`/api/interventions/${id}`).then(response => {
        this.intervention = response.data;
      });
    },
    editIntervention() {
      this.$router.push({ name: 'InterventionForm', params: { id: this.intervention.id } });
    },
    deleteIntervention() {
      const id = this.$route.params.id;
      axios.delete(`/api/interventions/${id}`).then(() => {
        this.$router.push({ name: 'InterventionList' });
      });
    }
  },
  created() {
    this.fetchIntervention();
  }
};
</script>
