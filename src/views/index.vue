<!-- <template>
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

<style scoped></style> -->



<template>
  <div class="">
    <div class="">
      <div v-if="isLoading" class="d-flex justify-content-center">
        <div class="loader multi-loader mx-auto"></div>
      </div>
      <div v-else v-scroll-spy class="row">

        <div id="chartColumn" class="col-xl-6 col-md-6 col-lg-6 col-sm-6 col-xs-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Montant de facture par mois</h6>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_3" height="350" type="bar" :options="options_3" :series="series_3"></apexchart>
            </div>
          </div>
        </div>

        <div id="chartColumn" v-if="invoices && invoices.length>0" class="col-xl-6 col-md-6 col-lg-6 col-sm-6 col-xs-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Détail des 3 dernières factures émises</h6>
                  </div>
              </div>
            </div>
            <div class="panel br-6 p-0">
              <div class="custom-table">
                <div class="">
                  <div class="table-responsive">
                    <table class="improved-table"> 
                      <tbody>
                        <tr v-for="invoice in invoices" :key="invoice.id">
                          <td>{{invoice.invoiceNumber}}</td>
                          <td v-if="invoice.amount">{{invoice.amount}} €</td>
                          <td>{{invoice.created_at_raw}}</td>
                        </tr>
                        
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        
        <div id="chartColumn" v-if="customer_draft && customer_draft.length > 0" class="col-xl-6 col-md-6 col-lg-6 col-sm-6 col-xs-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Liste des 5 derniers brouillons en attente de validation</h6>
                  </div>
              </div>
            </div>
            <div class="panel br-6 p-0">
              <div class="custom-table">
                <div class="">
                  <div class="table-responsive">
                    <table class="improved-table"> 
                      <tbody>
                        <tr v-for="invoice in customer_draft" :key="invoice.id">
                          <td>{{invoice.ref}}</td>
                          <td>{{invoice.name}} {{invoice.firstname}}</td>
                          <td>{{invoice.superficie}}  m²</td>
                          <td>{{invoice.created_at_row}}</td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div id="chartColumn" v-if="customer_invoices && customer_invoices.length > 0" class="col-xl-6 col-md-6 col-lg-6 col-sm-6 col-xs-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Les 5 plus anciennes factures client impayées</h6>
                  </div>
              </div>
            </div>
            <div class="panel br-6 p-0">
              <div class="custom-table">
                <div class="">
                  <div class="table-responsive">
                    <table class="improved-table"> 
                      <tbody>
                        <tr v-for="invoice in customer_invoices" :key="invoice.id">
                          <td v-if="invoice.name">{{invoice.name}}</td>
                          <td v-if="invoice.firstname">{{invoice.firstname}}</td>
                          <td v-if="invoice.amount">{{invoice.amount}} $</td>
                          <td>{{invoice.created_at_row}}</td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                <div class="widget widget-top-selling-products">
                    <div class="widget-heading">
                        <h5>Top Selling Product</h5>
                    </div>

                    <div class="widget-content table-responsive">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th><div class="th-content">Product</div></th>
                                    <th><div class="th-content th-heading">Price</div></th>
                                    <th><div class="th-content th-heading">Discount</div></th>
                                    <th><div class="th-content">Sold</div></th>
                                    <th><div class="th-content">Source</div></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>
                                        <div class="td-content d-flex">
                                            <img src="@/assets/images/product-headphones.jpg" alt="product" />
                                            <div class="align-self-center">
                                                <p class="prd-name">Headphone</p>
                                                <p class="prd-category text-primary">Digital</p>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="pricing">$168.09</span></div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="discount-pricing">$60.09</span></div>
                                    </td>
                                    <td><div class="td-content">170</div></td>
                                    <td>
                                        <div class="td-content">
                                            <a href="javascript:void(0);" class="text-danger"
                                                ><svg
                                                    xmlns="http://www.w3.org/2000/svg"
                                                    width="24"
                                                    height="24"
                                                    viewBox="0 0 24 24"
                                                    fill="none"
                                                    stroke="currentColor"
                                                    stroke-width="2"
                                                    stroke-linecap="round"
                                                    stroke-linejoin="round"
                                                    class="feather feather-chevrons-right"
                                                >
                                                    <polyline points="13 17 18 12 13 7"></polyline>
                                                    <polyline points="6 17 11 12 6 7"></polyline>
                                                </svg>
                                                Direct</a
                                            >
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="td-content d-flex">
                                            <img src="@/assets/images/product-shoes.jpg" alt="product" />
                                            <div class="align-self-center">
                                                <p class="prd-name">Shoes</p>
                                                <p class="prd-category text-warning">Faishon</p>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="pricing">$108.09</span></div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="discount-pricing">$47.09</span></div>
                                    </td>
                                    <td><div class="td-content">130</div></td>
                                    <td>
                                        <div class="td-content">
                                            <a href="javascript:void(0);" class="text-primary"
                                                ><svg
                                                    xmlns="http://www.w3.org/2000/svg"
                                                    width="24"
                                                    height="24"
                                                    viewBox="0 0 24 24"
                                                    fill="none"
                                                    stroke="currentColor"
                                                    stroke-width="2"
                                                    stroke-linecap="round"
                                                    stroke-linejoin="round"
                                                    class="feather feather-chevrons-right"
                                                >
                                                    <polyline points="13 17 18 12 13 7"></polyline>
                                                    <polyline points="6 17 11 12 6 7"></polyline>
                                                </svg>
                                                Google</a
                                            >
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="td-content d-flex">
                                            <img src="@/assets/images/product-watch.jpg" alt="product" />
                                            <div class="align-self-center">
                                                <p class="prd-name">Watch</p>
                                                <p class="prd-category text-danger">Accessories</p>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="pricing">$88.00</span></div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="discount-pricing">$20.00</span></div>
                                    </td>
                                    <td><div class="td-content">66</div></td>
                                    <td>
                                        <div class="td-content">
                                            <a href="javascript:void(0);" class="text-warning"
                                                ><svg
                                                    xmlns="http://www.w3.org/2000/svg"
                                                    width="24"
                                                    height="24"
                                                    viewBox="0 0 24 24"
                                                    fill="none"
                                                    stroke="currentColor"
                                                    stroke-width="2"
                                                    stroke-linecap="round"
                                                    stroke-linejoin="round"
                                                    class="feather feather-chevrons-right"
                                                >
                                                    <polyline points="13 17 18 12 13 7"></polyline>
                                                    <polyline points="6 17 11 12 6 7"></polyline>
                                                </svg>
                                                Ads</a
                                            >
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="td-content d-flex">
                                            <img src="@/assets/images/product-laptop.jpg" alt="product" />
                                            <div class="align-self-center">
                                                <p class="prd-name">Laptop</p>
                                                <p class="prd-category text-primary">Digital</p>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="pricing">$110.00</span></div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="discount-pricing">$33.00</span></div>
                                    </td>
                                    <td><div class="td-content">35</div></td>
                                    <td>
                                        <div class="td-content">
                                            <a href="javascript:void(0);" class="text-info"
                                                ><svg
                                                    xmlns="http://www.w3.org/2000/svg"
                                                    width="24"
                                                    height="24"
                                                    viewBox="0 0 24 24"
                                                    fill="none"
                                                    stroke="currentColor"
                                                    stroke-width="2"
                                                    stroke-linecap="round"
                                                    stroke-linejoin="round"
                                                    class="feather feather-chevrons-right"
                                                >
                                                    <polyline points="13 17 18 12 13 7"></polyline>
                                                    <polyline points="6 17 11 12 6 7"></polyline>
                                                </svg>
                                                Email</a
                                            >
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="td-content d-flex">
                                            <img src="@/assets/images/product-camera.jpg" alt="product" />
                                            <div class="align-self-center">
                                                <p class="prd-name">Camera</p>
                                                <p class="prd-category text-primary">Digital</p>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="pricing">$126.04</span></div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="discount-pricing">$26.04</span></div>
                                    </td>
                                    <td><div class="td-content">30</div></td>
                                    <td>
                                        <div class="td-content">
                                            <a href="javascript:void(0);" class="text-secondary"
                                                ><svg
                                                    xmlns="http://www.w3.org/2000/svg"
                                                    width="24"
                                                    height="24"
                                                    viewBox="0 0 24 24"
                                                    fill="none"
                                                    stroke="currentColor"
                                                    stroke-width="2"
                                                    stroke-linecap="round"
                                                    stroke-linejoin="round"
                                                    class="feather feather-chevrons-right"
                                                >
                                                    <polyline points="13 17 18 12 13 7"></polyline>
                                                    <polyline points="6 17 11 12 6 7"></polyline>
                                                </svg>
                                                Referral</a
                                            >
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
        </div> -->
        


        <!-- <div id="chartColumnStacked" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Facture client Par Mois</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_4" height="350" type="bar" :options="options_4" :series="series_4"></apexchart>
            </div>
          </div>
        </div>


        <div id="chartBar" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Simple Bar</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_5" height="350" type="bar" :options="options_5" :series="series_5"></apexchart>
            </div>
          </div>
        </div>


        <div id="chartMixed" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Mixed</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_6" height="350" type="line" :options="options_6" :series="series_6"></apexchart>
            </div>
          </div>
        </div>

        <div id="chartDonut" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Donut</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_7" height="350" type="donut" :options="options_7" :series="series_7"></apexchart>
            </div>
          </div>
        </div>

        <div id="chartRadial" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Radial</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_8" height="350" type="radialBar" :options="options_8" :series="series_8">
              </apexchart>
            </div>
          </div>
        </div>

        <div id="chartLine" class="col-xl-12 layout-top-spacing layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Apex (Simple)</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_1" height="350" type="line" :options="options_1" :series="series_1"></apexchart>
            </div>
          </div>
        </div>

        <div id="chartArea" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Simple Area</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_2" height="350" type="area" :options="options_2" :series="series_2"></apexchart>

              <button type="button" class="btn btn-default toggle-code-snippet"
                @click="toggleCode('code2')"><span>Code</span></button>

            </div>
          </div>
        </div> -->
    
      </div>

    </div>
  </div>
