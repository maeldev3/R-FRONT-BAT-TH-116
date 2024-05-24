<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";

const router = useRouter();

const formData = ref({
  date_engagement: null,
  date_preuve: null,
  reference_facture: null,
  nom_site: '',
  adresse_travaux: '',
  complement_adresse: null,
  code_postal: '',
  ville: '',
  batiment_tertiaire: false,
  operation_concernant: 'neuf',
  classe_c: null,
  secteur_activite: 'bureaux',
  surface_chauffage: null,
  surface_eau_chaude_sanitaire: null,
  surface_refroidissement_climatisation: null,
  surface_eclairage: null,
  surface_auxiliaires: null,
  classe_norme: 'A',
  zone_climatique: 'H1',
  marque_systeme: null,
  reference_systeme: null,
});

const isLoading = ref(false); 
const currentStep = ref(1);
const errors = ref({});
const isLoadingNext = ref(false);

const validateStep = (step) => {
  errors.value = {}; // Clear previous errors
  switch (step) {
    case 1:
      if (!formData.value.date_engagement) {
        errors.value.date_engagement = "La date d'engagement est requise.";
      }
      if (!formData.value.date_preuve) {
        errors.value.date_preuve = "La date de preuve est requise.";
      }
      if (!formData.value.reference_facture) {
        errors.value.reference_facture = "La référence facture est requise.";
      }
      break;
    case 2:
      if (!formData.value.nom_site) {
        errors.value.nom_site = "Le nom du site est requis.";
      }
      if (!formData.value.adresse_travaux) {
        errors.value.adresse_travaux = "L'adresse des travaux est requise.";
      }
      if (!formData.value.code_postal) {
        errors.value.code_postal = "Le code postal est requis.";
      }
      if (!formData.value.ville) {
        errors.value.ville = "La ville est requise.";
      }
      break;
    case 3:
      if (!formData.value.operation_concernant) {
        errors.value.operation_concernant = "L'opération concernant est requise.";
      }
      if (!formData.value.secteur_activite) {
        errors.value.secteur_activite = "Le secteur d'activité est requis.";
      }
      break;
    case 4:
      if (!formData.value.surface_chauffage) {
        errors.value.surface_chauffage = "La surface de chauffage est requise.";
      }
      if (!formData.value.surface_eau_chaude_sanitaire) {
        errors.value.surface_eau_chaude_sanitaire = "La surface d'eau chaude sanitaire est requise.";
      }
      if (!formData.value.surface_refroidissement_climatisation) {
        errors.value.surface_refroidissement_climatisation = "La surface de refroidissement climatisation est requise.";
      }
      if (!formData.value.surface_eclairage) {
        errors.value.surface_eclairage = "La surface d'éclairage est requise.";
      }
      if (!formData.value.surface_auxiliaires) {
        errors.value.surface_auxiliaires = "La surface des auxiliaires est requise.";
      }
      break;
    case 5:
      if (!formData.value.classe_norme) {
        errors.value.classe_norme = "La classe norme est requise.";
      }
      if (!formData.value.zone_climatique) {
        errors.value.zone_climatique = "La zone climatique est requise.";
      }
      if (!formData.value.marque_systeme) {
        errors.value.marque_systeme = "La marque du système est requise.";
      }
      if (!formData.value.reference_systeme) {
        errors.value.reference_systeme = "La référence du système est requise.";
      }
      break;
    default:
      throw new Error('Invalid step number: ' + step);
  }

  if (Object.keys(errors.value).length > 0) {
    throw errors.value; // Throw the errors object to stop further processing
  }
};

const nextStep = async () => {
  if (currentStep.value < 5) {
    try {
      isLoadingNext.value = true;
      validateStep(currentStep.value);
      currentStep.value++;
    } catch (error) {
      errors.value = error;
    } finally {
      isLoadingNext.value = false;
    }
  }
};

