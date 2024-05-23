<template>
  <div class="container">
    <div class="row mb-4">
      <div class="col-md-6">
        <h2>Liste des attestations sur l'honneur</h2>
      </div>
      <div class="col-md-6 text-right">
        <router-link to="/attestation/add" class="btn btn-primary" type="button">Ajouter</router-link>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border" role="status" aria-hidden="true"></div>
      </div>
    </div>

    <div v-else-if="operations.length > 0">
      <div class="row">
        <div v-for="(operation) in operations" :key="operation.id" class="col-md-6 mb-4">
          <div class="card shadow-sm border-0">
            <div class="card-header bg-primary text-white">
              <h5 class="card-title">{{ operation.nom_site }}</h5>
            </div>
            <div class="card-body">
              <p class="card-text">
                <strong>Date d'engagement:</strong> {{ operation.date_engagement }}<br />
                <strong>Date de preuve:</strong> {{ operation.date_preuve }}<br />
                <strong>Type de logement:</strong> {{ operation.type_logement }}<br />
                <strong>Taille du chauffe-eau:</strong> {{ operation.taille_chauffe_eau }}<br />
                <strong>Zone climatique:</strong> {{ operation.zone_climatique }}<br />
                <strong>Certificats kWh Cumac:</strong> {{ operation.certificats_kwh_cumac }}
              </p>
              <button class="btn btn-info btn-sm" @click="handleViewOperation(operation.id)">Voir détails</button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-else>
      <p>Aucune attestation trouvée.</p>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";

const router = useRouter();
const operations = ref([]);
const isLoading = ref(false);

onMounted(async () => {
  isLoading.value = true;
  try {
    const response = await apiClient.get('/operations');
    console.log('response',response.data);
    operations.value = response.data;
  } catch (error) {
    console.error('Erreur lors de la récupération des opérations:', error);
  } finally {
    isLoading.value = false;
  }
});

const handleViewOperation = (id) => {
  router.push(`/attestation/detail/${id}`);
};
</script>

<style scoped>
.spinner-border {
  width: 3rem;
  height: 3rem;
}
.card-header {
  background-color: #007bff; /* Couleur principale pour l'en-tête */
  color: white;
}
.card {
  border-radius: 0.75rem; /* Arrondir les coins des cartes */
  overflow: hidden;
}
.card-body {
  padding: 1.25rem;
}
.card-body p {
  margin-bottom: 0;
}
.card-text {
  line-height: 1.5;
}
.btn-info {
  background-color: #17a2b8; /* Couleur d'information pour le bouton */
  border: none;
}
.btn-info:hover {
  background-color: #138496; /* Teinte plus foncée pour le survol */
}
.card {
  margin-bottom: 1.5rem;
}
.shadow-sm {
  box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
}
.border-0 {
  border: none;
}
</style>
