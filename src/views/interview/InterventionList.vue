<template>
  <div class="mb-5">
    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="loader dual-loader mx-auto"></div>
    </div>

    <div v-else class="mb-5">
      <div class="layout-px-spacing mb-5">
        <div class="row layout-top-spacing">

          <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
            <div class="panel br-6 p-0">
              <div class="custom-table">
               <div class="row mt-2 mr-1 ml-1">
                  <div class="mb-2 col-xl-1 col-lg-1  col-md-2 col-sm-2 col-3">    
                     <button variant="primary" class="btn btn-primary" @click="export_table('csv')">CSV</button>
                  </div>
                  <div class="mb-2  col-xl-1 col-lg-1  col-md-2 col-sm-2 col-3">
                     <vue3-json-excel class="pr-3 btn btn-primary" name="table.xls" :fields="excel_columns()"
                      :json-data="excel_items()">Excel</vue3-json-excel>    
                  </div>
                  <div class="mb-2 pl-2 col-xl-1 col-lg-1  col-md-2 col-sm-2 col-3">    
                      <button variant="primary" class="btn btn-primary" @click="export_table('print')">Print</button>
                  </div>
                  <div class="mb-2 col-xl-1 col-lg-1  col-md-2 col-sm-2 col-3">    
                     <button variant="primary" class="btn btn-primary" @click="export_table('pdf')">PDF</button>
                  </div>
               </div>
                
                <div class="row mt-2 mr-1 ml-1">
                  <div class="mb-2 col-xl-3 col-lg-3  col-md-4 col-sm-6 col-12">
                    <select id="client" class="form-control form-select mr-1"   @change="filteredItemsCustomer"required
                          v-model="selectedCustomer">
                          <option value="">Sélectionner un tiers</option>
                          <option v-for="customer in customers" :key="customer.id" :value="customer.name">
                            {{ customer.name }}
                          </option>
                        </select>
                  </div>
                  <div class="mb-2 col-xl-3 col-lg-3  col-md-4 col-sm-6 col-12">
                    <select id="assignedUser" class="ml-1 form-control form-select" @change="filteredItemsUser"
                        v-model="selectedUser" required>
                        <option value="">Sélectionner un Utilisateur</option>
                        <option v-for="user in users" :key="user.id" :value="user.name"><i
                            class="far fa-user nav-icon"></i> {{ user.name }}</option>
                      </select>
                  </div>
                  <div class="mb-2 col-xl-2 offset-lg-2 col-lg-2  col-md-2  col-sm-6 col-6">
                        <input v-model="min_date" type="date" class="form-control" placeholder="Minimum date..."
                          @change="date_range_change()" />
                  </div>
                  <div class="mb-2 col-xl-2 col-lg-2  col-md-2 col-sm-6 col-6">
                        <input v-model="max_date" type="date" class="form-control" placeholder="Maximum date..."
                          @change="date_range_change()" />
                  </div>
                </div>
                 

                <v-client-table :data="items" :columns="columns" :options="table_option">
                  <template #actions={row}>
                    <div class="d-flex align-items-center">

                     
                      <!-- <div class="custom-dropdown dropdown btn-group" v-if="row.Etat_du_devis!=='Installé' && row.Etat_du_devis!=='Validée' && row.Etat_du_devis!=='Anomalie'">
                        <div class="btn-group" href="#" role="button" id="pendingTask" data-bs-toggle="dropdown"
                          aria-haspopup="true" aria-expanded="false">
                          <button type="button" class="btn btn-sm btn-dark">Gérer</button>
                          <div role="group" class="btn-group">
                            <div class="dropdown b-dropdown custom-dropdown show btn-group">
                              <a class="btn dropdown-toggle btn-dark"><svg xmlns="http://www.w3.org/2000/svg" width="24"
                                  height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                  stroke-linecap="round" stroke-linejoin="round" class="feather feather-chevron-down">
                                  <polyline points="6 9 12 15 18 9"></polyline>
                                </svg>
                              </a>
                            </div>
                          </div>
                        </div>
                        <ul class="dropdown-menu dropdown-menu-end">
                          <li>
                            <router-link role="button" v-if="row.Etat_du_devis!=='Anomalie' && row.Etat_du_devis!=='Facture en cours' && row.Etat_du_devis!=='Planifiée'" to="#" @click="closeIntervation(row.Id)" class="dropdown-item">Términer</router-link>
                          </li>
                          <li>
                            <router-link @click="anomalieIntervention(row.Id)" v-if="row.Etat_du_devis!=='Facture en cours' && row.Etat_du_devis!=='Planifiée'" to="#" role="button" class="dropdown-item">Anomalie</router-link>
                          </li>

                          <li v-if="row.Etat_du_devis==='Facture en cours' && row.Etat_du_devis!=='Installé' && row.Etat_du_devis!=='Validée'">
                            <router-link :to="`attestation/add/${row.Id}`" class="dropdown-item">Planifiée</router-link>
                          </li>

                          <li v-if="row.Etat_du_devis!=='Facture en cours' && row.Etat_du_devis ==='Planifiée'">
                            <router-link :to="{ path: '/interview/detail/' + row.Id }" class="dropdown-item">Validée</router-link>
                          </li>
                        </ul>
                      </div> -->


                      <!-- <div class="custom-dropdown dropdown btn-group" v-if="row.Etat_du_devis==='A Planifier'">
                        <div class="btn-group" href="#" role="button" id="pendingTask" data-bs-toggle="dropdown"
                          aria-haspopup="true" aria-expanded="false">
                          <button type="button" class="btn btn-sm btn-dark">Gérer</button>
                          <div role="group" class="btn-group">
                            <div class="dropdown b-dropdown custom-dropdown show btn-group">
                              <a class="btn dropdown-toggle btn-dark"><svg xmlns="http://www.w3.org/2000/svg" width="24"
                                  height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                  stroke-linecap="round" stroke-linejoin="round" class="feather feather-chevron-down">
                                  <polyline points="6 9 12 15 18 9"></polyline>
                                </svg>
                              </a>
                            </div>
                          </div>
                        </div>
                        <ul class="dropdown-menu dropdown-menu-end">
                          <li>
                            <router-link role="button"  to="#" @click="changeStatus(row.Id,'Planifier')" class="dropdown-item">Planifier</router-link>
                          </li>
                          <li>
                            <router-link @click="changeStatus(row.Id,'Anomalies')"   to="#" role="button" class="dropdown-item">Anomalies</router-link>
                          </li>

                          <li>
                            <router-link  @click="changeStatus(row.Id,'Annuler')" to="#" class="dropdown-item">Annuler</router-link>
                          </li>
                        </ul>
                      </div> -->
                      
              
                        <router-link :to="`/interview/information/${row.Id}`">
                          <button type="button" class="btn btn-primary btn-sm mr-1">Voir</button>
                        </router-link>


                      <button type="button" v-if="row.Etat_du_devis === 'Brouillon'" class="btn btn-sm btn-dark" @click="changeStatus(row.Id,'Installer')">Installer</button>
                      
                      <button type="button" v-if="row.Etat_du_devis==='Installer'" class="btn btn-sm btn-dark" @click="closeIntervation(row.Id)">Valider</button>

                      <!--
                      <button type="button" v-if="row.Etat_du_devis==='Valider'" class="btn btn-sm btn-dark" @click="facture(row.Id,'Facture en cours')">
                        Factures en cours
                      </button>

                      <router-link type="button" :to="`attestation/add/${row.Id}`" v-if="row.Etat_du_devis==='Facture en cours'" class="btn btn-sm btn-dark">
                        Facturé
                      </router-link>

                      <button type="button" v-if="row.Etat_du_devis==='Facture'" class="btn btn-sm btn-dark" @click="signer(row.Id,'Signer')">
                        Signé
                      </button>
                      
                      -->    

                      <span class="badge badge-success" v-if="row.Etat_du_devis==='Signer'" >Signé</span>
                      <span class="badge badge-danger" v-if="row.Etat_du_devis==='Annuler'" >Annuler</span>
                      <span class="badge badge-warning" v-if="row.Etat_du_devis==='Anomalies'" >anomalies</span>

                      <button type="button" v-if="row.Etat_du_devis==='Signer'" class="badge" @click="changeStatus(row.Id,'Signer')">
                        
                      </button>

             
                       


                      
                      <router-link :to="`/interview/form/edit/${row.Id}`" v-if="row.Etat_du_devis==='A Planifier'"  href="javascript:void(0);" title="Edit" data-bs-toggle="tooltip"
                        data-bs-placement="top">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                          stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                          class="feather feather-edit-2">
                          <path d="M17 3a2.828 2.828 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5L17 3z">
                          </path>
                        </svg>
                      </router-link>

                      <router-link role="button"  @click="deleteIntervention(row.Id)" v-if="row.Etat_du_devis === 'A Planifier'" to="#" title="Delete" data-bs-toggle="tooltip"
                        data-bs-placement="top">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                          stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                          class="feather feather-trash">
                          <polyline points="3 6 5 6 21 6"></polyline>
                          <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                          </path>
                        </svg>
                      </router-link>

                    </div>



                  </template>
                </v-client-table>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>


    <!-- <div class="container">
      
      <div v-if="isLoading" class="d-flex justify-content-center">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      </div>
      <div v-else>

        <router-link class="btn btn-primary btn-mobile-plus mt-3 mb-3" to="/interview/form">+</router-link>

        <div class="row row-cols-md-2 row-cols-lg-3">
          <div v-for="intervention in interventions" :key="intervention.id" class="col mb-4">
            <div class="card shadow-sm border-intervention-status">
              <div class="card-header d-flex justify-content-between align-items-center bg-intervention-status"
                :class="{ 'bg-warning': intervention.status === 'En_attente', 'bg-info': intervention.status === 'En_cours', 'bg-success': intervention.status === 'Termine', 'bg-danger': intervention.status === 'Cancelled' }">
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
                  <button v-if="intervention.status !== 'Termine'" class="btn btn-sm btn-warning close_itervation mr-2"
                    @click="closeIntervation(intervention.id)">
                    Terminer
                  </button>

                  <router-link v-if="intervention.status !== 'Termine'"
                    class="btn btn-sm btn-primary edit_itervation mr-2"
                    :to="`/interview/form/edit/${intervention.id}`"><i class="fas fa-edit"></i></router-link>

                  <button type="button" class="btn btn-sm btn-danger delete_itervation"
                    @click="deleteIntervention(intervention.id)"><i class="fas fa-trash-alt"></i></button>

                  <router-link
                    :to="intervention.status_attestation === 'En_cours' ? `/attestation/add/${intervention.id}` : ''"
                    v-if="intervention.status_attestation === 'En_cours'"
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
    </div> -->



  </div>