</template>

<script setup>
import '@/assets/sass/widgets/widgets.scss';
import { computed, ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import apexchart from 'vue3-apexcharts';
import { useStore } from 'vuex';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Acceuil' });
import Shimmer from "vue3-loading-shimmer";

// import '@/assets/sass/scrollspyNav.scss';
// import highlight from '@/components/plugins/highlight.vue';

const invoiceData = ref([]);
const series_3 = ref([]);
const invoices = ref([]);
const customer_draft = ref([]);
const customer_invoices = ref([]);
const isLoading = ref(false);



const store = useStore();

const code_arr = ref([]);
//Simple Line
const series_1 = ref([{ name: 'Desktops', data: [10, 41, 35, 51, 49, 62, 69, 91, 148] }]);

//Simple Area
const series_2 = ref([
  { name: 'series1', data: [31, 40, 28, 51, 42, 109, 100] },
  { name: 'series2', data: [11, 32, 45, 32, 34, 52, 41] },
]);

//Simple Column
/* const series_3 = ref([
     { name: 'Net Profit', data: [44, 55, 57, 56, 61, 58, 63, 60, 66] },
     { name: 'Revenue', data: [76, 85, 101, 98, 87, 105, 91, 114, 94] },
 ]);
*/
//Simple Column Stacked
const series_4 = [
  { name: 'PRODUCT A', data: [44, 55, 41, 67, 22, 43] },
  { name: 'PRODUCT B', data: [13, 23, 20, 8, 13, 27] },
  { name: 'PRODUCT C', data: [11, 17, 15, 15, 21, 14] },
  { name: 'PRODUCT D', data: [21, 7, 25, 13, 22, 8] },
];

//Simple Bar
const series_5 = ref([{ data: [400, 430, 448, 470, 540, 580, 690, 1100, 1200, 1380] }]);

//Mixed
const series_6 = ref([
  { name: 'Website Blog', type: 'column', data: [440, 505, 414, 671, 227, 413, 201, 352, 752, 320, 257, 160] },
  { name: 'Social Media', type: 'line', data: [23, 42, 35, 27, 43, 22, 17, 31, 22, 22, 12, 16] },
]);

//Donut
const series_7 = ref([44, 55, 41, 17]);

//Radial
const series_8 = ref([44, 55, 67, 83]);

//Simple Line
const options_1 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false }, zoom: { enabled: false } },
    dataLabels: { enabled: false },
    stroke: { curve: 'straight' },
    title: { text: 'Product Trends by Month', align: 'left', style: { fontWeight: 'normal' } },
    grid: { row: { colors: [is_dark ? '#3b3f5c' : '#f1f2f3', 'transparent'], opacity: 0.5 }, borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    xaxis: { categories: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep'] },
    tooltip: { theme: is_dark ? 'dark' : 'light' },
  };
});

