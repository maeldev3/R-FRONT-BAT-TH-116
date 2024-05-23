
<template>
  <div class="container d-flex justify-content-center align-items-center vh-50">
    <form @submit.prevent="handleSubmit" class="w-100 vh-50 mb-5" style="max-width: 600px;">
      <div class="card">
        <div class="card-body">
          <div v-if="currentStep === 1">
            <h2>Details d'Engagement</h2>
            <div class="mb-3">
              <label for="date_engagement" class="form-label">Date d'engagement</label>
              <input type="date" v-model="formData.date_engagement" class="form-control" id="date_engagement">
            </div>
            <div class="mb-3">
              <label for="date_preuve" class="form-label">Date de preuve</label>
              <input type="date" v-model="formData.date_preuve" class="form-control" id="date_preuve">
            </div>
            <div class="mb-3">
              <label for="reference_facture" class="form-label">Référence facture</label>
              <input type="text" v-model="formData.reference_facture" class="form-control" id="reference_facture">
            </div>
          </div>

          <div v-if="currentStep === 2">
            <h2>Information du Site</h2>
            <div class="mb-3">
              <label for="nom_site" class="form-label">Nom du site</label>
              <input type="text" v-model="formData.nom_site" class="form-control" id="nom_site">
            </div>
            <div class="mb-3">
              <label for="adresse_travaux" class="form-label">Adresse des travaux</label>
              <input type="text" v-model="formData.adresse_travaux" class="form-control" id="adresse_travaux">
            </div>
            <div class="mb-3">
              <label for="complement_adresse" class="form-label">Complément d'adresse</label>
              <input type="text" v-model="formData.complement_adresse" class="form-control" id="complement_adresse">
            </div>
            <div class="mb-3">
              <label for="code_postal" class="form-label">Code postal</label>
              <input type="text" v-model="formData.code_postal" class="form-control" id="code_postal">
            </div>
            <div class="mb-3">
              <label for="ville" class="form-label">Ville</label>
              <input type="text" v-model="formData.ville" class="form-control" id="ville">
            </div>
            <div class="form-check">
              <input type="checkbox" v-model="formData.batiment_tertiaire" class="form-check-input" id="batiment_tertiaire">
              <label for="batiment_tertiaire" class="form-check-label">Bâtiment tertiaire</label>
            </div>
          </div>

          <div v-if="currentStep === 3">
            <h2>Details Opérationnels</h2>
            <div class="mb-3">
              <label for="operation_concernant" class="form-label">Opération Concernant</label>
              <select v-model="formData.operation_concernant" class="form-control form-select" id="operation_concernant">
                <option value="neuf">Neuf</option>
                <option value="amelioration">Amelioration</option>
              </select>
            </div>
            
            <div class="mb-3">
              <label for="secteur_activite" class="form-label">Secteur d'activité</label>
              <select v-model="formData.secteur_activite" class="form-control form-select" id="secteur_activite">
                <option value="bureaux">Bureaux</option>
                <option value="enseignement">Enseignement</option>
                <option value="commerces">Commerces</option>
                <option value="hotellerie">Hotellerie</option>
                <option value="sante">Sante</option>
                <option value="autres">Autres</option>
              </select>
            </div>

            <div class="mb-3">
              <div class="form-check mr-5">
                <input type="checkbox" v-model="formData.classe_c" class="form-check-input" id="classe_c">
                <label for="classe_c" class="form-label mr-5" >Classe C</label>
              </div>
            </div>
          </div>

          <div v-if="currentStep === 4">
            <h2>Details de Surface</h2>
            <div class="mb-3">
              <label for="surface_chauffage" class="form-label">Surface chauffage</label>
              <input type="number" v-model="formData.surface_chauffage" class="form-control" id="surface_chauffage">
            </div>
            <div class="mb-3">
              <label for="surface_eau_chaude_sanitaire" class="form-label">Surface eau chaude sanitaire</label>
              <input type="number" v-model="formData.surface_eau_chaude_sanitaire" class="form-control" id="surface_eau_chaude_sanitaire">
            </div>
            <div class="mb-3">
              <label for="surface_refroidissement_climatisation" class="form-label">Surface refroidissement climatisation</label>
              <input type="number" v-model="formData.surface_refroidissement_climatisation" class="form-control" id="surface_refroidissement_climatisation">
            </div>
            <div class="mb-3">
              <label for="surface_eclairage" class="form-label">Surface éclairage</label>
              <input type="number" v-model="formData.surface_eclairage" class="form-control" id="surface_eclairage">
            </div>
            <div class="mb-3">
              <label for="surface_auxiliaires" class="form-label">Surface auxiliaires</label>
              <input type="number" v-model="formData.surface_auxiliaires" class="form-control" id="surface_auxiliaires">
            </div>
          </div>

          <div v-if="currentStep === 5">
            <h2>Details de Certification</h2>
            <div class="mb-3">
              <label for="classe_norme" class="form-label">Classe norme</label>
              <select v-model="formData.classe_norme" class="form-control form-select" id="operation_concernant">
                <option value="A">A</option>
                <option value="B">B</option>
              </select>
            </div>

            <div class="mb-3">
              <label for="zone_climatique" class="form-label">Classe norme</label>
              <select v-model="formData.zone_climatique" class="form-control form-select" id="zone_climatique">
                <option value="H1">H1</option>
                <option value="H2">H2</option>
                <option value="H3">H3</option>
              </select>
            </div>

            <div class="mb-3">
              <label for="marque_systeme" class="form-label">Marque système</label>
              <input type="text" v-model="formData.marque_systeme" class="form-control" id="marque_systeme">
            </div>
            <div class="mb-3">
              <label for="reference_systeme" class="form-label">Référence système</label>
              <input type="text" v-model="formData.reference_systeme" class="form-control" id="reference_systeme">
            </div>

            <!-- <div class="mb-3">
              <label for="certificat_chauffage" class="form-label">Certificat chauffage</label>
              <input type="text" v-model="formData.certificat_chauffage" class="form-control" id="certificat_chauffage">
            </div>
            <div class="mb-3">
              <label for="certificat_eau_chaude_sanitaire" class="form-label">Certificat eau chaude sanitaire</label>
              <input type="text" v-model="formData.certificat_eau_chaude_sanitaire" class="form-control" id="certificat_eau_chaude_sanitaire">
            </div>
            <div class="mb-3">
              <label for="certificat_refroidissement_climatisation" class="form-label">Certificat refroidissement climatisation</label>
              <input type="text" v-model="formData.certificat_refroidissement_climatisation" class="form-control" id="certificat_refroidissement_climatisation">
            </div>
            <div class="mb-3">
              <label for="certificat_eclairage" class="form-label">Certificat éclairage</label>
              <input type="text" v-model="formData.certificat_eclairage" class="form-control" id="certificat_eclairage">
            </div>
            <div class="mb-3">
              <label for="certificat_auxiliaire" class="form-label">Certificat auxiliaire</label>
              <input type="text" v-model="formData.certificat_auxiliaire" class="form-control" id="certificat_auxiliaire">
            </div>
            <div class="mb-3">
              <label for="total_certificats" class="form-label">Total certificats</label>
              <input type="text" v-model="formData.total_certificats" class="form-control" id="total_certificats">
            </div> -->
          </div>

          <div class="d-flex justify-content-between mt-4">
            <button type="button" @click="prevStep" class="btn btn-secondary" :disabled="currentStep === 1">Précédent</button>
            <button type="button" @click="nextStep" class="btn btn-primary" :disabled="currentStep === 5">Suivant</button>
            <!-- <button type="submit" class="btn btn-success" v-if="currentStep === 5">Soumettre</button> -->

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