</template>

<script setup>
import { ref, onMounted, watch, computed } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import Swal from 'sweetalert2';  // Import SweetAlert2
import jsPDF from 'jspdf';
import 'jspdf-autotable';
import { confirm,confirmstatus,showMessage } from '@/services/swal';

showMessage

import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Liste Interventions' });

const items_all = ref([]);
const items = ref([]);
const table_option = ref({
  perPage: 10,
  perPageValues: [5, 10, 20, 50, 100, 200],
  skin: 'table table-hover',
  columnsClasses: { action: 'actions text-center' },
  sortable: [],
  pagination: { nav: 'scroll', chunk: 5 },
  texts: {
    count: 'Affichage de {from} à {to} sur {count}',
    filter: '',
    filterPlaceholder: 'Rechercher...',
    limit: 'Résultats:',
  },
  resizableColumns: false,
});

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
const isLoading = ref(false);
const allinterview = ref([]);
const customers = ref([]);
const users = ref([]);
const selectedCustomer = ref('');
const selectedUser = ref('');

const interventionStatusColors = {
  En_attente: 'bg-warning',
  'En_cours': 'bg-info',
  Termine: 'bg-success',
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
    // items_all.value = items.value = response.data.interview;
    items_all.value = items.value = response.data.interview.map(intervention => ({
      Référence: intervention.ref,
      Etat_du_devis: intervention.status,
      Utilisateur: intervention.user ? intervention.user.name :'' || intervention.user? intervention.user.firstname : '',
      Tiers: intervention.customer ? intervention.customer.name :'' || intervention.customer? intervention.customer.firstname : '',
      Date_debut: intervention.date_debut,
      Date_fin: intervention.date_fin,
      Quantité_main_d_œuvre: intervention.quantite_mon,
      Id: intervention.id,
      // Montant: intervention.montant, 
      // Quantité_total: intervention.quantite_total, 
      // Motif: intervention.motif,
    }));

    customers.value = response.data.customers;
    users.value = response.data.users;


    pagination.value = {
      // prev_page_url: interventions.value.prev_page_url,
      // next_page_url: interventions.value.next_page_url,
      // links: interventions.value.links,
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
        const updatedInterventions = items.value.filter(intervention => intervention.id !== interventionId);
        items.value = updatedInterventions;
        console.log(`Intervention ${interventionId} supprimée avec succès.`);
        items.value = items.value.filter((d) => d.id != interventionId);
      } else {
        console.error(`Erreur lors de la suppression de l'intervention ${interventionId} :`, response);
      }
    } catch (error) {
      console.error(`Erreur lors de la suppression de l'intervention ${interventionId} :`, error);
    }
  }
};


