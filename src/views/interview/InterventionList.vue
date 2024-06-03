<template>
  <div class="container">
    <h1 class="display-4 mb-4 text-primary">Interventions</h1>

     <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
    </div>
    <div v-else>
    <div class="filter-section mb-3 d-flex justify-content-between align-items-center">
      <div class="form-group d-flex align-items-center">
        <label for="filterStatus" class="me-2">Status:</label>
        <select id="filterStatus" class="form-select form-select-sm" v-model="filterStatus" @change="fetchInterventions">
          <option value="">All</option>
          <option value="pending">Pending</option>
          <option value="in_progress">In Progress</option>
          <option value="completed">Completed</option>
          <option value="cancelled">Cancelled</option>
        </select>
      </div>
      <div class="d-flex align-items-center">
        <label for="startDate" class="me-2">Start Date:</label>
        <input type="date" id="startDate" class="form-control form-control-sm me-2" v-model="startDate" @change="fetchInterventions">
        <label for="endDate" class="me-2">End Date:</label>
        <input type="date" id="endDate" class="form-control form-control-sm" v-model="endDate" @change="fetchInterventions">
      </div>
    </div>

    <router-link class="btn btn-primary mt-3 mb-3" to="/interview/form">Ajouter Intervention</router-link>

    

    <div class="row row-cols-md-2 row-cols-lg-3">
      <div v-for="intervention in interventions" :key="intervention.id" class="col mb-4">
        <div class="card shadow-sm border-intervention-status">
          <div class="card-header d-flex justify-content-between align-items-center bg-intervention-status" :class="{ 'bg-warning': intervention.status === 'Pending', 'bg-info': intervention.status === 'InProgress', 'bg-success': intervention.status === 'Completed', 'bg-danger': intervention.status === 'Cancelled' }">
            <h5 class="card-title m-0">{{ intervention.name }}</h5>
            <span class="badge bg-light rounded-pill">{{ intervention.status }}</span>
          </div>
          <div class="card-body text-muted">
            <p class="card-text"><strong>Nature of Work:</strong> {{ intervention.nature_travaux }}</p>
            <p class="card-text"><strong>Superficie:</strong> {{ intervention.superficie }}</p>
            <p class="card-text"><strong>Date/Time:</strong> {{ intervention.date_heure_intervation }}</p>
            <p class="card-text"><strong>Address:</strong> {{ intervention.address }}</p>
            <p class="card-text"><strong>Materiel:</strong> {{ intervention.materiel }}</p>
            <p class="card-text"><strong>Vehicule:</strong> {{ intervention.vehicule }}</p>

            <hr class="mt-3 mb-2 bg-intervention-status">
            <h6 class="card-subtitle mb-2">Information Client</h6>
            <p class="card-text"><strong>Nom Client:</strong> {{ intervention.customer.name }}</p>
            <p class="card-text"><strong>Profession:</strong> {{ intervention.customer.profession }}</p>
          
            <hr class="mt-3 mb-2 bg-intervention-status">
            <h6 class="card-subtitle mb-2">Fiche Technichien </h6>
            <p class="card-text"><strong>Technicien:</strong> {{ intervention.user.name }} {{ intervention.user.firstname }}</p>
          
          </div>
          <div class="card-footer d-flex justify-content-between align-items-center">
            <small class="text-muted">Intervention ID: {{ intervention.id }}</small>
            <div class="btn-group">

              <button
                    v-if="intervention.status !== 'Completed'"
                    class="btn btn-sm btn-warning mr-2"
                    @click="closeIntervation(intervention.id)"
                  >
                      Terminer
            </button>

              <router-link  v-if="intervention.status !== 'Completed'" class="btn mr-1 btn-sm btn-primary" :to="`/interview/form/edit/${intervention.id}`"><i class="fas fa-edit"></i></router-link>
              <button type="button" class="btn mr-1 btn-sm btn-danger" @click="deleteIntervention(intervention.id)"><i class="fas fa-trash-alt"></i></button>

              <router-link
                    :to="intervention.status_attestation === 'InProgress' ? `/attestation/add/${intervention.id}` : ''"
                    v-if="intervention.status_attestation === 'InProgress'"
                    class="btn btn-sm btn-success"
                  >
                      Gerer
                    </router-link>

                    
            </div>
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


<style scoped>

.bg-intervention-status {
  /* Customize background color for different statuses here */
  color: #fff; /* Ensure text is readable against any background color */
}

.text-muted {
  color: #868e96; /* Muted text color */
}

.text-secondary {
  color: #6c757d; /* Secondary text color (for customer/user info) */
}

.border-intervention-status {
  border-color: inherit; /* Inherit border color from background */
}

.filter-section {
  border: 1px solid #ddd;
  border-radius: 5px;
  padding: 10px;
}

.filter-section label {
  font-weight: bold;
}

.filter-section .form-select {
  width: auto;
  margin-right: 10px; /* Adjust spacing as needed */
}

.filter-section .form-control {
  width: 120px; /* Adjust date picker width as needed */
}




.swal-popup-modified
{
  background-color: #f0f0f0;  
  padding: 20px;
  border-radius: 5px;
  
  box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);  /* Subtle shadow */
  font-family: sans-serif;

  /* Style 2: Information Alert with Soft Border */
  border: 2px solid #ddd;

  /* Style 3: Confirmation Alert with Emphasis on Buttons */
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
}

.swal-title-modified {
  font-size: 18px;
  font-weight: bold;
  color: #333;
  margin-bottom: 15px;
}

.swal-text-modified {
  font-size: 16px;
  color: #666;
  line-height: 1.5;
}

.swal-confirm-modified,
.swal-cancel-modified {
  padding: 12px 20px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  transition: all 0.2s ease-in-out;
}

.swal-confirm-modified {
  background-color: #4CAF50;
  color: #fff;
}

.swal-confirm-modified:hover {
  background-color: #388E3C;
}

.swal-cancel-modified {
  background-color: #f44336;
  color: #fff;
}

.swal-cancel-modified:hover {
  background-color: #da291c;
}
</style>


