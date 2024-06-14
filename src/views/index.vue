<template>
  <div class="container mb-5">
    <h1 class="display-4 mb-2 text-primary">Tableau de Bord Administrateur Bâtiment</h1>

    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
    </div>

    <div v-else>
      <div class="card-container">
        <div v-if="customerCount" class="card_count" :class="{ 'customer-count': customerCount > 0 }">
          <h6>Nombre de Client</h6>
          <p>{{ customerCount }}</p>
        </div>

        <div v-if="invoiceCount" class="card_count" :class="{ 'invoice-count': invoiceCount > 0 }">
          <h6>Nombre Facture</h6>
          <p>{{ invoiceCount }}</p>
        </div>
        <div v-if="buildingCount" class="card_count" :class="{ 'building-count': buildingCount > 0 }">
          <h6>Nombre de Bâtiments</h6>
          <p>{{ buildingCount }}</p>
        </div>

        <div v-if="userCount" class="card_count" :class="{ 'user-count': userCount > 0 }">
          <h6>Nombre technicien</h6>
          <p>{{ userCount }}</p>
        </div>
      </div>

      <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3" v-if="interventions && interventions.length > 0">
        <div v-for="intervention in interventions" :key="intervention.id" class="col mb-4">
          <div class="card shadow-sm border-intervention-status">
            <div class="card-header d-flex justify-content-between align-items-center bg-intervention-status"
              :class="{ 'bg-warning': intervention.status === 'Pending', 'bg-info': intervention.status === 'InProgress', 'bg-success': intervention.status === 'Completed', 'bg-danger': intervention.status === 'Cancelled' }">
              <h5 class="card-title m-0">{{ intervention.name }}</h5>
              <span class="badge bg-light rounded-pill">{{ intervention.status }}</span>
            </div>
            <div class="card-body">

              <div class="card-text" v-if="intervention.nature_travaux">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Travaux:</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ intervention.nature_travaux }}</small>
                </p>
              </div>
              <div class="" v-if="intervention.superficie">
                <p class="card-text d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Superficie:</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ intervention.superficie }}</small>
                </p>
              </div>
              <p class="card-text" v-if="intervention.date_heure_intervation">
                <span class="text-muted font-weight-bold mr-1">Date:</span>
                <small style="white-space: nowrap; overflow: hidden;">{{ intervention.date_heure_intervation }}</small>
              </p>
              <div class="card-text" v-if="intervention.address">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Address:</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ intervention.address }}</small>
                </p>
              </div>
              <div class="card-text" v-if="intervention.materiel">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Materiel:</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ intervention.materiel }}</small>
                </p>
              </div>
              <div class="card-text" v-if="intervention.vehicule">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Vehicule:</span>
                  <small style="white-space: nowrap; overflow: hidden;">{{ intervention.vehicule }}</small>
                </p>
              </div>


              <hr class="mt-3 mb-2 bg-intervention-status">
              <div class="card-text">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Client:</span>
                  <small style="white-space: nowrap; overflow: hidden;"></small>
                </p>
              </div>
              <hr class="mt-3 mb-2 bg-intervention-status">
              <div class="card-text">
                <p class="d-flex align-items-center">
                  <span class="text-muted font-weight-bold mr-1">Technichien:</span>
                  <small style="white-space: nowrap; overflow: hidden;"></small>
                </p>
              </div>
            </div>

            <div class="card-footer">
              <div class="d-flex justify-content-start align-items-center">
                <button v-if="intervention.status !== 'Completed'" class="btn btn-sm btn-warning mr-2"
                  @click="closeIntervation(intervention.id)">
                  Terminer
                </button>

                <router-link v-if="intervention.status !== 'Completed'" class="btn btn-sm btn-primary mr-2"
                  :to="`/interview/form/edit/${intervention.id}`"><i class="fas fa-edit"></i></router-link>

                <button type="button" class="btn btn-sm btn-danger" @click="deleteIntervention(intervention.id)"><i
                    class="fas fa-trash-alt"></i></button>

                <router-link
                  :to="intervention.status_attestation === 'InProgress' ? `/attestation/add/${intervention.id}` : ''"
                  v-if="intervention.status_attestation === 'InProgress'" class="btn btn-sm btn-success">
                  Gerer
                </router-link>
              </div>
              <small class="float-left mt-2 text-muted">Intervention ID: {{ intervention.id }}</small>
            </div>
          </div>
        </div>
      </div>

      <div v-if="interventions && interventions.length === 0">
        <div class="container-fluid">
          <div class="row">
            <div class="col-md-3">
              <div class="card">
                <div class="card-header">
                  <h5 class="card-title">Interventions</h5>
                </div>
                <div class="card-body">
                  <ul class="list-group list-group-flush">
                    <li class="list-group-item">
                      <a :href="'#intervention-'" class="text-decoration-none">
                        Tâche
                      </a>
                    </li>
                  </ul>
                </div>
              </div>
            </div>

            <div class="col-md-3">
              <div class="card">
                <div class="card-header">
                  <h5 class="card-title">Bâtiments</h5>
                </div>
                <div class="card-body">
                  <ul class="list-group list-group-flush">
                    <li class="list-group-item">
                      <a :href="'#building-'" class="text-decoration-none">
                        Bâtiment Th V 38
                      </a>
                    </li>
                  </ul>
                </div>
              </div>
            </div>

            <div class="col-md-3">
              <div class="card">
                <div class="card-header">
                  <h5 class="card-title">Factures</h5>
                </div>
                <div class="card-body">
                  <ul class="list-group list-group-flush">
                    <li class="list-group-item">
                      <a :href="'#invoice-'" class="text-decoration-none">
                        Facture
                      </a>
                    </li>
                  </ul>
                </div>
              </div>
            </div>

            <div class="col-md-3">
              <div class="card">
                <div class="card-header">
                  <h5 class="card-title">Attestation</h5>
                </div>
                <div class="card-body">
                  <ul class="list-group list-group-flush">
                    <li class="list-group-item">
                      <a :href="'#affidavit-'" class="text-decoration-none">
                        Titre Attestation
                      </a>
                    </li>
                  </ul>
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
import Swal from 'sweetalert2';
import ErreurModal from '@/components/ErreurModal.vue';
import '@/assets/css/home/home.css';


