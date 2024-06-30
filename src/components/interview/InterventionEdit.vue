
<!-- <template>
  <div class="ml-5 mr-5">
  <h1>Attribuer une Tâche</h1>

  <form @submit.prevent="handleSubmit" class="task-form">
    <div class="form-row">
      <div class="form-group col-md-6">
        <label for="name">Nom d'intervention : <span class="text-danger">*</span></label>
        <input type="text" id="name" class="form-control" v-model="form.name" required>
      </div>
      <div class="form-group col-md-6">
        <label for="vehicle">Véhicule :</label>
        <input type="text" id="vehicle" class="form-control" v-model="form.vehicule">
      </div>
    </div>

    <div class="form-group">
      <label for="date">Date d'Intervention :</label>
      <input type="date" id="date" class="form-control" v-model="form.date">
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
      <span v-if="!isSubmitting">Mofifier</span>
      <span v-else>
        <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
        Envoi en Cours...
      </span>
    </button>
  </form>
</div>

</template> -->

<template>
  <div class="">
    <h1>Modifier Intervention</h1>

    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="loader mx-auto"></div>
    </div>
    <div v-else>
      <form @submit.prevent="handleSubmit" class="task-form">

        <div class="form-row">
            <div class="form-group col-md-3">
              <label for="date">Date début :</label>
              <input type="date" id="date" class="form-control" v-model="form.date_debut" required>
            </div>
            <div class="form-group col-md-3">
              <label for="date">Date fin :</label>
              <input type="date" id="date" class="form-control" v-model="form.date_fin" required>
            </div>

            <div class="form-group col-md-3">
              <label for="name">Quantité main d'oeuvre : <span class="text-danger">*</span></label>
              <input type="number" required min="1" id="name" class="form-control" v-model="form.qtt_main_doeuvre">
            </div>

            <div class="form-group col-md-3">
              <label for="vehicle">Motif :</label>
              <input type="text" id="vehicle" class="form-control" v-model="form.motif">
            </div>
          </div>

   

        <div class="form-row">
          <div class="form-group col-md-3">
            <label for="assignedUser">Technicien Assigné :<span class="text-danger">*</span></label>
            <select id="assignedUser" class="form-control form-select" v-model="form.user_id" required>
              <option v-for="user in users" :key="user.id" :value="user.id">{{ user.name }}</option>
            </select>
          </div>
          <div class="form-group col-md-3">
            <label for="client">Client : <span class="text-danger">*</span></label>
            <select id="client" class="form-control form-select" v-model="form.customer_id" required>
              <option v-for="customer in customers" :key="customer.id" :value="customer.id">{{ customer.name }}</option>
            </select>
          </div>

          <div class="form-group col-md-3">
            <label for="vehicle">Montant :</label>
            <input type="number" min="1" id="vehicle" class="form-control" v-model="form.montant">
          </div>
          <div class="form-group col-md-3">
            <label for="vehicle">Quantité Total :</label>
            <input type="number" min="1" id="vehicle" class="form-control" v-model="form.qtt_total">
          </div>

        </div>

        <!-- <div class="form-row">
        <div class="form-group col-md-6">
          <label for="name">Cout Materiel : <span class="text-danger">*</span></label>
          <input type="text" id="name" class="form-control" v-model="form.cout_materiel" required>
        </div>
      </div> -->



        <button type="submit" class="btn btn-primary mb-5" :disabled="isSubmitting">
          <span v-if="!isSubmitting">Modifier</span>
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
import { useRouter, useRoute } from 'vue-router';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Modifier Intervention' });
  
  const router = useRouter();
  const route = useRoute();


  const form = ref({
  motif: '',
  cout_materiel: '',
  date_debut: '',
  date_fin: '',
  qtt_main_doeuvre: null,
  qtt_total: '',
  user_id: null,
  customer_id: null,
  produits: [],
  montant: null
});

const users = ref([]);
const customers = ref([]);
const isSubmitting = ref(false);

onMounted(async () => {
  const userResponse = await apiClient.get('/users');
  users.value = userResponse.data;

  const customerResponse = await apiClient.get('/customer/select');
  customers.value = customerResponse.data;

  const interventionResponse = await apiClient.get(`/interventions/${route.params.id}`);

  console.log('interventionResponse.data;',interventionResponse.data)
   form.value = interventionResponse.data;
});

const handleSubmit = async () => {
  isSubmitting.value = true; // Show loading indicator
  try {
    const response = await apiClient.put(`/interventions/${route.params.id}`, form.value);
    console.log('Updated interview:', response.data);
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