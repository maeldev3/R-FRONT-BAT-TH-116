<template>
  <div>
    <div class="container">
      <h1>Interventions</h1>
      <div v-if="isLoading" class="d-flex justify-content-center">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>

      </div>
      <div v-else>
        <div class="filter-section d-flex justify-content-between align-items-center">
          <div class="form-group d-flex align-items-center">
            <label for="filterStatus" class="me-2 sr-only">Status:</label> <select id="filterStatus"
              class="form-select form-select-sm" v-model="filterStatus" @change="fetchInterventions">
              <option value="">All</option>
              <option value="pending">Pending</option>
              <option value="in_progress">In Progress</option>
              <option value="completed">Completed</option>
            </select>
          </div>
          <div class="d-flex align-items-center">
            <label for="startDate" class="me-2 sr-only">Start Date:</label> <input type="date" id="startDate"
              class="form-control form-control-sm me-2" v-model="startDate" @change="fetchInterventions"
              placeholder="Start Date">
            <label for="endDate" class="me-2 sr-only">End Date:</label> <input type="date" id="endDate"
              class="form-control form-control-sm" v-model="endDate" @change="fetchInterventions"
              placeholder="End Date">
          </div>
        </div>
        <router-link class="btn btn-primary btn-mobile-plus mt-3 mb-3" to="/interview/form">+</router-link>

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
                  <small style="white-space: nowrap; overflow: hidden;">{{ intervention.date_heure_intervation
                    }}</small>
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


                <hr class="bg-intervention-status">
                <div class="card-text">
                  <p class="d-flex align-items-center">
                    <span class="text-muted font-weight-bold mr-1">Client:</span>
                    <small style="white-space: nowrap; overflow: hidden;"></small>
                  </p>
                </div>
                <hr class="bg-intervention-status">
                <div class="card-text">
                  <p class="d-flex align-items-center">
                    <span class="text-muted font-weight-bold mr-1">Technichien:</span>
                    <small style="white-space: nowrap; overflow: hidden;"></small>
                  </p>
                </div>
              </div>

              <div class="card-footer">
                <div class="d-flex justify-content-start align-items-center">
                  <button v-if="intervention.status !== 'Completed'"
                    class="btn btn-sm btn-warning close_itervation mr-2" @click="closeIntervation(intervention.id)">
                    Terminer
                  </button>

                  <router-link v-if="intervention.status !== 'Completed'"
                    class="btn btn-sm btn-primary edit_itervation mr-2"
                    :to="`/interview/form/edit/${intervention.id}`"><i class="fas fa-edit"></i></router-link>

                  <button type="button" class="btn btn-sm btn-danger delete_itervation"
                    @click="deleteIntervention(intervention.id)"><i class="fas fa-trash-alt"></i></button>

                  <router-link
                    :to="intervention.status_attestation === 'InProgress' ? `/attestation/add/${intervention.id}` : ''"
                    v-if="intervention.status_attestation === 'InProgress'"
                    class="btn btn-sm btn-success gerer_itervation">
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




<!-- <template>
  <div class="layout-px-spacing">
     

      <div class="row layout-top-spacing">
          <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
              <div class="panel br-6 p-0">
                  <div class="custom-table">
                      <div class="d-flex p-3 justify-content-between">
                          <div class="d-flex align-items-sm-center flex-column flex-sm-row me-1">
                              <span class="text-nowrap me-sm-2">Minimum age:</span>
                              <input v-model="min_age" maxLength="3" class="form-control form-control-sm" placeholder="Minimum age..." @keyup.prevent="range_change()" />
                          </div>
                          <div class="d-flex align-items-sm-center flex-column flex-sm-row ms-1">
                              <span class="text-nowrap me-sm-2">Maximum age:</span>
                              <input v-model="max_age" maxLength="3" class="form-control form-control-sm" placeholder="Maximum age..." @keyup.prevent="range_change()" />
                          </div>
                      </div>

                      <v-client-table :data="items" :columns="columns" :options="table_option">
                          <template #action="props">
                              <a href="javascript:;" class="cancel" @click="delete_row(props.row)">
                                  <svg
                                      xmlns="http://www.w3.org/2000/svg"
                                      width="24"
                                      height="24"
                                      viewBox="0 0 24 24"
                                      fill="none"
                                      stroke="currentColor"
                                      stroke-width="1.5"
                                      stroke-linecap="round"
                                      stroke-linejoin="round"
                                      class="feather feather-trash-2 table-cancel"
                                  >
                                      <polyline points="3 6 5 6 21 6"></polyline>
                                      <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                      <line x1="10" y1="11" x2="10" y2="17"></line>
                                      <line x1="14" y1="11" x2="14" y2="17"></line>
                                  </svg>
                              </a>
                          </template>
                          <template #salary="props"> ${{ props.row.salary }} </template>
                      </v-client-table>
                  </div>
              </div>
          </div>
      </div>
  </div>
</template>

