<template>
  <div>
    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
    </div>
    <div v-else class="mb-4 d-flex justify-content-center">
      <div class="card shadow-sm" v-if="intervention" style="width: 22rem;">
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
          <ul class="list-group list-group-flush">
            <li class="list-group-item">Réference : {{ intervention.ref }}</li>
            <li class="list-group-item">Client: {{ intervention.customer ? intervention.customer.name :'' }}</li>
            <li class="list-group-item">Montant: {{ intervention.montant }}</li>
            <li class="list-group-item">Quantité main d'oeuvre: {{ intervention.qtt_main_doeuvre }}</li>
            <li class="list-group-item">Date début: {{ intervention.date_debut }}</li>
            <li class="list-group-item">cumac: {{ intervention.cumac }}</li>
            <li v-if="intervention.email" class="list-group-item">Email: {{ intervention.email }}</li>
            <li class="list-group-item">Status : {{ intervention.status_attestation }}</li>
          </ul>
        </div>
        <div class="card-footer d-flex justify-content-between align-items-center">
          <small class="text-muted">Intervention ID: {{ intervention.id }}</small>
        </div>
      </div>
    </div>
  </div>
</template>


<script setup>
import { ref, onMounted } from 'vue';
import { apiClient } from "@/config/api.config";
import { useRouter, useRoute } from 'vue-router';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Détail intervention' });

const intervention = ref({});
const router = useRouter();
const route = useRoute();
const isLoading = ref(false); // Set to true initially

const fetchIntervention = async () => {
  const id = route.params.id;
  isLoading.value = true; 

  try {
    const response = await apiClient.get(`/interventions/${id}`);
    console.log('response',response.data);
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