<template>
  <div class="container">
    <div class="row mb-4 bt-info-iformation">
      <div class="col-md-6 d-flex flex-column align-items-center">
        <h4 class="mr-5 building-list-title">
          Liste des Informations Bâtiment
          <span class="text-muted">(Gestion durable)</span>
        </h4>
        <span class="building-list-slogan text-muted">Optimisez l'efficacité énergétique de vos bâtiments</span>
      </div>
      <div class="col-md-6 d-flex justify-content-center">
        <router-link to="/building/add" class="btn btn-primary" type="button">Ajouter Bâtiment</router-link>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center align-items-center">
        <div class="spinner-border text-primary" role="status">
          <span class="sr-only">Chargement en cours...</span>
        </div>
      </div>
    </div>



    <div v-else>
      <div class="building-list row g-4">
        <div v-for="item in buildings" :key="item.id" class="col-md-6 col-lg-4">
          <div class="card building-card shadow-sm border-info rounded-lg">
            <div class="card-header d-flex justify-content-between align-items-center"
              :class="{ 'bg-info text-white': item.batiment_tertiaire, 'bg-warning text-dark': !item.batiment_tertiaire }">
              <h5 class="card-title mb-0">{{ item.nom_site }}</h5>
              <span class="badge bg-light text-info rounded-pill">{{ item.batiment_tertiaire ? 'Tertiaire' : 'Autre'
                }}</span>
            </div>

            <div class="card-body">
              <p class="card-text">
                <strong>Adresse:</strong> {{ item.adresse_travaux }}<br>
                <strong>Code postal:</strong> {{ item.code_postal }}<br>
                <strong>Ville:</strong> {{ item.ville }}<br>
                <strong>Opération:</strong> {{ item.operation_concernant }}<br>
                <strong>Classe C:</strong> {{ item.classe_c ? 'Oui' : 'Non' }}<br>
                <strong>Surface totale:</strong> <span class="badge bg-primary">{{ item.surface_chauffage +
                  item.surface_eau_chaude_sanitaire + item.surface_refroidissement_climatisation +
                  item.surface_eclairage + item.surface_auxiliaires }} m²</span><br>
                <strong>Classe norme:</strong> {{ item.classe_norme }}<br>
                <strong>Zone climatique:</strong> {{ item.zone_climatique }}<br>
                <span class="text-muted">Assigned User:</span> <span class="value-text">{{
                  getAssignedUserName(item.user_id) }}</span>
              </p>
            </div>

            <div class="card-footer bg-transparent d-flex justify-content-between">
              <div class="form-group mb-0">
                <select v-model="selectedUser[item.id]" @change="assignUser(item.id)"
                  class="form-control form-select-sm" id="userSelect">
                  <option disabled value="">Sélectionnez un utilisateur</option>
                  <option v-for="user in users" :value="user.id" :key="user.id">{{ user.name }}</option>
                </select>
              </div>
              <router-link :to="'/building/' + item.id" class="btn btn-info">Détails</router-link>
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
import { showMessage } from "@/services/swal";

const router = useRouter();
const buildings = ref([]);
const isLoading = ref(false);
const selectedUser = ref({});
const users = ref([]);




onMounted(async () => {
  isLoading.value = true;
  try {
    const response = await apiClient.get('/building');
    buildings.value = response.data;
    // Initialize selectedUser with current assigned user
    buildings.value.forEach(operation => {
      selectedUser.value[operation.id] = operation.user_id || '';
    });
  } catch (error) {
    console.error('Erreur lors de la récupération des opérations:', error);
  } finally {
    isLoading.value = false;
  }

  try {
    const userData = await apiClient.get('/filterUser');
    users.value = userData.data;
  } catch (error) {
    console.error('Erreur lors de la récupération des utilisateurs:', error);
  } finally {
    isLoading.value = false;
  }
});

const handleViewOperation = (id) => {
  router.push(`/building/detail/${id}`);
};

const assignUser = async (buildingId) => {
  try {
    const response = await apiClient.post(`/building/${buildingId}/assign-user`, {
      user_id: selectedUser.value[buildingId]
    });
    showMessage(response.data.message)

    const building = buildings.value.find(op => op.id === buildingId);
    if (building) {
      building.user_id = selectedUser.value[buildingId];
    }
  } catch (error) {
    console.error('Erreur lors de l\'assignation de l\'utilisateur:', error);
  }
};

// Helper function to get the assigned user's name
const getAssignedUserName = (userId) => {
  const user = users.value.find(user => user.id === userId);
  return user ? user.name : 'No user assigned';
};

</script>

<style scoped>
.card {
  background-color: #f8f9fa;
  border-color: #ced4da;
}

.card-title {
  color: #343a40;
}

.card-text {
  color: #6c757d;
}

@media (max-width: 768px) {
  .row {
    flex-wrap: wrap; /* Wrap elements on smaller screens */
  }

  .col-md-6 {
    flex: 1 0 100%; /* 100% width on mobile */
  }
}



</style>