//Simple Area
const options_2 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false } },
    dataLabels: { enabled: false },
    stroke: { curve: 'smooth' },
    xaxis: {
      type: 'datetime',
      categories: ['2018-09-19T00:00:00', '2018-09-19T01:30:00', '2018-09-19T02:30:00', '2018-09-19T03:30:00', '2018-09-19T04:30:00', '2018-09-19T05:30:00', '2018-09-19T06:30:00'],
    },
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    tooltip: { theme: is_dark ? 'dark' : 'light', x: { format: 'dd/MM/yy HH:mm' } },
  };
});

//Simple Column
// const options_3 = computed(() => {
//     const is_dark = store.state.is_dark_mode;
//     return {
//         chart: { toolbar: { show: false } },
//         dataLabels: { enabled: false },
//         stroke: { show: true, width: 2, colors: ['transparent'] },
//         plotOptions: { bar: { horizontal: false, columnWidth: '55%', borderRadius: 8 } },
//         xaxis: { categories: ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct'] },
//         yaxis: { title: { text: '$ (thousands)', style: { fontWeight: 'normal' } } },
//         grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
//         fill: { opacity: 1 },
//         tooltip: {
//             theme: is_dark ? 'dark' : 'light',
//             y: {
//                 formatter: function (val) {
//                     return '$ ' + val + ' thousands';
//                 },
//             },
//         },
//     };
// });

