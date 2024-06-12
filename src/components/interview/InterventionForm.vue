
<!-- <template>
  <div class="container mt-5 mb-5">
  <h1>Attribuer une Tâche</h1>

  <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
    </div>
    <div v-else>
  <form @submit.prevent="handleSubmit" class="task-form">
    <div class="form-row">
      <div class="form-group col-md-6">
        <label for="name">Nom d'intervention : <span class="text-danger">*</span></label>
        <input type="text" id="name" class="form-control" v-model="form.name" required>
      </div>
      <div class="form-group col-md-6">
        <label for="vehicle">Véhicule :</label>
        <input type="text" id="vehicle" class="form-control" v-model="form.vehicle">
      </div>
    </div>

    <div class="form-group">
      <label for="date">Date d'Intervention :</label>
      <input type="date" required id="date" class="form-control" v-model="form.date">
    </div>

    <div class="form-group">
      <label for="materiel">Matériel Requis :</label>
      <textarea id="materiel" class="form-control" rows="3" v-model="form.materiel"></textarea>
    </div>

    <div class="form-row">
      <div class="form-group col-md-6">
        <label for="assignedUser">Technicien Assigné :<span class="text-danger">*</span></label>
        <select id="assignedUser" class="form-control form-select" v-model="form.user_id" required>
          <option v-for="user in users" :key="user.id" :value="user.id">{{ user.name }}</option>
        </select>
      </div>
      <div class="form-group col-md-6">
        <label for="client">Client : <span class="text-danger">*</span></label>
        <select id="client" class="form-control form-select" v-model="form.customer_id" required>
          <option v-for="customer in customers" :key="customer.id" :value="customer.id">{{ customer.name }}</option>
        </select>
      </div>
    </div>

    <div class="form-group">
      <label for="autre">Informations Complémentaires :</label>
      <textarea id="autre" class="form-control" rows="3" v-model="form.autre"></textarea>
    </div>

    <button type="submit" class="btn btn-primary mb-5" :disabled="isSubmitting">
      <span v-if="!isSubmitting">Créer</span>
      <span v-else>
        <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
        Envoi en Cours...
      </span>
    </button>
  </form>
</div>
</div>

</template> -->



<template>
  <div class="container">
    <h4 class="text-center">Attribuer une Tâche</h4>

    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
    </div>
    <div v-else>
      <form @submit.prevent="handleSubmit" class="task-form">
        <div class="form-row">
          <div class="form-group col-md-6">
            <label for="name">Nom d'intervention : <span class="text-danger">*</span></label>
            <input type="text" id="name" class="form-control" v-model="form.name" required>
          </div>
          <div class="form-group col-md-6">
            <label for="vehicle">Véhicule :</label>
            <input type="text" id="vehicle" class="form-control" v-model="form.vehicle">
          </div>
        </div>

        <div class="form-group">
          <label for="date">Date d'Intervention :</label>
          <input type="date" required id="date" class="form-control" v-model="form.date">
        </div>

        <div class="form-group">
          <label for="materiel">Matériel Requis :</label>
          <textarea id="materiel" class="form-control" rows="3" v-model="form.materiel"></textarea>
        </div>

        <div class="form-row">
          <div class="form-group col-md-6">
            <label for="assignedUser">Technicien Assigné :<span class="text-danger">*</span></label>
            <select id="assignedUser" class="form-control form-select" v-model="form.user_id" required>
              <option v-for="user in users" :key="user.id" :value="user.id">{{ user.name }}</option>
            </select>
          </div>
          <div class="form-group col-md-6">
            <label for="client">Client : <span class="text-danger">*</span></label>
            <select id="client" class="form-control form-select" v-model="form.customer_id" required>
              <option v-for="customer in customers" :key="customer.id" :value="customer.id">{{ customer.name }}</option>
            </select>
          </div>
        </div>

        <div class="form-group">
          <label for="autre">Informations Complémentaires :</label>
          <textarea id="autre" class="form-control" rows="3" v-model="form.autre"></textarea>
        </div>

        <button type="submit" class="btn btn-primary mb-5" :disabled="isSubmitting">
          <span v-if="!isSubmitting">Créer</span>
          <span v-else>
            <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
            Envoi en Cours...
          </span>
        </button>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue';
import { apiClient } from "@/config/api.config"; // Assuming apiClient is imported
import { useRouter } from 'vue-router'; // Import `useRouter`

const router = useRouter(); 
const isLoading = ref(false); // Set to true initially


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
  console.log('test');
  isLoading.value = true // Set to true initially

  const userResponse = await apiClient.get('/users');
  users.value = userResponse.data;

  const customerResponse = await apiClient.get('/customer/select');
  customers.value = customerResponse.data;

   isLoading.value = false // Set to true initially


});

const handleSubmit = async () => {
  isSubmitting.value = true; // Show loading indicator
  try {
    const response = await apiClient.post('/interventions', form.value);
    console.log('Created interview:', response.data);
    router.push('/interview'); // Redirect to success page
    resetForm(); // Clear the form after submission
  } catch (error) {
    console.error('Error creating interview:', error);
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
h4.text-center.mt-5 {
  font-size: 2rem; /* Base font size */
}

.form-row {
  flex-wrap: wrap; /* Wrap form elements on smaller screens */
  margin-right: -5px; /* Remove horizontal spacing for better alignment */
  margin-left: -5px; /* Remove horizontal spacing for better alignment */
}

.form-group.col-md-6 {
  flex: 0 0 50%; /* Ensure even distribution on smaller screens */
  padding: 5px; /* Add some padding for better separation */
}

@media (max-width: 768px) {
  .form-group {
    margin-bottom: 1rem; /* Adjust spacing for stacked elements */
  }
  h4.text-center.mt-5 {
    font-size: 0.5rem; /* Smaller font size for mobile */
  }
}
  .container {
    max-width: 800px;
    margin: 0 auto;
  }
  
  .task-form {
  border: 1px solid #ddd;
  padding: 20px;
  border-radius: 4px;
}

.form-group {
  margin-bottom: 15px;
}

.form-control {
  border-color: #ccc;
}

.btn-primary {
  background-color: #007bff;
  border-color: #007bff;
}
  
  </style>