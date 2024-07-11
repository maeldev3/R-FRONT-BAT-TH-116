<!-- <template>
  <div class="container">
    <div class="row mb-4">
      <div class="col-md-6">
        <h6>Liste des clients</h6>
      </div>
      <div class="col-md-6 text-right">
        <router-link to="/user/form/add" class="btn btn-primary btn btn-xs" type="button">+</router-link>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border" role="status">
          <span class="visually-hidden"></span>
        </div>
      </div>
    </div>

    
    <div v-else class="card-body">
      <div id="example2_wrapper" class="dataTables_wrapper dt-bootstrap4">
        <div class="row">
          <div class="col-sm-12">
            <table id="example2" class="table table-bordered table-hover dataTable dtr-inline"
              aria-describedby="example2_info">
              <thead>
                <tr>
                  <th>Name</th>
                  <th>Profession</th>
                  <th>Address</th>
                  <th>Phone</th>
                  <th>Nature Travaux</th>
                  <th>Code Agent</th>
                  <th>Date Heure Intervation</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="user in users.data" :key="user.id">
                  <td>{{ user.name }} {{ user.firstname }}</td>
                  <td>{{ user.profession }}</td>
                  <td>{{ user.address }}</td>
                  <td>{{ user.phone }}</td>
                  <td>{{ user.nature_travaux }}</td>
                  <td>{{ user.user.name  }} {{ user.user.firstname  }} <small class="badge bg-primary">{{ user.user.role.name  }}</small></td>
                  <td>{{ user.date_heure_intervation }}</td>
                  <td> <span :class="{ 'bg-warning': user.status === 'Pending', 'bg-info': user.status === 'InProgress', 'bg-success': user.status === 'Completed', 'bg-danger': user.status === 'Cancelled' }"> {{ user.status }}</span></td>
                  <td>
                    <div class="row">
                      <div class="col-md-6">
                        <router-link :to="`/user/form/edit/€{user.id}`" class="btn btn-xs btn-warning"> <i class="fas fa-edit"></i></router-link>
                      </div>
                      <div class="col-md-6">
                        <button class="btn btn-xs btn-danger" @click="confirmDelete(user.id)"> <i class="fas fa-trash-alt"></i></button>
                      </div>
                    </div>
                  </td>
                </tr>
              </tbody>
              <tfoot>
                <tr>
                  <th>Name</th>
                  <th>Profession</th>
                  <th>Address</th>
                  <th>Phone</th>
                  <th>Nature Travaux</th>
                  <th>Code Agent</th>
                  <th>Date Heure Intervation</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </tfoot>
            </table>
          </div>
        </div>
        <div class="row mb-5">
          <div class="col-sm-12">
            <nav aria-label="Page navigation">
              <ul class="pagination">
                <li class="page-item" :class="{ disabled: !users.prev_page_url }">
                  <a class="page-link" href="#" @click.prevent="fetchUsers(users.prev_page_url)">Précédent</a>
                </li>
                <li class="page-item" :class="{ disabled: !users.next_page_url }">
                  <a class="page-link" href="#" @click.prevent="fetchUsers(users.next_page_url)">Suivant</a>
                </li>
              </ul>
            </nav>
          </div>
        </div>
      </div>
    </div>

    
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="deleteModalLabel">Confirmer la suppression</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body">
            Êtes-vous sûr de vouloir supprimer ce client ?
          </div>
          <div class="modal-footer">
            <div class="row">
              <div class="col-md-6">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
              </div>

              <div class="col-md-6">
              <button type="button" class="btn btn-danger" @click="deleteUser">Supprimer</button>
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
import { Modal } from 'bootstrap';

import {showMessage} from '@/services/swal';

const router = useRouter();
const users = ref([]);
const isLoading = ref(false);
const error = ref(null);
const userIdToDelete = ref(null);

const fetchUsers = async (url = '/customer') => {
  isLoading.value = true;
  try {
    const response = await apiClient.get(url);
    console.log('user', response.data);
    users.value = response.data;
  } catch (err) {
    error.value = err;
    console.error('Erreur lors de la récupération des opérations:', err);
  } finally {
    isLoading.value = false;
  }
};

