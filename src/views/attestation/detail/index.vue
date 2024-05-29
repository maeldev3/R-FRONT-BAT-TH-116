
<template>
  <div class="container mt-4">
    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border" role="status" aria-hidden="true"></div>
      </div>
    </div>
    <div v-else>
      <div class="card">
        <div class="card border"> 
          <div class="card-header bg-light"> <h5 class="card-title">{{ attestation.nom_site }}</h5>
        </div>
      </div>
        <div class="card-body">
          <div class="row">
            <div class="col-md-6">
              <span class="font-weight-bold">Informations générales</span><br />

              <p class="card-text">

                <div class="row"> 
                  <div class="col-sm-4">
                    <span class="label-text">Date d'engagement:</span>
                  </div>
                  <div class="col-sm-8">
                    <span class="value-text">{{ attestation.date_engagement }}</span>
                  </div>

                  <div class="col-sm-4">
                    <span class="label-text">Date de preuve:</span>
                  </div>
                  <div class="col-sm-8">
                    <span class="value-text">{{ attestation.date_preuve }}</span>
                  </div>

                </div>

                <span class="label-text">Référence de la facture:</span> <span class="value-text">{{ attestation.reference_facture }}</span><br />
                <span class="label-text font-weight-bold">Nom du site:</span> <span class="value-text">{{ attestation.nom_site }}</span><br />
                <span class="label-text">Adresse des travaux:</span> <span class="value-text">{{ attestation.adresse_travaux }}</span><br />
                <span class="label-text">Complément d'adresse:</span> <span class="value-text">{{ attestation.complement_adresse }}</span><br />
                <span class="label-text">Code postal:</span> <span class="value-text">{{ attestation.code_postal }}</span><br />
                <span class="label-text">Ville:</span> <span class="value-text">{{ attestation.ville }}</span>
              </p>
            </div>
            <div class="col-md-6">
              <p class="card-text">
                <span class="label-text">Bâtiment résidentiel:</span> <span class="badge bg-primary">{{ attestation.batiment_residentiel ? 'Oui' : 'Non' }}</span><br />
                <span class="label-text">Type de logement:</span> <span class="value-text">{{ attestation.type_logement }}</span><br />
                <span class="label-text">Chauffe-eau existant:</span> <span class="badge bg-primary">{{ attestation.chauffe_eau_exist ? 'Oui' : 'Non' }}</span><br />
                <span class="label-text">Achat et mise en place neuf:</span> <span class="badge bg-primary">{{ attestation.achat_mise_en_place_neuf ? 'Oui' : 'Non' }}</span><br />
                <span class="label-text">Dispositif classé A:</span> <span class="badge bg-primary">{{ attestation.dispositif_classe_a ? 'Oui' : 'Non' }}</span><br />
                <span class="label-text">Taille du chauffe-eau:</span> <span class="value-text">{{ attestation.taille_chauffe_eau }}</span><br />
                <span class="label-text">Sonde de température:</span> <span class="badge bg-primary">{{ attestation.sonde_temperature ? 'Oui' : 'Non' }}</span><br />
                <span class="label-text">Service d'analyse des données:</span> <span class="badge bg-primary">{{ attestation.service_analyse_donnees ? 'Oui' : 'Non' }}</span><br />
                <span class="label-text">Équipement de pilotage:</span> <span class="badge bg-primary">{{ attestation.equipement_pilotage ? 'Oui' : 'Non' }}</span><br />
                <span class="label-text">Mesure de consommation:</span> <span class="badge bg-primary">{{ attestation.mesure_consommation ? 'Oui' : 'Non' }}</span><br />
                <span class="label-text">Marque du système:</span> <span class="value-text">{{ attestation.marque_systeme }}</span><br />
                <span class="label-text">Référence du système:</span> <span class="value-text">{{ attestation.reference_systeme }}</span><br />
                <span class="label-text">Zone climatique:</span> <span class="value-text">{{ attestation.zone_climatique }}</span><br />
                <span class="label-text">Certificats kWh Cumac:</span> <span class="badge bg-danger">{{ attestation.certificats_kwh_cumac }}</span>
              </p>
              <div>
                <span class="text-warning">Utilisateur effectuer tâche:</span>
                <span v-if="attestation.assigned_user" class="value-text mr-2">{{ attestation.assigned_user.name }} {{ attestation.assigned_user.firstname }}</span>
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
  const attestation = ref({});
  const isLoading = ref(true);
  
  onMounted(async () => {
    console.log('test');
    const id = route.params.id;
    console.log('id',id);

    try {
      const response = await apiClient.get(`/operations/${id}`);
      console.log('response.data',response.data);
      attestation.value = response.data;
    } catch (error) {
      console.error('Erreur lors de la récupération de l\'attestation:', error);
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
  .card-header {
    background-color: #17a2b8;
    color: white;
  }
  .label-text {
  font-weight: bold;
  color: #007bff; /* Couleur bleue, vous pouvez changer selon vos préférences */
}
.value-text {
  color: #000; /* Couleur noire par défaut pour les valeurs */
}
  </style>



  