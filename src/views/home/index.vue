
<template>
  <div class="dashboard">
    <h1>Tableau de Bord Administrateur Bâtiment</h1>
    <h1>Tâche utilisateur</h1>
    <div v-if="isLoading">
      <p>Chargement en cours...</p>
    </div>

   
    <div v-else>
      <div class="card" v-if="buildingCount" :class="{ 'building-count': buildingCount.value > 0, 'user-count': userCount.value > 0 }">
        <h3>Nombre de Bâtiments</h3>
        <p>{{ buildingCount }}</p>
      </div>

      <div class="card" v-if="userCount" :class="{ 'building-count': buildingCount.value > 0, 'user-count': userCount.value > 0 }">
        <h3>Nombre d'Utilisateurs</h3>
        <p>{{ userCount }}</p>
      </div>

      
      <div class="row row-cols-md-2 row-cols-lg-3">
      <div v-for="intervention in interventions" :key="intervention.id" class="col mb-4">
        <div class="card shadow-sm border-intervention-status">
          <div class="card-header d-flex justify-content-between align-items-center bg-intervention-status" :class="{ 'bg-warning': intervention.status === 'Pending', 'bg-info': intervention.status === 'InProgress', 'bg-success': intervention.status === 'Completed', 'bg-danger': intervention.status === 'Cancelled' }">
            <h5 class="card-title m-0">{{ intervention.name }}</h5>
            <span class="badge bg-light rounded-pill">{{ intervention.status }}</span>
          </div>
          <div class="card-body text-muted">
            <p class="card-text"><strong>Nature of Work:</strong> {{ intervention.nature_travaux }}</p>
            <p class="card-text"><strong>Superficie:</strong> {{ intervention.superficie }}</p>
            <p class="card-text"><strong>Date/Time:</strong> {{ intervention.date_heure_intervation }}</p>
            <p class="card-text"><strong>Address:</strong> {{ intervention.address }}</p>
            <p class="card-text"><strong>Materiel:</strong> {{ intervention.materiel }}</p>
            <p class="card-text"><strong>Vehicule:</strong> {{ intervention.vehicule }}</p>

            <hr class="mt-3 mb-2 bg-intervention-status">
            <h6 class="card-subtitle mb-2">Information Client</h6>
            <p class="card-text"><strong>Nom Client:</strong> {{ intervention.customer.name }}</p>
            <p class="card-text"><strong>Profession:</strong> {{ intervention.customer.profession }}</p>
          
            <hr class="mt-3 mb-2 bg-intervention-status">
            <h6 class="card-subtitle mb-2">Fiche Technichien </h6>
            <p class="card-text"><strong>Technicien:</strong> {{ intervention.user.name }} {{ intervention.user.firstname }}</p>
          
          </div>
          <div class="card-footer d-flex justify-content-between align-items-center">
            <small class="text-muted">Intervention ID: {{ intervention.id }}</small>
            <div class="btn-group">
              <router-link  v-if="intervention.status !== 'Completed'" class="btn mr-1 btn-sm btn-primary" :to="`/interview/form/edit/${intervention.id}`"><i class="fas fa-edit"></i></router-link>
              <router-link  class="btn mr-1 btn-sm btn-danger" @click="deleteIntervention(intervention.id)"><i class="fas fa-trash-alt"></i></router-link>
                            <!-- <router-link :to="`/attestation/add/${intervention.id}`" v-if="intervention.status !== 'Completed'" class="btn btn-sm btn-success" >Gerer</router-link> -->
                            <router-link
                :to="intervention.status !== 'Completed' ? `/attestation/add/${intervention.id}` : ''"
                v-if="intervention.status !== 'Completed'"
                class="btn btn-sm btn-success"
              >
                Gerer
              </router-link>
            </div>
          </div>
        </div>
      </div>

    </div>

    </div>
  
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";

const isLoading = ref(false);
const userCount = ref({});
const buildingCount = ref({});
const interventions = ref([]);

onMounted(async () => {
  isLoading.value = true;
  try {
    const temp = await apiClient.get('/counts');
    const userResponse = await apiClient.get('/user');
    console.log('userResponse',userResponse)
    buildingCount.value = temp.data.buildingCount;
    userCount.value = temp.data.userCount;
    interventions.value = userResponse.data.interventions;
  } catch (error) {
    console.error('Erreur lors de la récupération des counts:', error);
  } finally {
    isLoading.value = false;
  }
});
</script>

<style scoped>
.dashboard {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-around;
  margin: 20px;
}

.card {
  padding: 15px;
  border: 1px solid #ddd;
  border-radius: 5px;
  margin: 10px;
  text-align: center;
}

.card p {
  font-size: 20px;
  font-weight: bold;
  color: #333; /* Adjust color as desired */
}

/* Conditional styling for building and user counts */
.building-count {
  color: #007bff; /* Blue for building count */
}

.user-count {
  color: #28a745; /* Green for user count */
}
</style>
