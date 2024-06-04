<template>
    <div class="mr-4 ml-5 mb-4">
      <div v-if="loadingContent">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border" role="status" aria-hidden="true"></div>
      </div>
    </div>
    <div v-else>
      <div class="text-center mb-4">
        <h2 class="text-primary">FORMULAIRE ATTESTATION SUR L'HONNEUR</h2>
      </div>
      <form @submit.prevent="onSubmit" class="needs-validation mb-5" novalidate>
        <div class="row">
          <div class="col-md-4 mb-3">
            <label for="date_engagement" class="form-label">Date d'engagement:</label>
            <input type="date" class="form-control" id="date_engagement" v-model="engagement.date_engagement" required />
            <span v-if="errors.date_engagement" class="text-danger">{{ errors.date_engagement }}</span>
          </div>
          <div class="col-md-4 mb-3">
            <label for="date_preuve" class="form-label">Date de preuve:</label>
            <input type="date" id="date_preuve" class="form-control" v-model="engagement.date_preuve" required />
            <span v-if="errors.date_preuve" class="text-danger">{{ errors.date_preuve }}</span>

          </div>
          <div class="col-md-4 mb-3">
            <label for="reference_facture" class="form-label">Référence facture:</label>
            <input type="text" disabled id="reference_facture" class="form-control" v-model="engagement.reference_facture" required />
            <span v-if="errors.reference_facture" class="text-danger">{{ errors.reference_facture }}</span>

          </div>
        </div>
  
        <div class="row">
          <div class="col-md-4 mb-3">
            <label for="nom_site" class="form-label">Nom du site:</label>
            <input type="text" id="nom_site" class="form-control" v-model="engagement.nom_site" />
            <span v-if="errors.nom_site" class="text-danger">{{ errors.nom_site }}</span>

          </div>
          <div class="col-md-4 mb-3">
            <label for="adresse_travaux" class="form-label">Adresse des travaux:</label>
            <input type="text" id="adresse_travaux" class="form-control" v-model="engagement.adresse_travaux" required />
           <span v-if="errors.adresse_travaux" class="text-danger">{{ errors.adresse_travaux }}</span>
          </div>
          <div class="col-md-4 mb-3">
            <label for="complement_adresse" class="form-label">Complément d'adresse:</label>
            <input type="text" id="complement_adresse" class="form-control" v-model="engagement.complement_adresse" />
          </div>
          
        </div>
  
        <div class="row">
          <div class="col-md-4 mb-3">
            <label for="code_postal" class="form-label">Code postal:</label>
            <input type="text" id="code_postal" class="form-control" v-model="engagement.code_postal" required />
            <span v-if="errors.code_postal" class="text-danger">{{ errors.code_postal }}</span>

          </div>
          <div class="col-md-4 mb-3">
            <label for="ville" class="form-label">Ville:</label>
            <input type="text" id="ville" class="form-control" v-model="engagement.ville" required />
            <span v-if="errors.ville" class="text-danger">{{ errors.ville }}</span>
          </div>
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input class="form-check-input" v-model="engagement.batiment_residentiel" type="checkbox" :checked="engagement.batiment_residentiel??''" id="flexCheckChecked" />
              <label class="form-check-label" for="flexCheckChecked">
                Bâtiment résidentiel ? 
              </label>
            </div>
          </div>
        </div>
  
        <div class="row">
          

          <div class="col-md-4 mb-3">
            <label for="marqueSysteme" class="form-label">Marque du Système</label>
            <input type="text" id="marqueSysteme" class="form-control" v-model="engagement.marque_systeme" />
          </div>

          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="chauffe_eau_exist" :checked="engagement.chauffe_eau_exist??''" v-model="engagement.chauffe_eau_exist" />
              <label class="form-check-label" for="chauffe_eau_exist">Chauffe-eau existant ?</label>
            </div>
          </div>
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="achat_mise_en_place_neuf" :checked="engagement.achat_mise_en_place_neuf??''" v-model="engagement.achat_mise_en_place_neuf" />
              <label class="form-check-label" for="achat_mise_en_place_neuf">Achat et mise en place neuf ?</label>
            </div>
          </div>
        </div>
  
        <div class="row">
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="dispositif_classe_a" :checked="engagement.dispositif_classe_a??''" v-model="engagement.dispositif_classe_a" />
              <label class="form-check-label" for="dispositif_classe_a">Dispositif classe A ?</label>
            </div>
          </div>
          <div class="col-md-4 mb-3">
            <label for="referenceSysteme" class="form-label">Référence du Système</label>
            <input type="text" id="referenceSysteme" class="form-control" v-model="engagement.reference_systeme" />
          </div>

          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="sonde_temperature" :checked="engagement.sonde_temperature??''"  v-model="engagement.sonde_temperature" />
              <label class="form-check-label" for="sonde_temperature">Sonde de température ?</label>
            </div>
          </div>
        </div>
  
        <div class="row">
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="serviceAnalyseDonnees" :checked="engagement.service_analyse_donnees??''"  v-model="engagement.service_analyse_donnees" />
              <label class="form-check-label" for="serviceAnalyseDonnees">Service Analyse de Données</label>
            </div>
          </div>
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="equipementPilotage" :checked="engagement.equipement_pilotage??''" v-model="engagement.equipement_pilotage" />
              <label class="form-check-label" for="equipementPilotage">Équipement de Pilotage</label>
            </div>
          </div>
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="mesureConsommation" :checked="engagement.mesure_consommation??''" v-model="engagement.mesure_consommation" />
              <label class="form-check-label" for="mesureConsommation">Mesure de Consommation</label>
            </div>
          </div>
        </div>
  
        <div class="row">
          

          <div class="col-md-4 mb-3">
            <label for="type_logement" class="form-label">Type de logement:</label>
            <select id="type_logement" class="form-control form-select" v-model="engagement.type_logement" required>
              <option value="Maison individuelle">Maison individuelle</option>
              <option value="Appartement">Appartement</option>
            </select>
            <span v-if="errors.type_logement" class="text-danger">{{ errors.type_logement }}</span>
          </div>

          <div class="col-md-4 mb-3">
            <label for="taille_chauffe_eau" class="form-label">Taille du chauffe-eau:</label>
            <select id="taille_chauffe_eau" class="form-control form-select" v-model="engagement.taille_chauffe_eau" required>
              <option value="10-150L">10-150L</option>
              <option value=">150L">&gt;150L</option>
            </select>
            <span v-if="errors.taille_chauffe_eau" class="text-danger">{{ errors.taille_chauffe_eau }}</span>
          </div>
          
         
          <div class="col-md-4 mb-3">
            <label for="zone_climatique" class="form-label">Zone Climatique:</label>
            <select id="zone_climatique" class="form-control form-select" v-model="engagement.zone_climatique" required>
              <option value="H1">H1</option>
              <option value="H2">H2</option>
              <option value="H3">H3</option>
            </select>
            <span v-if="errors.zone_climatique" class="text-danger">{{ errors.zone_climatique }}</span>

          </div>
        </div>

        <div class="form-group mb-5">
        <button type="submit" class="btn btn-primary" :disabled="isLoading">
          <span v-if="!isLoading">Modifier</span>
          <span v-else>
            <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
            Chargement...
          </span>
        </button>
      </div>
        
      </form>
    </div>
    </div>
