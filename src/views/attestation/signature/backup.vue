<!-- 
<template>
    <div class="container mt-4 mb-5">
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
             
              <div class="row">
                <div class="row">
                  <div class="col-md-6">
                    <label for="">Signature</label>
                    <SignatureComponent
                      width="200"
                      height="100"
                      @signatureSaved="handleSignatureSaved"
                      v-model="signatureData" 
                    />
                    <p v-if="attestationIsSigned">Signature enregistrée</p> 
                  </div>
                  <div class="col-md-6 d-flex justify-content-end align-items-center">
                    <button class="btn btn-primary btn-sm"  @click="saveSignature">Ajouter Signature</button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </template>
    -->
  

    <template>
        <div class="container mt-4 mb-5">
          <div v-if="isLoading">
            <div class="d-flex justify-content-center mt-5">
              <div class="spinner-border" role="status" aria-hidden="true"></div>
            </div>
          </div>
          <div v-else>
            <div class="card attestation-details">
              <div class="card-header bg-primary text-light">
                <h5 class="card-title">{{ attestation.nom_site }}</h5>
              </div>
              <div class="card-body">
                <div class="attestation-details-list">
                  <p class="mb-0">
                    <span class="label-text">Date d'engagement:</span>
                    <span class="value-text">{{ attestation.date_engagement }}</span>
                  </p>
                  <p class="mb-0">
                    <span class="label-text">Date de preuve:</span>
                    <span class="value-text">{{ attestation.date_preuve }}</span>
                  </p>
                  <p class="mb-0">
                    <span class="label-text">Référence de la facture:</span>
                    <span class="value-text">{{ attestation.reference_facture }}</span>
                  </p>
  
                  <p class="mb-0">
                    <span class="label-text">Zone climatique:</span>
                    <span class="value-text">{{ attestation.zone_climatique }}</span>
                  </p>
  
                  <p class="mb-0">
                    <span class="label-text">Certificats kWh Cumac:</span>
                    <span class="value-text">{{ attestation.certificats_kwh_cumac }}</span>
                  </p>
                  </div>
                <div class="row">
                  <div class="col-md-6">
                    </div>
                  <div class="col-md-6">
                    </div>
                </div>
                <div class="row mt-4">
                  <div class="col-md-6">
                    <label for="">Signature</label>
                    
                    <SignatureComponent
                      width="200"
                      height="100"
                      :saveSignature="handleSignatureSaved"
                      :attestationId="attestation.id"
                    />
                    <p v-if="attestationIsSigned">Signature enregistrée</p>
  
                  </div>
                  <div class="col-md-6 d-flex justify-content-end align-items-center">
                    <button class="btn btn-primary btn-sm" @click="addSignature">
                      Ajouter Signature
                    </button>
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
    import SignatureComponent from '@/components/SignatureComponent.vue'; 
    
    const route = useRoute();
    const attestation = ref({});
    const isLoading = ref(true);
    const attestationIsSigned = ref(false);
    const signatureData = ref(null);
    
    const handleSignatureSaved = (svgDataUrl) => {
      console.log('svgDataUrl:', svgDataUrl);
      signatureData.value = svgDataUrl;
    };
    
    onMounted(async () => {
      const id = route.params.id;
    
      try {
        const response = await apiClient.get(`/operations/${id}`);
        attestation.value = response.data;
    
        if (attestation.value.signature) {
          signatureData.value = attestation.value.signature;
          attestationIsSigned.value = true;
        }
      } catch (error) {
        console.error('Erreur lors de la récupération de l\'attestation:', error);
      } finally {
        isLoading.value = false;
      }
    });
    
    const addSignature = async () => {
      try {
        console.log('signatureData.value',signatureData.value)
        // const response = await apiClient.put(`/operations/${attestation.value.id}/save-signature/`, {
        //   signature: signatureData.value,
        // });
    
        // console.log('Signature saved successfully:', response.data);
        // attestationIsSigned.value = true;
      } catch (error) {
        console.error('Error saving signature:', error);
      }
    };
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
      color: #007bff;
    }
    .value-text {
      color: #000;
    }
    .signature-container {
      border: 1px solid #ccc;
      padding: 10px;
    }
    
    .attestation-details {
      border: 1px solid #ddd;
      border-radius: 4px;
      padding: 1rem;
    }
    
    .attestation-details-list {
      margin-bottom: 0;
    }
    
    .label-text {
      font-weight: bold;
      margin-right: 10px;
    }
    
    .value-text {
      color: #333;
    }
    
    .signature-container {
      margin-top: 2rem;
    }
    
    </style>
    