const isLoading = ref(false);

const userCount = ref({});
const buildingCount = ref({});
const invoiceCount = ref({});
const customerCount = ref({});
const showModal = ref(false);

const interventions = ref([]);

onMounted(async () => {
  isLoading.value = true;
  try {
    const userResponse = await apiClient.get('/user');
    console.log('userResponse', userResponse);
    buildingCount._value = userResponse.data.buildingCount;

    console.log('buildingCount', buildingCount._value);
    userCount.value = userResponse.data.userCount;

    invoiceCount.value = userResponse.data.invoiceCount;
    customerCount.value = userResponse.data.customerCount;


    interventions.value = userResponse.data.interventions;
  } catch (error) {
    console.error('Erreur lors de la récupération des counts:', error);
    showModal.value = true; // Show the modal component

  } finally {
    isLoading.value = false;
  }
});



const closeIntervation = async (id) => {
  // Confirmation prompt using a modern library like SweetAlert2 (https://sweetalert2.github.io/)
  const confirmation = await Swal.fire({
    title: 'Fermer l\'intervention ?', // Clear and concise title
    text: "Êtes-vous sûr(e) de vouloir fermer cette intervention ? Cette action est irréversible.", // Informative and action-oriented text
    icon: 'warning',
    showCancelButton: true,
    confirmButtonColor: '#3085d6', // Customizable color (blue)
    cancelButtonColor: '#d33',     // Customizable color (red)
    confirmButtonText: 'Oui, fermer', // Clear and direct confirmation text
    cancelButtonText: 'Annuler',
  });

  if (!confirmation.isConfirmed) {
    return; // User canceled confirmation
  }

  try {
    const responseCloseIntervention = await apiClient.post(`/interventions/${id}/close`);
    console.log('responseCloseIntervention:', responseCloseIntervention);

    if (responseCloseIntervention.status === 200) {
      const updatedInterventions = interventions.value.map(intervention => {
        if (intervention.id === id) {
          // Check if 'status' is present in the response data
          if (responseCloseIntervention.data
            && responseCloseIntervention.data.status
            && responseCloseIntervention.data.status_attestation
          ) {
            intervention.status = responseCloseIntervention.data.status;
            intervention.status_attestation = responseCloseIntervention.data.status_attestation;
          }
        }
        return intervention;
      });
      interventions.value = updatedInterventions;


      // Optionally, display a success message using a notification library
      Swal.fire({
        position: 'top-end',
        icon: 'success',
        title: 'Intervention Terminée avec succès !',
        showConfirmButton: false,
        timer: 1500 // Auto-close after 1.5 seconds
      });
    } else {
      // Handle non-200 status codes (e.g., display an error message)
      Swal.fire({
        icon: 'error',
        title: 'Erreur lors de la fermeture de l\'intervention',
        text: `Une erreur est survenue (statut : ${responseFermetureIntervention.status})`,
        showConfirmButton: true
      });
    }
  } catch (error) {
    console.error('Error closing intervention:', error);
    // Handle errors during API call (e.g., network errors)
    Swal.fire({
      icon: 'error',
      title: 'Erreur lors de la fermeture de l\'intervention',
      text: 'Une erreur inattendue est survenue. Veuillez réessayer plus tard.',
      showConfirmButton: true
    });
  }
};



const deleteIntervention = async (interventionId) => {

  const swalResult = await Swal.fire({
    title: 'Confirmation requise',  // Title in French
    text: `Êtes-vous sûr de vouloir supprimer l'intervention ${interventionId} ? Cette action est irréversible.`,  // Text in French
    icon: 'warning',
    showCancelButton: true,
    confirmButtonColor: '#3085d6',
    cancelButtonColor: '#d33',
    confirmButtonAriaLabel: 'Supprimer',  // Confirmation button aria-label (French)
    cancelButtonAriaLabel: 'Annuler',  // Cancel button aria-label (French)
    customClass: {
      popup: 'swal-popup-modified',  // Add your custom class for popup styling
      title: 'swal-title-modified',  // Add class for title styling
      text: 'swal-text-modified',  // Add class for text styling
      confirmButton: 'swal-confirm-modified',  // Add class for confirm button styling
      cancelButton: 'swal-cancel-modified',  // Add class for cancel button styling
    }
  });


  if (swalResult.isConfirmed) {
    try {
      const response = await apiClient.delete(`/interventions/${interventionId}`);
      if (response.status === 200) {
        // Intervention supprimée avec succès (French for "deleted successfully")
        const updatedInterventions = interventions.value.filter(intervention => intervention.id !== interventionId);
        interventions.value = updatedInterventions;
        console.log(`Intervention ${interventionId} supprimée avec succès.`);
      } else {
        console.error(`Erreur lors de la suppression de l'intervention ${interventionId} :`, response);
      }
    } catch (error) {
      console.error(`Erreur lors de la suppression de l'intervention ${interventionId} :`, error);
    }
  }
};



</script>

<style scoped></style>
