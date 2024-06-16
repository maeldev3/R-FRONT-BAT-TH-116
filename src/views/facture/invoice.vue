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
          
          <div v-scroll-spy class="row">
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
                          <apexchart v-if="options_8" height="350" type="radialBar" :options="options_8" :series="series_8"></apexchart>
                      </div>
                  </div>
              </div>
          </div>

      </div>
  </div>
</template>

<script setup>
  import { computed, ref } from 'vue';
  // import '@/assets/sass/scrollspyNav.scss';
  // import highlight from '@/components/plugins/highlight.vue';

  import apexchart from 'vue3-apexcharts';
  import { useStore } from 'vuex';

  // import { useMeta } from '@/composables/use-meta';
  // useMeta({ title: 'Apex Chart' });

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
  const series_3 = ref([
      { name: 'Net Profit', data: [44, 55, 57, 56, 61, 58, 63, 60, 66] },
      { name: 'Revenue', data: [76, 85, 101, 98, 87, 105, 91, 114, 94] },
  ]);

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
  const options_3 = computed(() => {
      const is_dark = store.state.is_dark_mode;
      return {
          chart: { toolbar: { show: false } },
          dataLabels: { enabled: false },
          stroke: { show: true, width: 2, colors: ['transparent'] },
          plotOptions: { bar: { horizontal: false, columnWidth: '55%', borderRadius: 8 } },
          xaxis: { categories: ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct'] },
          yaxis: { title: { text: '$ (thousands)', style: { fontWeight: 'normal' } } },
          grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
          fill: { opacity: 1 },
          tooltip: {
              theme: is_dark ? 'dark' : 'light',
              y: {
                  formatter: function (val) {
                      return '$ ' + val + ' thousands';
                  },
              },
          },
      };
  });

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
</script>
