<template>
  <div class="container">
    <h1>Interventions</h1>
    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      <!-- <VSkeletonLoading :lines="3" /> 
      <VContentLoader width="100%" height="300px" />  -->
    </div>
    <div v-else>
      <div class="filter-section mb-3 d-flex justify-content-between align-items-center">
        <div class="form-group d-flex align-items-center">
          <label for="filterStatus" class="me-2">Status:</label>
          <select id="filterStatus" class="form-select form-select-sm" v-model="filterStatus"
            @change="fetchInterventions">
            <option value="">All</option>
            <option value="pending">Pending</option>
            <option value="in_progress">In Progress</option>
            <option value="completed">Completed</option>
            <option value="cancelled">Cancelled</option>
          </select>
        </div>
        <div class="d-flex align-items-center">
          <label for="startDate" class="me-2">Start Date:</label>
          <input type="date" id="startDate" class="form-control form-control-sm me-2" v-model="startDate"
            @change="fetchInterventions">
          <label for="endDate" class="me-2">End Date:</label>
          <input type="date" id="endDate" class="form-control form-control-sm" v-model="endDate"
            @change="fetchInterventions">
        </div>
      </div>

      <router-link class="btn btn-primary mt-3 mb-3" to="/interview/form">Ajouter Intervention</router-link>

      <div class="row row-cols-md-2 row-cols-lg-3">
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
                  <small style="white-space: nowrap; overflow: hidden;">{{ intervention.vehicule}}</small>
                </p>
              </div>


              <hr class="mt-3 mb-2 bg-intervention-status">
              <div class="card-text" >
                <p class="d-flex align-items-center">
                <span class="text-muted font-weight-bold mr-1">Client:</span>
                  <small style="white-space: nowrap; overflow: hidden;"></small>
                </p>
              </div>
              <hr class="mt-3 mb-2 bg-intervention-status">
              <div class="card-text" >
                <p class="d-flex align-items-center">
                <span class="text-muted font-weight-bold mr-1">Technichien:</span>
                  <small style="white-space: nowrap; overflow: hidden;"></small>
                </p>
              </div>
            </div>

            <div class="card-footer">
              <div class="d-flex justify-content-start align-items-center"> 
                <button v-if="intervention.status !== 'Completed'"
                  class="btn btn-sm btn-warning mr-2" @click="closeIntervation(intervention.id)">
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

      <ul class="pagination mt-3 justify-content-center">
        <li v-if="pagination.prev_page_url" class="page-item">
          <button class="page-link" @click="fetchInterventions(pagination.prev_page_url)">Previous</button>
        </li>
        <li v-for="page in pagination.links" :key="page.url" class="page-item">
          <button class="page-link" :class="{ 'active': page.url === url }" @click="fetchInterventions(page.url)">
            {{ page.label }}
          </button>
        </li>
        <li v-if="pagination.next_page_url" class="page-item">
          <button class="page-link" @click="fetchInterventions(pagination.next_page_url)">Next</button>
        </li>
      </ul>
    </div>
  </div>
</template>




<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import Swal from 'sweetalert2';  // Import SweetAlert2
import "@/assets/css/interview/interview.css";
// import VSkeletonLoading from 'vue-skeleton-loading'; 


const interventions = ref([]);
const pagination = ref({
  prev_page_url: null,
  next_page_url: null,
  links: [],
});
const filterStatus = ref('');
const startDate = ref('');
const endDate = ref('');
const url = ref('/interventions'); // Initial URL for fetching data
const router = useRouter();
const isLoading = ref(false); // Set to true initially

const interventionStatusColors = {
  pending: 'bg-warning',
  'in_progress': 'bg-info',
  completed: 'bg-success',
  cancelled: 'bg-danger',
};

const fetchInterventions = async (url = '/interventions') => {
  isLoading.value = true; // Set loading flag before request
  try {
    const response = await apiClient.get(url, {
      params: {
        // status: filterStatus.value,
        // start_date: startDate.value,
        // end_date: endDate.value,
      },
    });
    interventions.value = response.data.data;
    pagination.value = {
      prev_page_url: response.data.prev_page_url,
      next_page_url: response.data.next_page_url,
      links: response.data.links,
    };
  } catch (error) {
    console.error("Error fetching interventions:", error);
  } finally {
    isLoading.value = false; // Set loading flag to false after request
  }
};

onMounted(() => {
  fetchInterventions();
});

// Watch for changes in filters and refetch data
watch([filterStatus, startDate, endDate], () => {
  url.value = '/interventions'; // Reset URL to base endpoint
  fetchInterventions();
});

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

// const closeIntervation= async(id)=>{
//   const responseCloseIntervention = await apiClient.post(`/interventions/${id}/close`);
//   console.log('responseCloseIntervention',responseCloseIntervention)
//   if(responseCloseIntervention.status === 200){
//     const updatedInterventions = interventions.value.filter(intervention => intervention.id !== id);
//      interventions.value = updatedInterventions;
//   }


// }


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
          if (responseCloseIntervention.data && responseCloseIntervention.data.status
            && responseCloseIntervention.data.status_attestation
          ) {
            intervention.status = responseCloseIntervention.data.status; // Update status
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

</script>


<style scoped></style>
