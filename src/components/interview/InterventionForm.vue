

<template>
  <div class="container mt-5 mb-5">
    <h1>Assigner une tâche à ce technicien</h1>

    <form @submit.prevent="handleSubmit" class="task-form">
      <div class="form-group">
        <label for="vehicle">Véhicule:</label>
        <input type="text" id="vehicle" class="form-control" v-model="form.vehicule" required>
      </div>
      <div class="form-group">
        <label for="name">Nom:</label>
        <input type="text" id="name" class="form-control" v-model="form.name" required>
      </div>
      <div class="form-group">
        <label for="date">Date:</label>
        <input type="date" id="date" class="form-control" v-model="form.date" required>
      </div>
      <div class="form-group">
        <label for="autre">Autres informations:</label> <textarea id="autre" class="form-control" rows="3" v-model="form.autre"></textarea>
      </div>
      <div class="form-group">
        <label for="materiel">Matériel:</label>
        <textarea id="materiel" class="form-control" rows="3" v-model="form.materiel"></textarea>
      </div>
      <div class="form-group">
        <label for="assignedUser">Technicien:</label>
        <select id="assignedUser" class="form-control form-select" v-model="form.user_id" required>
          <option v-for="user in users" :key="user.id" :value="user.id">{{ user.name }}</option>
        </select>
      </div>
      <div class="form-group">
        <label for="client">Client:</label>
        <select id="client" class="form-control form-select" v-model="form.customer_id" required>
          <option v-for="customer in customers" :key="customer.id" :value="customer.id">{{ customer.name }}</option>
        </select>
      </div>
      <button type="submit" class="btn btn-primary mb-5" :disabled="isSubmitting">
        <span v-if="!isSubmitting">Créer</span>
        <span v-else>
          <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
          Envoi en cours...
        </span>
      </button>
    </form>
  </div>
</template>


   


<script setup>
import { ref, reactive, onMounted } from 'vue';
import { apiClient } from "@/config/api.config"; // Assuming apiClient is imported

const form = ref({
  vehicule: '',
  name: '',
  date: '',
  autre: '',
  materiel: '',
  user_id: null,
  customer_id: null,
});
const users = ref([]);
const customers = ref([]);
const isSubmitting = ref(false);

onMounted(async () => {
  const userResponse = await apiClient.get('/users');
  users.value = userResponse.data;

  const customerResponse = await apiClient.get('/customer/select');
  customers.value = customerResponse.data;
});

const handleSubmit = async () => {
  isSubmitting.value = true; // Show loading indicator
  try {
    const response = await apiClient.post('/intervation', form.value);
    console.log('Created task:', response.data);
    resetForm(); // Clear the form after submission
  } catch (error) {
    console.error('Error creating task:', error);
  } finally {
    isSubmitting.value = false; // Hide loading indicator
  }
};

const resetForm = () => {
  form.value = {
    name:'',
    vehicule: '',
    name: '',
    date: '',
    autre: '',
    materiel: '',
    user_id: null,
    customer_id: null,
  };
};
</script>
  <style scoped>
  .container {
    max-width: 800px;
    margin: 0 auto;
  }
  
  
  </style>