const prevStep = () => {
  if (currentStep.value > 1) {
    currentStep.value--;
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

const handleSubmit = async () => {
  console.log(formData.value);
  try {
    isLoading.value = true; // Set loading state to true before submission
    const response = await apiClient.post('/building', formData.value);
    showMessage('Add Batiment successful!.');
    isLoading.value = false;
    router.push('/building'); // Redirect to success page
  } catch (error) {
    console.error("Erreur de soumission du formulaire:", error);
    showMessage('Erreur de soumission du formulaire.', 'error');
    isLoading.value = false; // Reset loading state in both success and error scenarios
  }
};
</script>

<template>
  <div class="container d-flex justify-content-center align-items-center vh-50">
    <form @submit.prevent="handleSubmit" class="w-100 vh-50 mb-5" style="max-width: 600px;">
      <div class="card">
        <div class="card-body">
          <!-- Step 1: Details d'Engagement -->
          <div v-if="currentStep === 1">
            <h2>Details d'Engagement</h2>
            <div class="mb-3">
              <label for="date_engagement" class="form-label">Date d'engagement <span class="text-danger">*</span></label>
              <input required type="date" v-model="formData.date_engagement" class="form-control" id="date_engagement">
              <span v-if="errors.date_engagement" class="text-danger">{{ errors.date_engagement }}</span>
            </div>
            <div class="mb-3">
              <label for="date_preuve" class="form-label">Date de preuve <span class="text-danger">*</span></label>
              <input required type="date" v-model="formData.date_preuve" class="form-control" id="date_preuve">
              <span v-if="errors.date_preuve" class="text-danger">{{ errors.date_preuve }}</span>
            </div>
            <div class="mb-3">
              <label for="reference_facture" class="form-label">Référence facture <span class="text-danger">*</span></label>
              <input required type="text" v-model="formData.reference_facture" class="form-control" id="reference_facture">
              <span v-if="errors.reference_facture" class="text-danger">{{ errors.reference_facture }}</span>
            </div>
          </div>

          <!-- Step 2: Information du Site -->
          <div v-if="currentStep === 2">
            <h2>Information du Site</h2>
            <div class="mb-3">
              <label for="nom_site" class="form-label">Nom du site <span class="text-danger">*</span></label>
              <input type="text" v-model="formData.nom_site" class="form-control" id="nom_site">
              <span v-if="errors.nom_site" class="text-danger">{{ errors.nom_site }}</span>
            </div>
            <div class="mb-3">
              <label for="adresse_travaux" class="form-label">Adresse des travaux <span class="text-danger">*</span></label>
              <input type="text" v-model="formData.adresse_travaux" class="form-control" id="adresse_travaux">
              <span v-if="errors.adresse_travaux" class="text-danger">{{ errors.adresse_travaux }}</span>
            </div>
            <div class="mb-3">
              <label for="code_postal" class="form-label">Code postal <span class="text-danger">*</span></label>
              <input type="text" v-model="formData.code_postal" class="form-control" id="code_postal">
              <span v-if="errors.code_postal" class="text-danger">{{ errors.code_postal }}</span>
            </div>
            <div class="mb-3">
              <label for="ville" class="form-label">Ville</label>
              <input type="text" v-model="formData.ville" class="form-control" id="ville">
              <span v-if="errors.ville" class="text-danger">{{ errors.ville }}</span>
            </div>
            <div class="form-check">
              <input type="checkbox" v-model="formData.batiment_tertiaire" class="form-check-input" id="batiment_tertiaire">
              <label for="batiment_tertiaire" class="form-check-label">Bâtiment tertiaire</label>
            </div>
          </div>

          <!-- Step 3: Details Opérationnels -->
          <div v-if="currentStep === 3">
            <h2>Details Opérationnels</h2>
            <div class="mb-3">
              <label for="operation_concernant" class="form-label">Opération Concernant <span class="text-danger">*</span></label>
              <select v-model="formData.operation_concernant" class="form-control form-select" id="operation_concernant">
                <option value="neuf">Neuf</option>
                <option value="amelioration">Amelioration</option>
              </select>
              <span v-if="errors.operation_concernant" class="text-danger">{{ errors.operation_concernant }}</span>
            </div>
            <div class="mb-3">
              <label for="secteur_activite" class="form-label">Secteur d'activité <span class="text-danger">*</span></label>
              <select v-model="formData.secteur_activite" class="form-control form-select" id="secteur_activite">
                <option value="bureaux">Bureaux</option>
                <option value="enseignement">Enseignement</option>
                <option value="commerces">Commerces</option>
                <option value="hotellerie">Hotellerie</option>
                <option value="sante">Sante</option>
                <option value="autres">Autres</option>
              </select>
              <span v-if="errors.secteur_activite" class="text-danger">{{ errors.secteur_activite }}</span>
            </div>
            <div class="mb-3">
              <div class="form-check mr-5">
                <input type="checkbox" v-model="formData.classe_c" class="form-check-input" id="classe_c">
                <label for="classe_c" class="form-label mr-5" >Classe C</label>
              </div>
            </div>
          </div>

          <!-- Step 4: Details de Surface -->
          <div v-if="currentStep === 4">
            <h2>Details de Surface</h2>
            <div class="mb-3">
              <label for="surface_chauffage" class="form-label">Surface chauffage<span class="text-danger">*</span></label>
              <input type="number" v-model="formData.surface_chauffage" class="form-control" id="surface_chauffage">
              <span v-if="errors.surface_chauffage" class="text-danger">{{ errors.surface_chauffage }}</span>
            </div>
            <div class="mb-3">
              <label for="surface_eau_chaude_sanitaire" class="form-label">Surface eau chaude sanitaire <span class="text-danger">*</span></label>
              <input type="number" v-model="formData.surface_eau_chaude_sanitaire" class="form-control" id="surface_eau_chaude_sanitaire">
              <span v-if="errors.surface_eau_chaude_sanitaire" class="text-danger">{{ errors.surface_eau_chaude_sanitaire }}</span>
            </div>
            <div class="mb-3">
              <label for="surface_refroidissement_climatisation" class="form-label">Surface refroidissement climatisation <span class="text-danger">*</span></label>
              <input type="number" v-model="formData.surface_refroidissement_climatisation" class="form-control" id="surface_refroidissement_climatisation">
              <span v-if="errors.surface_refroidissement_climatisation" class="text-danger">{{ errors.surface_refroidissement_climatisation }}</span>
            </div>
            <div class="mb-3">
              <label for="surface_eclairage" class="form-label">Surface éclairage<span class="text-danger">*</span></label>
              <input type="number" v-model="formData.surface_eclairage" class="form-control" id="surface_eclairage">
              <span v-if="errors.surface_eclairage" class="text-danger">{{ errors.surface_eclairage }}</span>
            </div>
            <div class="mb-3">
              <label for="surface_auxiliaires" class="form-label">Surface auxiliaires <span class="text-danger">*</span></label>
              <input type="number" v-model="formData.surface_auxiliaires" class="form-control" id="surface_auxiliaires">
              <span v-if="errors.surface_auxiliaires" class="text-danger">{{ errors.surface_auxiliaires }}</span>
            </div>
          </div>

          <!-- Step 5: Details de Certification -->
          <div v-if="currentStep === 5">
            <h2>Details de Certification</h2>
            <div class="mb-3">
              <label for="classe_norme" class="form-label">Classe norme <span class="text-danger">*</span></label>
              <select v-model="formData.classe_norme" class="form-control form-select" id="classe_norme">
                <option value="A">A</option>
                <option value="B">B</option>
              </select>
              <span v-if="errors.classe_norme" class="text-danger">{{ errors.classe_norme }}</span>
            </div>
            <div class="mb-3">
              <label for="zone_climatique" class="form-label">Zone climatique <span class="text-danger">*</span></label>
              <select v-model="formData.zone_climatique" class="form-control form-select" id="zone_climatique">
                <option value="H1">H1</option>
                <option value="H2">H2</option>
                <option value="H3">H3</option>
              </select>
              <span v-if="errors.zone_climatique" class="text-danger">{{ errors.zone_climatique }}</span>
            </div>
            <div class="mb-3">
              <label for="marque_systeme" class="form-label">Marque système</label>
              <input type="text" v-model="formData.marque_systeme" class="form-control" id="marque_systeme">
              <span v-if="errors.marque_systeme" class="text-danger">{{ errors.marque_systeme }}</span>
            </div>
            <div class="mb-3">
              <label for="reference_systeme" class="form-label">Référence système</label>
              <input type="text" v-model="formData.reference_systeme" class="form-control" id="reference_systeme">
              <span v-if="errors.reference_systeme" class="text-danger">{{ errors.reference_systeme }}</span>
            </div>
          </div>

          <!-- Navigation buttons -->
          <div class="d-flex justify-content-between mt-4">
            <button type="button" @click="prevStep" class="btn btn-secondary" :disabled="currentStep === 1">Précédent</button>
            <button type="button" @click="nextStep" class="btn btn-primary" :disabled="currentStep === 5 || isLoadingNext">
              Suivant
              <span v-if="isLoadingNext" class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
            </button>
            <button type="submit" class="btn btn-success" v-if="currentStep === 5" :disabled="isLoading">
              <span v-if="!isLoading">Envoyer</span>
              <span v-else>
                <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
                Chargement...
              </span>
            </button>
          </div>
        </div>
      </div>
    </form>
  </div>
</template>