<script>
import { ref } from 'vue';
// import 'mdb-vue-ui-kit/css/mdb.min.css';
import { apiClient } from "@/config/api.config";

export default {
  setup() {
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
      marque_systeme: null,
      reference_systeme: null,
      // certificat_chauffage: null,
      // certificat_eau_chaude_sanitaire: null,
      // certificat_refroidissement_climatisation: null,
      // certificat_eclairage: null,
      // certificat_auxiliaire: null,
      // total_certificats: null
    });

    const isLoading = ref(false); 

    const currentStep = ref(1);

    const nextStep = () => {
      if (currentStep.value < 5) {
        currentStep.value++;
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
      // Handle form submission
      console.log(formData.value);

      try {
        isLoading.value = true; // Set loading state to true before submission
        const response = await apiClient.post('/building',formData.value);
        showMessage('Add Batiment successful!.');
    isLoading.value = false; 
    router.push('/building'); // Redirect to success page

    } catch (error) {
        console.error("Erreur de soumission du formulaire:", error);
        alert("Erreur de soumission du formulaire.");
        isLoading.value = false; // Reset loading state in both success and error scenarios
  } finally {
    isLoading.value = false; // Reset loading state in both success and error scenarios
  }

    };

    return {
      formData,
      currentStep,
      nextStep,
      prevStep,
      handleSubmit
    };
  }
};
</script>

