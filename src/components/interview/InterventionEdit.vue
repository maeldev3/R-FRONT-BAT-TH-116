<template>
    <div>
      <h1>{{ formTitle }}</h1>
      <form @submit.prevent="saveIntervention">
        <div>
          <label for="name">Name:</label>
          <input type="text" v-model="intervention.name" id="name" required>
        </div>
        <div>
          <label for="user_id">User ID:</label>
          <input type="text" v-model="intervention.user_id" id="user_id" required>
        </div>
        <!-- Add other form fields here -->
  
        <button type="submit">Save</button>
      </form>
    </div>
  </template>
  
  <script>
  import axios from 'axios';
  
  export default {
    data() {
      return {
        intervention: {
          name: '',
          user_id: '',
          // Initialize other fields here
        }
      };
    },
    computed: {
      formTitle() {
        return this.$route.params.id ? 'Edit Intervention' : 'Create Intervention';
      }
    },
    methods: {
      fetchIntervention() {
        const id = this.$route.params.id;
        if (id) {
          axios.get(`/api/interventions/${id}`).then(response => {
            this.intervention = response.data;
          });
        }
      },
      saveIntervention() {
        const id = this.$route.params.id;
        if (id) {
          axios.put(`/api/interventions/${id}`, this.intervention).then(() => {
            this.$router.push({ name: 'InterventionList' });
          });
        } else {
          axios.post('/api/interventions', this.intervention).then(() => {
            this.$router.push({ name: 'InterventionList' });
          });
        }
      }
    },
    created() {
      this.fetchIntervention();
    }
  };
  </script>
  