<script setup>
  import { onMounted, ref } from 'vue';

  // import { useMeta } from '@/composables/use-meta';
  // useMeta({ title: 'Range Search Table' });

  const columns = ref(['name', 'position', 'office', 'age', 'start_date', 'salary', 'action']);
  const items_all = ref([]);
  const items = ref([]);
  const table_option = ref({
      perPage: 10,
      perPageValues: [5, 10, 20, 50],
      skin: 'table table-hover',
      columnsClasses: { action: 'actions text-center' },
      sortable: [],
      pagination: { nav: 'scroll', chunk: 5 },
      texts: {
          count: 'Showing {from} to {to} of {count}',
          filter: '',
          filterPlaceholder: 'Search...',
          limit: 'Results:',
      },
      resizableColumns: false,
  });
  const min_age = ref('');
  const max_age = ref('');

  onMounted(() => {
      bind_data();
  });

  const bind_data = () => {
      items_all.value = items.value = [
          { id: 1, name: 'Tiger Nixon', position: 'System Architect', office: 'Edinburgh', age: 61, start_date: '2011/04/25', salary: '320,800' },
          { id: 2, name: 'Garrett Winters', position: 'Accountant', office: 'Tokyo', age: 63, start_date: '2011/07/25', salary: '170,750' },
          { id: 3, name: 'Ashton Cox', position: 'Junior Technical Author', office: 'San Francisco', age: 66, start_date: '2009/01/12', salary: '86,000' },
          { id: 4, name: 'Cedric Kelly', position: 'Senior Javascript Developer', office: 'Edinburgh', age: 22, start_date: '2012/03/29', salary: '433,060' },
          { id: 5, name: 'Airi Satou', position: 'Accountant', office: 'Tokyo', age: 33, start_date: '2008/11/28', salary: '162,700' },
          { id: 6, name: 'Brielle Williamson', position: 'Integration Specialist', office: 'New York', age: 61, start_date: '2012/12/02', salary: '372,000' },
          { id: 7, name: 'Herrod Chandler', position: 'Sales Assistant', office: 'San Francisco', age: 59, start_date: '2012/08/06', salary: '137,500' },
          { id: 8, name: 'Rhona Davidson', position: 'Integration Specialist', office: 'Tokyo', age: 55, start_date: '2010/10/14', salary: '327,900' },
          { id: 9, name: 'Colleen Hurst', position: 'Javascript Developer', office: 'San Francisco', age: 39, start_date: '2009/09/15', salary: '205,500' },
          { id: 10, name: 'Sonya Frost', position: 'Software Engineer', office: 'Edinburgh', age: 23, start_date: '2008/12/13', salary: '103,600' },
          { id: 11, name: 'Jena Gaines', position: 'Office Manager', office: 'London', age: 30, start_date: '2008/12/19', salary: '90,560' },
          { id: 12, name: 'Quinn Flynn', position: 'Support Lead', office: 'Edinburgh', age: 22, start_date: '2013/03/03', salary: '342,000' },
          { id: 13, name: 'Charde Marshall', position: 'Regional Director', office: 'San Francisco', age: 36, start_date: '2008/10/16', salary: '470,600' },
          { id: 14, name: 'Haley Kennedy', position: 'Senior Marketing Designer', office: 'London', age: 43, start_date: '2012/12/18', salary: '313,500' },
          { id: 15, name: 'Tatyana Fitzpatrick', position: 'Regional Director', office: 'London', age: 19, start_date: '2010/03/17', salary: '385,750' },
          { id: 16, name: 'Michael Silva', position: 'Marketing Designer', office: 'London', age: 66, start_date: '2012/11/27', salary: '198,500' },
          { id: 17, name: 'Paul Byrd', position: 'Chief Financial Officer (CFO)', office: 'New York', age: 64, start_date: '2010/06/09', salary: '725,000' },
          { id: 18, name: 'Gloria Little', position: 'Systems Administrator', office: 'New York', age: 59, start_date: '2009/04/10', salary: '237,500' },
          { id: 19, name: 'Bradley Greer', position: 'Software Engineer', office: 'London', age: 41, start_date: '2012/10/13', salary: '132,000' },
          { id: 20, name: 'Dai Rios', position: 'Personnel Lead', office: 'Edinburgh', age: 35, start_date: '2012/09/26', salary: '217,500' },
          { id: 21, name: 'Jenette Caldwell', position: 'Development Lead', office: 'New York', age: 61, start_date: '2011/09/03', salary: '345,000' },
          { id: 22, name: 'Yuri Berry', position: 'Chief Marketing Officer (CMO)', office: 'New York', age: 40, start_date: '2009/06/25', salary: '675,000' },
          { id: 23, name: 'Caesar Vance', position: 'Pre-Sales Support', office: 'New York', age: 21, start_date: '2011/12/12', salary: '106,450' },
          { id: 24, name: 'Doris Wilder', position: 'Sales Assistant', office: 'Sidney', age: 23, start_date: '2010/09/20', salary: '85,600' },
          { id: 25, name: 'Angelica Ramos', position: 'Chief Executive Officer (CEO)', office: 'London', age: 47, start_date: '2009/10/09', salary: '1,200,000' },
          { id: 26, name: 'Gavin Joyce', position: 'Developer', office: 'Edinburgh', age: 42, start_date: '2010/12/22', salary: '92,575' },
          { id: 27, name: 'Jennifer Chang', position: 'Regional Director', office: 'Singapore', age: 28, start_date: '2010/11/14', salary: '57,650' },
      ];
  };

  const range_change = () => {
      let dt = items_all.value;
      if (min_age.value != '' && min_age.value != null) {
          dt = dt.filter((d) => d.age >= Number(min_age.value));
      }
      if (max_age.value != '' && max_age.value != null) {
          dt = dt.filter((d) => d.age <= Number(max_age.value));
      }
      items.value = dt;
  };

  const delete_row = (item) => {
      if (confirm('Are you sure want to delete selected row ?')) {
          items.value = items.value.filter((d) => d.id != item.id);
      }
  };
</script> -->