const changeStatus= async(id,status)=>{
    const confirmed = await confirmstatus(status);
    if (confirmed) {
      let form = {
        status: status,
        intervention_id: id,
    }
    const response = await apiClient.post('interventions/changestatus', form);
    console.log('response', response);
    if(response.status===200){
      items_all.value = items.value.forEach(intervention => {
        console.log('intest',intervention)
        if (intervention.Id === id) {
          if (response.data && response.data.status) {
            intervention.Etat_du_devis = response.data.status;
          }
        }
      });
    showMessage(`Le statut de l\'intervention a été modifié en ${status} avec succès`, 'success');
    }
    
    }
} 

const facture = async(id,status)=>{
  const confirmed = await confirmstatus(status);
    if (confirmed) {
      let form = {
        status: status,
        id: id,
    }
    const response = await apiClient.post('interventions/facture', form);
    console.log('response', response);
    if(response.status===200){
      items_all.value = items.value.forEach(intervention => {
        console.log('intest',intervention)
        if (intervention.Id === id) {
          if (response.data && response.data.status) {
            intervention.Etat_du_devis = response.data.status;
          }
        }
      });
    showMessage(`Le statut de l\'intervention a été modifié en ${status} avec succès`, 'success');
    }
    
    }
}

const signer = async(id,status)=>{
  const confirmed = await confirmstatus(status);
    if (confirmed) {
      let form = {
        status: status,
        id: id,
    }
    const response = await apiClient.post('interventions/signer', form);
    console.log('response', response);
    if(response.status===200){
      items_all.value = items.value.forEach(intervention => {
        console.log('intest',intervention)
        if (intervention.Id === id) {
          if (response.data && response.data.status) {
            intervention.Etat_du_devis = response.data.status;
          }
        }
      });
    showMessage(`Le statut de l\'intervention a été modifié en ${status} avec succès`, 'success');
    }
    
    }
}

