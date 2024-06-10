<!-- <template>
  <div class="container mb-5">
    <h1 class="display-4 mb-4 text-primary">Tableau de Bord Administrateur Bâtiment</h1>

    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      
    </div>

    <div v-else>

      <div class="card-container mb-4">
        <div v-if="customerCount" class="card_count" :class="{ 'customer-count': customerCount > 0 }">
          <h3>Nombre de Client</h3>
          <p>{{ customerCount }}</p>
        </div>

        <div v-if="invoiceCount" class="card_count" :class="{ 'invoice-count': invoiceCount > 0 }">
          <h3>Nombre Facture</h3>
          <p>{{ invoiceCount }}</p>
        </div>

        <div v-if="buildingCount" class="card_count" :class="{ 'building-count': buildingCount > 0 }">
          <h3>Nombre de Bâtiments</h3>
          <p>{{ buildingCount }}</p>
        </div>

        <div v-if="userCount" class="card_count" :class="{ 'user-count': userCount > 0 }">
          <h3>Nombre technicien</h3>
          <p>{{ userCount }}</p>
        </div>

      </div>


      <div class="row row-cols-md-2 row-cols-lg-3" v-if="interventions && interventions.length > 0">
        <div v-for="intervention in interventions" :key="intervention.id" class="col mb-4">
          <div class="card shadow-sm border-intervention-status">
            <div class="card-header d-flex justify-content-between align-items-center bg-intervention-status"
              :class="{ 'bg-warning': intervention.status === 'Pending', 'bg-info': intervention.status === 'InProgress', 'bg-success': intervention.status === 'Completed', 'bg-danger': intervention.status === 'Cancelled' }">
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
          
              <hr class="mt-3 mb-2 bg-intervention-status">
              <h6 class="card-subtitle mb-2">Fiche Technichien </h6>
          

            </div>
            <div class="card-footer d-flex justify-content-between align-items-center">
              <small class="text-muted">Intervention ID: {{ intervention.id }}</small>
              <div class="btn-group">
                <button v-if="intervention.status !== 'Completed'" class="btn btn-sm btn-warning mr-2"
                  @click="closeIntervation(intervention.id)">
                  Terminer
                </button>

                <router-link v-if="intervention.status !== 'Completed'" class="btn mr-1 btn-sm btn-primary"
                  :to="`/interview/form/edit/${intervention.id}`"><i class="fas fa-edit"></i></router-link>
                <button type="button" class="btn mr-1 btn-sm btn-danger" @click="deleteIntervention(intervention.id)"><i
                    class="fas fa-trash-alt"></i></button>

                <router-link
                  :to="intervention.status_attestation === 'InProgress' ? `/attestation/add/${intervention.id}` : ''"
                  v-if="intervention.status_attestation === 'InProgress'" class="btn btn-sm btn-success">
                  Gerer
                </router-link>

              </div>
            </div>
          </div>
        </div>

      </div>

    </div>

  </div>
</template> -->


<template>
  <div class="container mb-5">
    <h1 class="display-4 mb-4 text-primary">Tableau de Bord Administrateur Bâtiment</h1>

    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
    </div>

    <div v-else>
      <div class="card-container mb-4">
        <div v-if="customerCount" class="card_count" :class="{ 'customer-count': customerCount > 0 }">
          <h3>Nombre de Client</h3>
          <p>{{ customerCount }}</p>
        </div>

        <div v-if="invoiceCount" class="card_count" :class="{ 'invoice-count': invoiceCount > 0 }">
          <h3>Nombre Facture</h3>
          <p>{{ invoiceCount }}</p>
        </div>

        <div v-if="buildingCount" class="card_count" :class="{ 'building-count': buildingCount > 0 }">
          <h3>Nombre de Bâtiments</h3>
          <p>{{ buildingCount }}</p>
        </div>

        <div v-if="userCount" class="card_count" :class="{ 'user-count': userCount > 0 }">
          <h3>Nombre technicien</h3>
          <p>{{ userCount }}</p>
        </div>
      </div>

      <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4" v-if="interventions && interventions.length > 0">
        <div v-for="intervention in interventions" :key="intervention.id" class="col mb-4">
          <div class="card shadow-sm border-intervention-status">
            <div class="card-header d-flex justify-content-between align-items-center bg-intervention-status"
              :class="{ 'bg-warning': intervention.status === 'Pending', 'bg-info': intervention.status === 'InProgress', 'bg-success': intervention.status === 'Completed', 'bg-danger': intervention.status === 'Cancelled' }">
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
          
              <hr class="mt-3 mb-2 bg-intervention-status">
              <h6 class="card-subtitle mb-2">Fiche Technichien </h6>
            </div>
            <div class="card-footer d-flex justify-content-between align-items-center">
              <small class="text-muted">Intervention ID: {{ intervention.id }}</small>
              <div class="btn-group">
                <button v-if="intervention.status !== 'Completed'" class="btn btn-sm btn-warning mr-2"
                  @click="closeIntervation(intervention.id)">
                  Terminer
                </button>

                <router-link v-if="intervention.status !== 'Completed'" class="btn mr-1 btn-sm btn-primary"
                  :to="`/interview/form/edit/${intervention.id}`"><i class="fas fa-edit"></i></router-link>
                <button type="button" class="btn mr-1 btn-sm btn-danger" @click="deleteIntervention(intervention.id)"><i
                    class="fas fa-trash-alt"></i></button>

                <router-link
                  :to="intervention.status_attestation === 'InProgress' ? `/attestation/add/${intervention.id}` : ''"
                  v-if="intervention.status_attestation === 'InProgress'" class="btn btn-sm btn-success">
                  Gerer
                </router-link>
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
import Swal from 'sweetalert2';  // Import SweetAlert2