</template>   

<script setup>
import { ref, reactive, computed, onMounted,watch  } from "vue";
import { useStore } from 'vuex';
import { apiClient } from "@/config/api.config";
import { useRouter } from 'vue-router'; // Import `useRouter`
import { useRoute } from 'vue-router';

const route = useRoute();
const store = useStore();
const isLoading = ref(false); // Flag to control loading button state
const router = useRouter(); // Create router instance
const errors =ref({});
const loadingContent = ref(false);


const interview_id = ref(null);






const engagement = reactive({

    date_engagement: "",

    date_preuve: "",

    reference_facture: "",

    nom_site: "",

    adresse_travaux: "",

    complement_adresse: "",

    code_postal: "",

    ville: "",

    batiment_residentiel: false,

    type_logement: "",

    chauffe_eau_exist: false,

    achat_mise_en_place_neuf: false,

    dispositif_classe_a: false,

    taille_chauffe_eau: "",

    sonde_temperature: false,

    service_analyse_donnees: false,

    equipement_pilotage: false,

    mesure_consommation: false,

    marque_systeme: null,

    reference_systeme: null,

    certificats_kwh_cumac: null,

    zone_climatique:"H1",

    interview_id : null

});



const fetchAttesationData = async () => {
    try {
      loadingContent.value = true;
      const response = await apiClient.get(`/operations/${route.params.id}`);
      console.log('response.data',response.data);
      
      Object.assign(engagement, response.data);
      loadingContent.value = false;
    } catch (error) {
      console.error('Error fetching user data:', error);
      loadingContent.value = false;
    }
  };

