<template>
  <div class="container mb-5">
    <h2><i class="bi bi-building"></i> Détails du Bâtiment</h2>


    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      </div>
    </div>

    <div v-else class="d-flex justify-content-center">
      <div class="col-md-10">
        <div class="card shadow-sm bg-light text-dark mb-4">
          <div class="card-body">
            <h5 class="card-title">{{ building.nom_site }}</h5>
            <p class="card-text">
              <span class="text-muted font-weight-bold mr-1">Date d'engagement:</span> <small>{{ building.date_engagement }}</small> <br>
              <span class="text-muted font-weight-bold mr-1">Date Preuve:</span> <small>{{ building.date_preuve }}</small><br>
              <span class="text-muted font-weight-bold mr-1">Reference Facture:</span> <small> {{ building.reference_facture }} </small><br>
              <span class="text-muted font-weight-bold mr-1">Complement address:</span> <small> {{ building.complement_adresse }}</small><br>


              <span class="text-muted font-weight-bold mr-1">Adresse:</span> <small>{{ building.adresse_travaux }}</small>ll><br>
              <span class="text-muted font-weight-bold mr-1">Code postal:</span> <small>{{ building.code_postal }}</small><br>
              <span class="text-muted font-weight-bold mr-1">Ville:</span> <small>{{ building.ville }}</small><br>
              <span class="text-muted font-weight-bold mr-1">Bâtiment tertiaire:</span> <span class="baddiv>ge bg-primary">{{ building.batiment_tertiaire ? 'Oui' : 'Non' }}</span><br>

              <span class="text-muted font-weight-bold mr-1">Opération:</span> {{ building.operation_concernant }}<br>
              <span class="text-muted font-weight-bold mr-1">Classe C:</span> <span class="badge bg-success">{{ building.classe_c ? 'Oui' : 'Non' }}</span><br>
              <span class="text-muted font-weight-bold mr-1">Secteur d'activité:</span> <span class="badge bg-warning"> {{ building.secteur_activite }}</span> <br>
            </p>

            <h6 class="mt-4">Détails Techniques</h6>
            <div class="row">
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Surface chauffage:</span> {{ building.surface_chauffage }} m²
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Surface eau chaude sanitaire:</span> <span class="badge bg-warning"> {{ building.surface_eau_chaude_sanitaire }} </span> m² 
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Surface refroidissement climatisation:</span> {{ building.surface_refroidissement_climatisation }} m²
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Surface éclairage:</span> {{ building.surface_eclairage }} m²
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Surface auxiliaires:</span> {{ building.surface_auxiliaires }} m²
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Classe norme:</span> <span class="badge bg-warning">  {{ building.classe_norme }}</span>
              </div>
            </div>

            <h6 class="mt-4">Information complémentaire</h6>
            <div class="row">
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Zone climatique:</span>  <span class="badge bg-warning">  {{ building.zone_climatique }} </span>
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Marque système:</span> {{ building.marque_systeme }}
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Référence système:</span> {{ building.reference_systeme }}
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Certificat chauffage:</span> {{ building.certificat_chauffage }}
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Certificat eau chaude sanitaire:</span> <span class="badge bg-danger">  {{ building.certificat_eau_chaude_sanitaire }}</span>
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Certificat refroidissement climatisation:</span> {{ building.certificat_refroidissement_climatisation }}
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Certificat éclairage:</span> {{ building.certificat_eclairage }}
              </div>

              <div class="col-md-6 mb-2">
                <span class="fw-bold">Certificat auxiliaire</span> {{ building.certificat_auxiliaire }}
              </div>
              <div class="col-md-6 mb-2">
                <span class="fw-bold">Total certificats:</span> <span class="badge bg-danger"> {{ building.total_certificats }} </span>
              </div>


              <div>
                <span class="text-warning">Utilisateur effectuer tâche:</span>
                <span v-if="building.assigned_user" class="value-text mr-2">{{ building.assigned_user.name }} {{ building.assigned_user.firstname }}</span>
                <span v-else class="value-text">Utilisateur non assigné</span>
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
import { useRoute } from 'vue-router';
import { apiClient } from '@/config/api.config';

const route = useRoute();
const building = ref({});
const isLoading = ref(true);

onMounted(async () => {
  const id = route.params.id;
  console.log('id',id);

  try {
    const response = await apiClient.get(`/building/${id}`);
    console.log('response.data',response.data);
    building.value = response.data;
  } catch (error) {
    console.error('Erreur lors de la récupération de building:', error);
  } finally {
    isLoading.value = false;
  }
});
</script>

<style scoped>
.spinner-border {
  width: 3rem;
  height: 3rem;
}

</style>