const closeIntervation = async (id) => {
  const confirmation = await Swal.fire({
    title: 'Valider l\'intervention ?', // Clear and concise title
    text: "Êtes-vous sûr(e) de vouloir valider cette intervention ? Cette action est irréversible.", // Informative and action-oriented text
    icon: 'warning',
    showCancelButton: true,
    confirmButtonColor: '#3085d6', 
    cancelButtonColor: '#d33',     
    confirmButtonText: 'Oui, fermer', 
    cancelButtonText: 'Annuler',
  });

  if (!confirmation.isConfirmed) {
    return; // User canceled confirmation
  }

  try {
      let form_valider = {id:id,motif:''}
    const responseCloseIntervention = await apiClient.post(`/interventions/valider`,form_valider);
    console.log('responseCloseIntervention:', responseCloseIntervention);

    if (responseCloseIntervention.status === 200) {
      items.value.forEach(intervention => {
        if (intervention.Id === id) {
          if (responseCloseIntervention.data && responseCloseIntervention.data.status) {
            intervention.Etat_du_devis = responseCloseIntervention.data.status;
          }
        }
      });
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



const columns = ref([
  //'Id',
  'Référence',
  'Etat_du_devis',
  'Utilisateur',
  'Tiers',
  'Date_debut',
  'Date_fin',
  'Quantité_main_d_œuvre',
  'actions'
]);




const calculateFilteredTotal = () => {
  const filteredTotals = {
    Quantité_main_d_œuvre: 0,
    Quantité_ch: 0,
    Quantité_sa: 0,
    Quantité_matériel_de_nettoyage: 0,
    Quantité_sl: 0,
  };

  for (const row of items.value) {
    filteredTotals.Quantité_main_d_œuvre += row.Quantité_main_d_œuvre;
    filteredTotals.Quantité_ch += row.Quantité_ch;
    filteredTotals.Quantité_sa += row.Quantité_sa;
    filteredTotals.Quantité_matériel_de_nettoyage += row.Quantité_matériel_de_nettoyage;
    filteredTotals.Quantité_sl += row.Quantité_sl;
  }

  return filteredTotals;
};

const calculateFilteredTotals = (items) => {
  const filteredTotals = {
    Quantité_main_d_œuvre: 0,
    Quantité_ch: 0,
    Quantité_sa: 0,
    Quantité_matériel_de_nettoyage: 0,
    Quantité_sl: 0,
  };

  for (const row of items) {
    filteredTotals.Quantité_main_d_œuvre += row.Quantité_main_d_œuvre || 0;
    filteredTotals.Quantité_ch += row.Quantité_ch || 0;
    filteredTotals.Quantité_sa += row.Quantité_sa || 0;
    filteredTotals.Quantité_matériel_de_nettoyage += row.Quantité_matériel_de_nettoyage || 0;
    filteredTotals.Quantité_sl += row.Quantité_sl || 0;
  }

  return filteredTotals;
};





const min_date = ref('');
const max_date = ref('');

const filter_customer = ref('');


const date_range_change = () => {
  let dt = items_all.value;

  console.log('min_date.value', min_date.value);

  const targetDate = new Date(min_date.value);
  const previousDay = new Date(targetDate.setDate(targetDate.getDate() - 1));

  const minDateObj = min_date.value ? new Date(min_date.value) : null;
  const maxDateObj = max_date.value ? new Date(max_date.value) : null;

  // Combined filter logic
  if (minDateObj) {
    dt = dt.filter(
      (d) =>
        new Date(d.Date_debut) >= minDateObj &&
        (!maxDateObj || new Date(d.Date_fin) <= maxDateObj)
    );
  }
  items.value = dt;
};




const filteredItemsCustomer = () => {

  if (selectedCustomer.value) {

    const dt = items_all.value;
    const filteredDt = dt.filter((item) => item.Tiers === selectedCustomer.value);
    console.log('filteredDt', filteredDt);
    items.value = filteredDt;
  } else {
    items.value = items_all.value;
  }


}

const filteredItemsUser = () => {
  if (selectedUser.value) {
    const dt = items_all.value;
    const filteredDt = dt.filter((item) => item.Utilisateur === selectedUser.value);
    items.value = filteredDt;
  } else {
    items.value = items_all.value;
  }

}





const export_table = (type) => {
  let cols = columns.value.filter((d) => d != 'profile' && d != 'action');
  let records = items.value;
  let filename = 'table';

  if (type == 'csv') {
    let coldelimiter = ',';
    let linedelimiter = '\n';
    let result = cols
      .map((d) => {
        return capitalize(d);
      })
      .join(coldelimiter);
    result += linedelimiter;
    records.map((item) => {
      cols.map((d, index) => {
        if (index > 0) {
          result += coldelimiter;
        }
        let val = item[d] ? item[d] : '';
        result += val;
      });
      result += linedelimiter;
    });

    if (result == null) return;
    if (!result.match(/^data:text\/csv/i) && !window.navigator.msSaveOrOpenBlob) {
      var data = 'data:application/csv;charset=utf-8,' + encodeURIComponent(result);
      var link = document.createElement('a');
      link.setAttribute('href', data);
      link.setAttribute('download', filename + '.csv');
      link.click();
    } else {
      var blob = new Blob([result]);
      if (window.navigator.msSaveOrOpenBlob) {
        window.navigator.msSaveBlob(blob, filename + '.csv');
      }
    }
  } else if (type == 'print') {
    var rowhtml = '<p>' + filename + '</p>';
    rowhtml +=
      '<table style="width: 100%; " cellpadding="0" cellcpacing="0"><thead><tr style="color: #515365; background: #eff5ff; -webkit-print-color-adjust: exact; print-color-adjust: exact; "> ';
    cols.map((d) => {
      rowhtml += '<th>' + capitalize(d) + '</th>';
    });
    rowhtml += '</tr></thead>';
    rowhtml += '<tbody>';

    records.map((item) => {
      rowhtml += '<tr>';
      cols.map((d) => {
        let val = item[d] ? item[d] : '';
        rowhtml += '<td>' + val + '</td>';
      });
      rowhtml += '</tr>';
    });
    rowhtml +=
      '<style>body {font-family:Arial; color:#495057;}p{text-align:center;font-size:18px;font-weight:bold;margin:15px;}table{ border-collapse: collapse; border-spacing: 0; }th,td{font-size:12px;text-align:left;padding: 4px;}th{padding:8px 4px;}tr:nth-child(2n-1){background:#f7f7f7; }</style>';
    rowhtml += '</tbody></table>';
    var winPrint = window.open('', '', 'left=0,top=0,width=1000,height=600,toolbar=0,scrollbars=0,status=0');
    winPrint.document.write('<title>Print</title>' + rowhtml);
    winPrint.document.close();
    winPrint.focus();
    winPrint.print();
    // winPrint.close();
  } else if (type == 'pdf') {
    cols = cols.map((d) => {
      return { header: capitalize(d), dataKey: d };
    });
    const doc = new jsPDF('l', 'pt', cols.length > 10 ? 'a3' : 'a4');
    doc.autoTable({
      headStyles: { fillColor: '#eff5ff', textColor: '#515365' },
      columns: cols,
      body: records,
      styles: { overflow: 'linebreak' },
      pageBreak: 'auto',
      margin: { top: 45 },
      didDrawPage: () => {
        doc.text('Export Table', cols.length > 10 ? 535 : 365, 30);
      },
    });
    doc.save(filename + '.pdf');
  }
};

const excel_columns = () => {
  return {
    Name: 'name',
    Superficie: 'superficie',
    Status: 'status',
    Age: 'age',
    'Date': 'Date',
    Cout_Materiel: 'Cout_Materiel',
  };
};
const excel_items = () => {
  return items.value;
};
const capitalize = (text) => {
  return text
    .replace('_', ' ')
    .replace('-', ' ')
    .toLowerCase()
    .split(' ')
    .map((s) => s.charAt(0).toUpperCase() + s.substring(1))
    .join(' ');
};

</script>

<style scoped></style>