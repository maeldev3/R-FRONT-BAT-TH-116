<template>
  <div class="ml-5 mr-5">
    <div class="row mb-4 bt-info-iformation">
  <div class="col-12 d-flex flex-column align-items-center">
    <h4 class="building-list-title">
      Liste des Informations Bâtiment
      <span class="text-muted">(Gestion durable)</span>
    </h4>
    <span class="building-list-slogan text-muted">Optimisez l'efficacité énergétique de vos bâtiments</span>
  </div>
  <div class="col-12 d-flex justify-content-end mt-4"> <router-link to="/building/add" class="btn btn-xs btn-primary" type="button">Ajouter Bâtiment</router-link>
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
              


                <div class="card-text" v-if="item.adresse_travaux">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Adresse:</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ item.adresse_travaux }}</small>
                </p>
              </div>

                <div class="card-text" v-if="item.code_postal">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Code postal:</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ item.code_postal }}</small>
                </p>
              </div>

                

                
                <div class="card-text" v-if="item.ville">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Ville :</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ item.ville }}</small>
                </p>
              </div>


                <div class="card-text" v-if="item.operation_concernant">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Opération :</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ item.operation_concernant }}</small>
                </p>
              </div>



                <div class="card-text" v-if="item.operation_concernant">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Classe C:</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ item.classe_c ? 'Oui' : 'Non' }}</small>
                </p>
              </div>

                <div class="card-text">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Surface totale:</span>
                  <small style="white-space: nowrap; overflow: hidden;" class="badge bg-primary">{{ item.surface_chauffage +
                  item.surface_eau_chaude_sanitaire + item.surface_refroidissement_climatisation +
                  item.surface_eclairage + item.surface_auxiliaires }} m²</small>
                </p>
              </div>


                

                <div class="card-text" v-if="item.classe_norme">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Classe norme:</span>
                  <small style="white-space: nowrap; overflow: hidden;" class="badge bg-primary">{{ item.classe_norme  }} </small>
                </p>
              </div>


                <div class="card-text" v-if="item.zone_climatique">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Zone climatique:</span>
                  <small style="white-space: nowrap; overflow: hidden;" class="badge bg-primary">{{ item.zone_climatique}}</small>
                </p>
              </div>

                <span class="text-muted">Assigned User:</span> 
                <span class="value-text">{{
                  getAssignedUserName(item.user_id) }}</span>
              
            </div>

            <div class="card-footer">
              <div class="d-flex">
                <div class="col-md-9">

                
                <select v-model="selectedUser[item.id]" @change="assignUser(item.id)"
                  class="form-control form-select-sm " id="userSelect">
                  <option disabled value="">Sélectionnez un utilisateur</option>
                  <option v-for="user in users" :value="user.id" :key="user.id">{{ user.name }}</option>
                </select>
              </div>
                <div class="col-md-2">
                  <router-link :to="'/building/' + item.id" class="btn btn-info">Détails</router-link>
                </div>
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
import { showMessage } from "@/services/swal";
import { useMeta } from '@/composables/use-meta';
  useMeta({ title: 'Bâtiment' });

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
/* .card {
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
    flex-wrap: wrap; 
  }

  .col-md-6 {
    flex: 1 0 100%; 
  }
}

 */
 .btn{
  margin-top: 0 !important;
 }

</style>