const showMessage = (msg = '', type = 'success') => {
        const toast = window.Swal.mixin({
            toast: true,
            position: 'top',
            showConfirmButton: false,
            timer: 3000,
        });
        toast.fire({
            icon: type,
            title: msg,
            padding: '10px 20px',
        });
    };



const onSubmit = async () => {
  isLoading.value = true; // Set loading state to true before submission
  errors.value = {}; // Clear previous errors

      if (!engagement.date_engagement) {
        errors.value.date_engagement = "La date d'engagement est requise.";
        isLoading.value = false;

        return;
      }
      if (!engagement.date_preuve) {
        errors.value.date_preuve = "La date de preuve est requise.";
        isLoading.value = false;
        return;
      }
      // if (!engagement.reference_facture) {
      //   errors.value.reference_facture = "La référence facture est requise.";
      //   isLoading.value = false;
      //   return;
      // }

      if (!engagement.nom_site) {
        errors.value.nom_site = "Le nom du site est requis.";
        isLoading.value = false;
        return;
      }
      if (!engagement.adresse_travaux) {
        errors.value.adresse_travaux = "L'adresse des travaux est requise.";
        isLoading.value = false;
        return;
      }
      if (!engagement.code_postal) {
        errors.value.code_postal = "Le code postal est requis.";
        isLoading.value = false;
        return;
      }
      if (!engagement.ville) {
        errors.value.ville = "La ville est requise.";
        isLoading.value = false;
        return;
      }
      
      if (!engagement.zone_climatique) {
        errors.value.zone_climatique = "La zone climatique est requise.";
        isLoading.value = false;
        return;
      }
      if (!engagement.type_logement) {
        errors.value.type_logement = "Type logement est requise.";
        isLoading.value = false;
        return;
      }
    
      if (!engagement.taille_chauffe_eau) {
        errors.value.taille_chauffe_eau = "Taille eau chau est requise.";
        isLoading.value = false;
        return;
      }


    try {
        console.log('engagement',engagement);
        const response = await apiClient.put(`/operations/${route.params.id}`, engagement);
        showMessage('Update Operations successful!.');


    // Handle successful response
    isLoading.value = false; // Reset loading state on success
    router.push('/attestation'); // Redirect to success page

    } catch (error) {
        console.error("Erreur de soumission du formulaire:", error);
        //alert("Erreur de soumission du formulaire.");
        showMessage('Erreur de soumission du formulaire!.','warning');
        isLoading.value = false; // Reset loading state in both success and error scenarios
  } finally {
    isLoading.value = false; // Reset loading state in both success and error scenarios
  }

};


onMounted(()=>{
  interview_id.value = parseInt(route.params.id, 10);
  console.log('interview_id.value', interview_id.value);
  engagement.interview_id = interview_id.value;
  console.log('fetchAttesationData',)
  fetchAttesationData();
})


</script>