const confirmDelete = (id) => {
  userIdToDelete.value = id;
  const deleteModal = new Modal(document.getElementById('deleteModal'));
  deleteModal.show();
};

const deleteUser = async () => {
  try {
    await apiClient.delete(`/customer/€{userIdToDelete.value}`);
    fetchUsers(); // Refresh the list after deletion
    showMessage('Client a été bien supprimé.','danger');
  } catch (err) {
    console.error('Erreur lors de la suppression du client:', err);
  } finally {
    const deleteModal = Modal.getInstance(document.getElementById('deleteModal'));
    deleteModal.hide();
  }
};

onMounted(() => {
  fetchUsers();
});
</script>

<style  scoped>

.row {
  display: flex;
}

.col-md-6 {
  flex: 1;
}

.btn-xs {
  font-size: 0.8rem; 
  padding: 5px 8px; 
}

</style> -->


<template>
  <div class="">
    <div class="mb-5">

      <div v-if="isLoading" class="d-flex justify-content-center">
        <div class="loader dual-loader mx-auto"></div>
      </div>

      <div v-else v-scroll-spy class="row">
        <div id="chartDonut" class="col-xl-6 col-md-12 col-lg-6 col-sm-12 col-xs-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Statistiques-Proposition Commercial</h6>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_7" height="350" type="donut" :options="options_7" :series="series_7"></apexchart>
            </div>
          </div>
        </div>

        <div id="" v-if="customerinvoices && customerinvoices.length> 0"  class="col-xl-6 col-md-6 col-lg-6 col-sm-12 col-xs-12 layout-spacing mb-4">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Historique des 3 dernières factures client</h6>
                </div>
              </div>
            </div>
            <div class="panel br-6 p-0">
              <div class="custom-table">
                <div class="">
                  <div class="table-responsive">
                    <table class="improved-table">
                      <tbody>
                        <tr v-for="invoice in customerinvoices" :key="invoice.id">
                          <td>{{ invoice.name }}</td>
                          <td>{{ invoice.firstname }}</td>
                          <td v-if="invoice.amount">{{ invoice.amount }}</td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div id="" v-if="customerdraft && customerdraft.length > 0 " class="col-xl-6 col-md-6 col-lg-6 col-sm-12 col-xs-12 layout-spacing mb-4">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Aperçu des 3 derniers brouillons client</h6>
                </div>
              </div>
            </div>
            <div class="panel br-6 p-0">
              <div class="custom-table">
                <div class="">
                  <div class="table-responsive">
                    <table class="improved-table">
                      <tbody>
                        <tr v-for="invoice in customerdraft" :key="invoice.id">
                          <td>{{ invoice.name }}</td>
                          <td>{{ invoice.firstname }}</td>
                          <td>{{ invoice.superficie }} m²</td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>


        <div id="" v-if="customeropen && customeropen.length>0 " class="col-xl-6 col-md-6 col-lg-6 col-sm-12 col-xs-12 layout-spacing mb-4">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Les 3 clients qui ont été payés le plus récemment</h6>
                </div>
              </div>
            </div>
            <div class="panel br-6 p-0">
              <div class="custom-table">
                <div class="">
                  <div class="table-responsive">
                    <table class="improved-table">
                      <tbody>
                        <tr v-for="invoice in customeropen" :key="invoice.id">
                          <td>{{ invoice.name }}</td>
                          <td>{{ invoice.firstname }}</td>
                          <td>{{ invoice.superficie }}m²</td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div id="" v-if="customersigned && customersigned.length>0" class="col-xl-6 col-md-6 col-lg-6 col-sm-6 col-xs-12 layout-spacing mb-4">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Les 4 clients les plus récents ayant signé</h6>
                </div>
              </div>
            </div>
            <div class="panel br-6 p-0">
              <div class="custom-table">
                <div class="">
                  <div class="table-responsive">
                    <table class="improved-table">
                      <tbody>
                        <tr v-for="invoice in customersigned" :key="invoice.id">
                          <td>{{ invoice.name }}</td>
                          <td>{{ invoice.firstname }}</td>
                          <td v-if="invoice.amount">{{ invoice.amount }}</td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>


        <!-- <div id="chartRadial" class="col-xl-12 layout-spacing">
                  <div class="statbox panel box box-shadow">
                      <div class="panel-heading">
                          <div class="row">
                              <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                                  <h4>Radial</h4>
                              </div>
                          </div>
                      </div>
                      <div class="panel-body">
                          <apexchart v-if="options_8" height="350" type="radialBar" :options="options_8" :series="series_8"></apexchart>
                      </div>
                  </div>
              </div> -->
      </div>


    </div>
  </div>
