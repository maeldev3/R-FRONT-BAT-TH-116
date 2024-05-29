

<template>
  <div class="col-md-4 mb-4 d-flex justify-content-center">
    <div   class="card shadow-sm" v-if="intervention && !isLoading" style="width: 22rem;"> 
      <div class="card-body">
        <h5 class="card-title">{{ intervention.name }}</h5>
        <p class="card-text">
          <span class="badge bg-intervention-status" :class="{
            'bg-warning': intervention.status === 'Pending',
            'bg-info': intervention.status === 'InProgress',
            'bg-success': intervention.status === 'Completed',
            'bg-danger': intervention.status === 'Cancelled'
          }">
          {{ intervention.status }}
          </span>
        </p>
        <p class="card-text">User ID: {{ intervention.user_id }}</p>
        <p class="card-text">Customer ID: {{ intervention.customer_id }}</p>
        <p class="card-text">Materiel: {{ intervention.materiel }}</p>
        <p class="card-text">Superficie: {{ intervention.superficie }}</p>
        <p class="card-text">Date: {{ intervention.date_heure_intervation }}</p>
        <p class="card-text">Address: {{ intervention.address }}</p>
        <p class="card-text" v-if="intervention.email">Email: {{ intervention.email }}</p>
        <p class="card-text">Nature of Work: {{ intervention.nature_travaux }}</p>
      </div>

      <div v-if="!isLoading" class="card-footer d-flex justify-content-between align-items-center">
        <small class="text-muted">Intervention ID: {{ intervention.id }}</small>
        <div class="btn-group">
          <router-link class="btn btn-sm btn-primary" :to="{ path: `/interventions/${intervention.id}/edit` }">Edit</router-link>
          <button @click="deleteIntervention" class="btn btn-sm btn-danger">Delete</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { apiClient } from "@/config/api.config";
import { useRouter, useRoute } from 'vue-router';

const intervention = ref({});
const router = useRouter();
const route = useRoute();
const isLoading = ref(true); // Set to true initially

const fetchIntervention = async () => {
  const id = route.params.id;
  try {
    const response = await apiClient.get(`/interventions/${id}`);
    intervention.value = response.data;
  } catch (error) {
    console.error("Error fetching intervention:", error);
  } finally {
    isLoading.value = false; // Set loading flag to false after request
  }
};

const editIntervention = () => {
  // Implement logic to redirect to edit form for the intervention
  // You can use router.push({ path: `/interventions/${intervention.value.id}/edit` })
  console.log("Edit intervention:", intervention.value.id); // For demonstration
};

const deleteIntervention = async () => {
  const id = route.params.id;
  try {
    await apiClient.delete(`/interventions/${id}`);
    router.push({ name: 'InterventionList' }); // Assuming "InterventionList" is a route name
  } catch (error) {
    console.error("Error deleting intervention:", error);
  }
};

onMounted(fetchIntervention);
</script>


<style scoped>
/* Add optional styles for card hover effects, etc. */
.card:hover {
  box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2);
}
</style>