//Simple Column Stacked
const options_4 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { stacked: true, toolbar: { show: false } },
    responsive: [{ breakpoint: 480, options: { legend: { position: 'bottom', offsetX: -10, offsetY: 5 } } }],
    plotOptions: { bar: { horizontal: false } },
    xaxis: { type: 'datetime', categories: ['01/01/2011 GMT', '01/02/2011 GMT', '01/03/2011 GMT', '01/04/2011 GMT', '01/05/2011 GMT', '01/06/2011 GMT'] },
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    fill: { opacity: 1 },
    legend: { position: 'right', offsetY: 40 },
    tooltip: { theme: is_dark ? 'dark' : 'light' },
  };
});

//Simple Bar
const options_5 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false } },
    dataLabels: { enabled: false },
    plotOptions: { bar: { horizontal: true } },
    xaxis: { categories: ['South Korea', 'Canada', 'United Kingdom', 'Netherlands', 'Italy', 'France', 'Japan', 'United States', 'China', 'Germany'] },
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    tooltip: { theme: is_dark ? 'dark' : 'light' },
  };
});

//Mixed
const options_6 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false } },
    dataLabels: { enabled: false },
    stroke: { width: [0, 4] },
    title: { text: 'Traffic Sources', align: 'left', style: { fontWeight: 'normal' } },
    labels: [
      '01 Jan 2001',
      '02 Jan 2001',
      '03 Jan 2001',
      '04 Jan 2001',
      '05 Jan 2001',
      '06 Jan 2001',
      '07 Jan 2001',
      '08 Jan 2001',
      '09 Jan 2001',
      '10 Jan 2001',
      '11 Jan 2001',
      '12 Jan 2001',
    ],
    xaxis: { type: 'datetime' },
    yaxis: [
      { title: { text: 'Website Blog' }, style: { fontWeight: 'normal' } },
      { opposite: true, title: { text: 'Social Media' } },
    ],
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    tooltip: { theme: is_dark ? 'dark' : 'light' },
  };
});

//Donut
const options_7 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false } },
    stroke: { colors: is_dark ? '#191e3a' : 'transparent' },
    responsive: [{ breakpoint: 480, options: { chart: { width: 200 }, legend: { position: 'bottom' } } }],
  };
});

//Radial
const options_8 = computed(() => {
  return {
    chart: { toolbar: { show: false } },
    plotOptions: {
      radialBar: {
        dataLabels: {
          total: {
            show: true,
            fontSize: '24px',
            fontWeight: 'normal',
            label: 'Total',
            formatter: function () {
              return 249;
            },
          },
        },
      },
    },
    labels: ['Apples', 'Oranges', 'Bananas', 'Berries'],
  };
});

const toggleCode = (name) => {
  if (code_arr.value.includes(name)) {
    code_arr.value = code_arr.value.filter((d) => d != name);
  } else {
    code_arr.value.push(name);
  }
};

const getMonthFromIsoString = (dateString) => {
  const date = new Date(dateString);
  const month = date.getMonth();
  return month;
}