</template>

<script setup>
import { computed, ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import apexchart from 'vue3-apexcharts';
import { useStore } from 'vuex';

import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Statistique-commercial' });


const store = useStore();

const code_arr = ref([]);
const series_7 = ref([]);
const customerinvoices = ref([]);
const customersigned = ref([]);
const customerdraft = ref([]);
const customeropen = ref([]);
const isLoading = ref(false);

// const series_7 = ref([44, 55, 41, 17]);

//Radial
const series_8 = ref([44, 55, 67, 83]);

//Donut
const options_7 = computed(() => {
  const store = useStore();
  const is_dark = store.state.is_dark_mode;
  const labels = ['Brouillon', 'Signe', 'Annuler', 'Facture', 'Anomalie', 'Facture en cours', 'Installer', 'Planifier', 'Valider','A Planifier'];

  // Define a unique color for each label
  const colors = ['#FF5733', '#33FF57', '#3357FF', '#FF33A5', '#A533FF', '#FF9933', '#33FFF2', '#F233FF', '#33FF99','#33FF10'];

  return {
    chart: {
      toolbar: { show: false }
    },
    stroke: {
      colors: [is_dark ? '#191e3a' : 'transparent']
    },
    responsive: [
      {
        breakpoint: 480,
        options: {
          chart: {
            width: 200
          },
          legend: {
            position: 'bottom'
          }
        }
      }
    ],
    labels: labels,
    colors: colors, // Add the colors array here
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

const fectClient = async () => {
  isLoading.value = true; // Set loading flag before request
  try {
    const customerResponse = await apiClient.get('/customer/statistique');
    console.log('customerResponse', customerResponse.data);
    customerinvoices.value = customerResponse.data.customerinvoice;
    customeropen.value = customerResponse.data.customeropen;
    customersigned.value = customerResponse.data.customersigned;
    customerdraft.value = customerResponse.data.customerdraft;
    
    let statistics = customerResponse.data.statistics;


    let brouillon =statistics.Brouillon> 0 ? statistics.Brouillon  : 0;
    let signe = statistics.Signe >0? statistics.Signe : 0;
    let annuler = statistics['Annuler'] > 0? statistics['Annuler'] : 0 ;
    let facture = statistics.Facture > 0 ? statistics.Facture : 0;
    let anomalie = statistics.Anomalies > 0 ? statistics.Anomalies : 0;
    let facture_en_cours = statistics['Facture en cours'] > 0 ?  statistics['Facture en cours'] : 0;
    let installer = statistics.Installer >0 ? statistics.Installer : 0;
    let planifier = statistics.Planifier > 0 ? statistics.Planifier : 0;
    let valider = statistics['Valider'] > 0 ? statistics['Valider'] :0;
    let a_planifier = statistics['A Planifier'] > 0 ?  statistics['A Planifier'] : 0;
    

    series_7.value = [brouillon, signe, annuler, facture,anomalie,facture_en_cours,installer,planifier,valider,a_planifier];

    
  } catch (error) {
    console.error('Error fetching invoices:', error);
  }finally {
    isLoading.value = false; // Set loading flag to false after request
  }
};

onMounted(() => {
  fectClient();
})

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
</style>
