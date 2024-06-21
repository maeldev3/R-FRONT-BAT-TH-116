<!-- <template>
  <div class="container ">
    <div class="row justify-content-between align-items-center">
      <div class="d-flex justify-content-center">
        <h6>Informations factures, interventions et attestations</h6>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      </div>
    </div>

    <div v-else-if="invoices.length > 0">
      <div class="row row-cols-1 row-cols-md-2 g-4 mb-5">
        <div v-for="(invoice, index) in invoices" :key="invoice.id">
          <div class="col">
            <div class="card mb-3" :class="{ 'bg-light': invoice.status === 'Paid' }">
              <div class="card-header d-flex justify-content-between">
                <h5 class="card-title" v-bind:style="{ 'white-space': 'nowrap', 'overflow': 'hidden', 'text-overflow': 'ellipsis' }">{{ invoice.invoiceNumber }}</h5>
              </div>

              <div class="card-body">
                <p class="card-text">
                  Date de création : {{ invoice.createdDate | formatDate }}
                </p>
                <p class="card-text">
                  Montant : {{ invoice.amount }} $
                </p>
                <p class="card-text">
                  Cumac : {{ invoice.cumac }}
                </p>
                <p class="card-text">
                  Status : {{ invoice.status }}
                </p>
              </div>

              <div class="card-footer">
                <div class="d-flex flex-wrap justify-content-between">
                  <router-link :to="{ path: '/interview/detail/' + invoice.interview_id }" class="btn btn-sm" :class="{ 'btn-success': invoice.status === 'Paid', 'btn-warning': invoice.status === 'Pending', 'btn-danger': invoice.status === 'Overdue' }">
                    Intervention
                  </router-link>

                  <router-link :to="{ path: '/signature/attestation/' + invoice.operation_id }" class="btn btn-sm btn-secondary" v-if="invoice.operation_id">
                    Attestation
                  </router-link>

                  <span v-if="invoice.status === 'Closed'" class="badge badge-success mt-3">Clôturé</span>
                  <span v-else-if="invoice.status === 'Pending'" class="badge badge-warning mt-1">En attente</span>
                  <span v-else class="badge badge-danger">Ouvert</span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div v-else>
      <p class="text-center">Aucune facture trouvée.</p>
    </div>
  </div>
</template>

  <script setup>
  import { ref, onMounted } from 'vue';
  import { useRouter } from 'vue-router';
  import { apiClient } from "@/config/api.config";
  import "@/assets/css/invoice/invoice.css";
  
  const invoices = ref([]);
  const isLoading = ref(true);
  
  const loadInvoices = async () => {
    isLoading.value = true;
    try {
      const response = await apiClient.get('/invoices');
      console.log('response.data;',response.data);
      invoices.value = response.data;
    } catch (error) {
      console.error('Failed to load invoices:', error);
    } finally {
      isLoading.value = false;
    }
  };
  
  onMounted(() => {
    loadInvoices();
  });
  
  const closeInvoice = async (invoiceId) => {
    if (confirm('Êtes-vous sûr de vouloir clôturer cette facture ?')) {
      try {
        const response = await apiClient.patch(`/invoices/${invoiceId}/close`);
        if (response.status === 200) {
          const invoice = invoices.value.find(inv => inv.id === invoiceId);
          if (invoice) {
            invoice.tech_closure = true; // Met à jour l'état localement
          }
        } else {
          console.error('Failed to close invoice:', response);
        }
      } catch (error) {
        console.error('Failed to close invoice:', error);
      }
    }
  };
  </script>
  
  <style scoped>
  
  </style>
   -->


  

<template>
  <div class="container">
      <div class="container">
        <div v-if="isLoading" class="d-flex justify-content-center">
        <div class="spinner-border text-primary" role="status" aria-hidden="true">
        </div>
      </div>

          <div v-else v-scroll-spy class="row">
              <div id="chartDonut" class="col-xl-6 col-lg-6 col-md-6 col-xs-6 col-sm-12 layout-spacing">
                  <div class="statbox panel box box-shadow">
                      <div class="panel-heading">
                          <div class="row">
                              <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                                  <h6>Statistique Factures</h6>
                              </div>
                          </div>
                      </div>
                      <div class="panel-body">
                          <apexchart v-if="options_7" height="350" type="donut" :options="options_7" :series="series_7"></apexchart>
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
  import { computed, ref,onMounted } from 'vue';
  import { useRouter } from 'vue-router';
  import { apiClient } from "@/config/api.config";
  import apexchart from 'vue3-apexcharts';
  import { useStore } from 'vuex';
  import { useMeta } from '@/composables/use-meta';
  useMeta({ title: 'Facture' });

  // import { useMeta } from '@/composables/use-meta';
  // useMeta({ title: 'Apex Chart' });

  const store = useStore();

  const code_arr = ref([]);
  const series_7 = ref([]);
  const isLoading = ref(false);

  // const series_7 = ref([44, 55, 41, 17]);

  //Radial
  const series_8 = ref([44, 55, 67, 83]);

  //Donut
  const options_7 = computed(() => {
      const is_dark = store.state.is_dark_mode;
      const labels = [ 'En enttente','Signée','Non Signée']; 
      return {
          chart: { toolbar: { show: false } },
          stroke: { colors: is_dark ? '#191e3a' : 'transparent' },
          responsive: [{ breakpoint: 480, options: { chart: { width: 200 }, legend: { position: 'bottom' } } }],
          labels: labels, 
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

  const getInvoices = async () => {
    isLoading.value = true; // Set loading flag to false after request

  try {
    const invoiceResponse = await apiClient.get('/invoices/diagramme');
    console.log('invoiceResponse',invoiceResponse.data);
     let closed = invoiceResponse.data.closed > 0 ? invoiceResponse.data.closed : 0;
     let attestation = invoiceResponse.data.cumac > 0 ? invoiceResponse.data.cumac:0;
     let invoices = invoiceResponse.data.invoices
     let pending = invoiceResponse.data.pending > 0 ? invoiceResponse.data.pending:0;
    series_7.value = [4,5,7];
  } catch (error) {
    console.error('Error fetching invoices:', error);
  }finally {
    isLoading.value = false; // Set loading flag to false after request
  }
};

  onMounted(()=>{
    getInvoices();
  })

</script>