const isLoading = ref(false);

const userCount = ref({});
const buildingCount = ref({});
const invoiceCount = ref({});
const customerCount = ref({});

const interventions = ref([]);

onMounted(async () => {
  isLoading.value = true;
  try {
    const userResponse = await apiClient.get('/user');
    buildingCount.value = userResponse.data.buildingCount;
    userCount.value = userResponse.data.userCount;

    invoiceCount.value = userResponse.data.invoiceCount;
    customerCount.value = userResponse.data.customerCount;


    interventions.value = userResponse.data.interventions;
  } catch (error) {
    console.error('Erreur lors de la récupération des counts:', error);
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

<style scoped>
.bg-intervention-status {
  /* Customize background color for different statuses here */
  color: #fff;
  /* Ensure text is readable against any background color */
}

.text-muted {
  color: #868e96;
  /* Muted text color */
}

.text-secondary {
  color: #6c757d;
  /* Secondary text color (for customer/user info) */
}

.border-intervention-status {
  border-color: inherit;
  /* Inherit border color from background */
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
  margin-right: 10px;
  /* Adjust spacing as needed */
}

.filter-section .form-control {
  width: 120px;
  /* Adjust date picker width as needed */
}



.card-container {
  display: flex;
  /* Arrange cards horizontally */
  flex-wrap: wrap;
  /* Allow cards to wrap if needed */
  gap: 1rem;
  /* Add some spacing between cards */
  /* Optional: Center cards horizontally */
  justify-content: center;
}

.card_count {
  background-color: #fff;
  /* Light background */
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  /* Subtle shadow for depth */
  padding: 1rem;
  /* Add padding for content */
  border-radius: 4px;
  /* Rounded corners for a clean look */
  width: 200px;
  /* Set a fixed width for consistent layout */
  text-align: center;
  /* Center content within the card */
}

.building-count {
  background-color: #3498db;
  /* Blue color for building count */
  color: #fff;
  /* White text for readability */
}

.user-count {
  background-color: #e74c3c;
  /* Red color for user count */
  color: #fff;
  /* White text for readability */
}




.customer-count {
  background-color: #50943a;
  /* Green color for client and invoice counts */
  color: #fff;
  /* White text for readability */
}

.invoice-count {
  background-color: #f7b822;
  /* Green color for client and invoice counts */
  color: #fff;
  /* White text for readability */
}

h3 {
  margin-bottom: 0.5rem;
  /* Reduce margin for compact layout */
  font-size: 1.2rem;
  /* Adjust font size for readability */
}

p {
  font-size: 1rem;
  /* Set font size for data */
}

.card-container {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  gap: 1rem;
}

.card_count {
  flex: 1;
  min-width: 150px;
  max-width: 250px;
  text-align: center;
  padding: 1rem;
  border: 1px solid #ccc;
  border-radius: 0.25rem;
  background-color: #f8f9fa;
}

.card-header, .card-footer {
  text-align: center;
}

@media (max-width: 768px) {
  .card-container {
    flex-direction: column;
    align-items: center;
  }

  .card_count {
    flex-basis: 100%;
    max-width: 90%;
  }

  .card-header, .card-footer {
    text-align: center;
  }

  .card-footer .btn-group {
    flex-direction: column;
    align-items: center;
  }

  .card-footer .btn-group .btn {
    margin-bottom: 0.5rem;
    width: 100%;
  }

  .card-footer .btn-group .btn:last-child {
    margin-bottom: 0;
  }

  .card-body .card-text {
    text-align: left;
    word-wrap: break-word;
  }

  .card-body .card-text strong {
    display: block;
    margin-bottom: 0.5rem;
  }
}
@media (max-width: 768px) {
  .display-4 {
    font-size: 2rem;
    line-height: 2.4rem;
  }
}

</style>