const getInvoices = async () => {
  isLoading.value = true; // Set loading flag before request

  try {
    const invoiceResponse = await apiClient.get('/invoices');
    console.log('invoiceResponse.data', invoiceResponse.data);
    invoices.value = invoiceResponse.data.last_five_invoices;
    customer_draft.value = invoiceResponse.data.last_five_customer_draft;
    customer_invoices.value = invoiceResponse.data.ancienne_five_customer_invoice;

    invoiceData.value = invoiceResponse.data.invoices.map(invoice => ({
      month: getMonthFromIsoString(invoice.created_at),
      amount: parseFloat(invoice.amount),
      cumac: parseFloat(invoice.cumac),
    }));

    const amountsByMonth = Array(12).fill(0);
    invoiceData.value.forEach(invoice => {
      amountsByMonth[invoice.month] += invoice.amount;
    });

    series_3.value = [
      {
        name: 'Factures',
        data: amountsByMonth
      },
    ];

    console.log('invoiceData.value', invoiceData.value);
  } catch (error) {
    console.error('Error fetching invoices:', error);
  } finally {
    isLoading.value = false; // Set loading flag to false after request
  }
};



// const getInvoices = async () => {
//   isLoading.value = true; // Set loading flag before request

//   try {
//     const invoiceResponse = await apiClient.get('/invoices');
//     console.log('invoiceResponse.data',invoiceResponse.data);
//     invoices.value =invoiceResponse.data.last_five_invoices;
//     customer_draft.value =invoiceResponse.data.last_five_customer_draft;
//     customer_invoices.value =invoiceResponse.data.ancienne_five_customer_invoice;
    
    
//     invoiceData.value = invoiceResponse.data.invoices.map(invoice => ({
//       month: getMonthFromIsoString(invoice.created_at),
//       amount: parseFloat(invoice.amount),
//       cumac: parseFloat(invoice.cumac),
//     }));




//     series_3.value = [
//       {
//         name: 'Factures',
//         data: invoiceData.value.map(invoice => invoice.amount)
//       },
//       // { name: 'Cumac', data: invoiceData.value.map(invoice => invoice.cumac)  },
//     ]
//     console.log('invoiceData.value', invoiceData.value);
//   } catch (error) {
//     console.error('Error fetching invoices:', error);
//   }finally {
//     isLoading.value = false; // Set loading flag to false after request
//   }
// };




 onMounted(async () => {
   await getInvoices();
 });

 const options_3 = computed(() => {
  const is_dark = store.state.is_dark_mode;

  return {
    chart: { toolbar: { show: false } },
    dataLabels: { enabled: false },
    stroke: { show: true, width: 2, colors: ['transparent'] },
    plotOptions: { bar: { horizontal: false, columnWidth: '55%', borderRadius: 8 } },
    xaxis: {
      categories: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']
    },
    yaxis: { title: { text: '$ (Montant)', style: { fontWeight: 'normal' } } },
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    fill: { opacity: 1 },
    tooltip: {
      theme: is_dark ? 'dark' : 'light',
      y: {
        formatter: function (val) {
          return '$ ' + val + ' Montant';
        },
      },
    },
  };
});

//  const options_3 = computed(() => {
//    const is_dark = store.state.is_dark_mode;

//    return {
//      chart: { toolbar: { show: false } },
//      dataLabels: { enabled: false },
//      stroke: { show: true, width: 2, colors: ['transparent'] },
//     plotOptions: { bar: { horizontal: false, columnWidth: '55%', borderRadius: 8 } },
    
//      xaxis: {
//        categories: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']
//        // categories: invoiceData.value.map(invoice => ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']
//        // [invoice.month]) 
//      },
    
//      yaxis: { title: { text: '$ (Montant)', style: { fontWeight: 'normal' } } },
//      grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
//      fill: { opacity: 1 },
//      tooltip: {
//        theme: is_dark ? 'dark' : 'light',
//        y: {
//          formatter: function (val) {
//            return '$ ' + val + ' Montant';
//          },
//        },
//      },
//    };
//  });
 

</script>
<style scoped>
.improved-table {
  width: 100%; 
  border-collapse: collapse; 
  margin: 1rem; 
}

.improved-table th,
.improved-table td {
  padding: 0.5rem 1rem;
  border: 1px solid #ddd; 
}

.improved-table thead th {
  background-color: #f2f2f2;
  text-align: left; 
}

.invoice-tooltip {
  /* Style the tooltip element */
  position: absolute;
  background-color: #fff;
  border: 1px solid #ddd;
  box-shadow: 0 0 3px rgba(0, 0, 0, 0.2);
  padding: 10px;
  z-index: 1;
  display: none; /* Initially hidden */
}

.improved-table tr:hover + .invoice-tooltip {
  display: block; /* Display tooltip on hover */
}

</style>
<style>
// you must manually enter its width and height and other properties because we want to give you full control
.whatever {
  height: 200px;
  width: 200px;
  border-radius: 0.5rem;
}
</style>