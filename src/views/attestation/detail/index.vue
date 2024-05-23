<template>
    <div class="container mt-4">
      <div v-if="isLoading">
        <div class="d-flex justify-content-center mt-5">
          <div class="spinner-border" role="status" aria-hidden="true"></div>
        </div>
      </div>
      <div v-else>
        <div class="card">
          <div class="card-header bg-info text-white">
            <h5 class="card-title">{{ attestation.nom_site }}</h5>
          </div>
          <div class="card-body">
            <p class="card-text">
              <strong>Date d'engagement:</strong> {{ attestation.date_engagement }}<br />
              <strong>Date de preuve:</strong> {{ attestation.date_preuve }}<br />
              <strong>Référence de la facture:</strong> {{ attestation.reference_facture }}<br />
              <strong>Nom du site:</strong> {{ attestation.nom_site }}<br />
              <strong>Adresse des travaux:</strong> {{ attestation.adresse_travaux }}<br />
              <strong>Complément d'adresse:</strong> {{ attestation.complement_adresse }}<br />
              <strong>Code postal:</strong> {{ attestation.code_postal }}<br />
              <strong>Ville:</strong> {{ attestation.ville }}<br />
              <strong>Bâtiment résidentiel:</strong> {{ attestation.batiment_residentiel ? 'Oui' : 'Non' }}<br />
              <strong>Type de logement:</strong> {{ attestation.type_logement }}<br />
              <strong>Chauffe-eau existant:</strong> {{ attestation.chauffe_eau_exist ? 'Oui' : 'Non' }}<br />
              <strong>Achat et mise en place neuf:</strong> {{ attestation.achat_mise_en_place_neuf ? 'Oui' : 'Non' }}<br />
              <strong>Dispositif classé A:</strong> {{ attestation.dispositif_classe_a ? 'Oui' : 'Non' }}<br />
              <strong>Taille du chauffe-eau:</strong> {{ attestation.taille_chauffe_eau }}<br />
              <strong>Sonde de température:</strong> {{ attestation.sonde_temperature ? 'Oui' : 'Non' }}<br />
              <strong>Service d'analyse des données:</strong> {{ attestation.service_analyse_donnees ? 'Oui' : 'Non' }}<br />
              <strong>Équipement de pilotage:</strong> {{ attestation.equipement_pilotage ? 'Oui' : 'Non' }}<br />
              <strong>Mesure de consommation:</strong> {{ attestation.mesure_consommation ? 'Oui' : 'Non' }}<br />
              <strong>Marque du système:</strong> {{ attestation.marque_systeme }}<br />
              <strong>Référence du système:</strong> {{ attestation.reference_systeme }}<br />
              <strong>Zone climatique:</strong> {{ attestation.zone_climatique }}<br />
              <strong>Certificats kWh Cumac:</strong> {{ attestation.certificats_kwh_cumac }}
            </p>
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
    const id = route.params.id;
    try {
      const response = await apiClient.get(`/operations/${id}`);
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
  </style>
  