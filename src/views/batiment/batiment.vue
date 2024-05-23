
<!-- 
<template>
  <div class="container mt-5">
    <h2>Liste des Informations</h2>
    <div class="row">
      <div v-for="item in buildings" :key="item.id" class="col-md-6 mb-4">
        <div class="card">
          <div class="card-body">
            <h5 class="card-title">{{ item.nom_site }}</h5>
            <p class="card-text">
              <strong>Adresse des travaux:</strong> {{ item.adresse_travaux }}<br>
              <strong>Complément d'adresse:</strong> {{ item.complement_adresse }}<br>
              <strong>Code postal:</strong> {{ item.code_postal }}<br>
              <strong>Ville:</strong> {{ item.ville }}<br>
              <strong>Bâtiment tertiaire:</strong> {{ item.batiment_tertiaire ? 'Oui' : 'Non' }}<br>
              <strong>Opération Concernant:</strong> {{ item.operation_concernant }}<br>
              <strong>Classe C:</strong> {{ item.classe_c ? 'Oui' : 'Non' }}<br>
              <strong>Secteur d'activité:</strong> {{ item.secteur_activite }}<br>
              <strong>Surface chauffage:</strong> {{ item.surface_chauffage }}<br>
              <strong>Surface eau chaude sanitaire:</strong> {{ item.surface_eau_chaude_sanitaire }}<br>
              <strong>Surface refroidissement climatisation:</strong> {{ item.surface_refroidissement_climatisation }}<br>
              <strong>Surface éclairage:</strong> {{ item.surface_eclairage }}<br>
              <strong>Surface auxiliaires:</strong> {{ item.surface_auxiliaires }}<br>
              <strong>Classe norme:</strong> {{ item.classe_norme }}<br>
              <strong>Marque système:</strong> {{ item.marque_systeme }}<br>
              <strong>Référence système:</strong> {{ item.reference_systeme }}<br>
              <strong>Zone climatique:</strong> {{ item.zone_climatique }}<br>
              <strong>Certificat chauffage:</strong> {{ item.certificat_chauffage }}<br>
              <strong>Certificat eau chaude sanitaire:</strong> {{ item.certificat_eau_chaude_sanitaire }}<br>
              <strong>Certificat refroidissement climatisation:</strong> {{ item.certificat_refroidissement_climatisation }}<br>
              <strong>Certificat éclairage:</strong> {{ item.certificat_eclairage }}<br>
              <strong>Certificat auxiliaire:</strong> {{ item.certificat_auxiliaire }}<br>
              <strong>Total certificats:</strong> {{ item.total_certificats }}<br>
            </p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template> -->



<!-- <template>
  <div class="container mt-5">
    <h2>Liste des Informations Batiment</h2>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center align-items-center">
        <div class="spinner-border text-primary" role="status">
          <span class="sr-only">Chargement en cours...</span>
        </div>
      </div>
    </div>

    <div v-else>
      <div class="row">
        <div v-for="item in buildings" :key="item.id" class="col-md-6 mb-4">
          <div class="card">
            <div class="card-body">
              <h5 class="card-title">{{ item.nom_site }}</h5>
              <p class="card-text">
                <strong>Adresse:</strong> {{ item.adresse_travaux }}<br>
                <strong>Code postal:</strong> {{ item.code_postal }}<br>
                <strong>Ville:</strong> {{ item.ville }}<br>
                <strong>Type de bâtiment:</strong> {{ item.batiment_tertiaire ? 'Tertiaire' : 'Autre' }}<br>
                <strong>Opération:</strong> {{ item.operation_concernant }}<br>
                <strong>Classe C:</strong> {{ item.classe_c ? 'Oui' : 'Non' }}<br>
                <strong>Surface totale:</strong> {{ item.surface_chauffage + item.surface_eau_chaude_sanitaire + item.surface_refroidissement_climatisation + item.surface_eclairage + item.surface_auxiliaires }} m²<br>
                <strong>Classe norme:</strong> {{ item.classe_norme }}<br>
                <strong>Zone climatique:</strong> {{ item.zone_climatique }}<br>
                <span class="text-warning">Assigned User:</span> <span class="value-text">{{ getAssignedUserName(item.user_id) }}</span>

              </p>
              <div class="form-group">
                <label for="userSelect">Assign User:</label>
                <select v-model="selectedUser[item.id]" @change="assignUser(item.id)" class="form-control" id="userSelect">
                  <option disabled value="">Select User</option>
                  <option v-for="user in users" :value="user.id" :key="user.id">{{ user.name }}</option>
                </select>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template> -->




<template>
  <div class="container mt-5">
    <div class="row mb-4">
      <div class="col-md-6">
        <h2>Liste des Informations Bâtiment</h2>
      </div>
      <div class="col-md-6 text-right">
        <router-link to="/building/add" class="btn btn-primary" type="button">Ajouter</router-link>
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
      <div class="row">
        <div v-for="item in buildings" :key="item.id" class="col-md-6 mb-4">
          <div class="card building-card"> <div class="card-body d-flex flex-column justify-content-between"> <div>
                <h5 class="card-title">{{ item.nom_site }}</h5>
                <p class="card-text">
                  <strong>Adresse:</strong> {{ item.adresse_travaux }}<br>
                  <strong>Code postal:</strong> {{ item.code_postal }}<br>
                  <strong>Ville:</strong> {{ item.ville }}<br>
                  <strong>Type de bâtiment:</strong> {{ item.batiment_tertiaire ? 'Tertiaire' : 'Autre' }}<br>
                  <strong>Opération:</strong> {{ item.operation_concernant }}<br>
                  <strong>Classe C:</strong> {{ item.classe_c ? 'Oui' : 'Non' }}<br>
                  <strong>Surface totale:</strong> {{ item.surface_chauffage + item.surface_eau_chaude_sanitaire + item.surface_refroidissement_climatisation + item.surface_eclairage + item.surface_auxiliaires }} m²<br>
                  <strong>Classe norme:</strong> {{ item.classe_norme }}<br>
                  <strong>Zone climatique:</strong> {{ item.zone_climatique }}<br>
                  <span class="text-warning">Assigned User:</span> <span class="value-text">{{ getAssignedUserName(item.user_id) }}</span>
                </p>
              </div>
              <div class="d-flex justify-content-between mt-auto"> <div class="form-group mb-0">
                  <select v-model="selectedUser[item.id]" @change="assignUser(item.id)" class="form-control" id="userSelect">
                    <option disabled value="">Select User</option>
                    <option v-for="user in users" :value="user.id" :key="user.id">{{ user.name }}</option>
                  </select>
                </div>
                <router-link :to="'/building/' + item.id" class="btn btn-primary">Voir détails</router-link>  </div>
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
</style>
