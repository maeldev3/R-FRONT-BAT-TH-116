<template>
  <div class="">
    <div class="">
      <div v-if="isLoading" class="d-flex justify-content-center">
        <div class="loader multi-loader mx-auto"></div>
      </div>
      <div v-else v-scroll-spy class="row">

        <div class="row layout-top-spacing">
           <div class="col-xl-4 col-lg-6 col-md-6 col-sm-12 col-12 layout-spacing">
                <div class="widget widget-statistics">
                    <div class="widget-heading">
                        <h5>Statistique</h5>
                        <div class="task-action">
                            <div class="dropdown btn-group">
                                <a href="javascript:;" id="ddlStatistics" class="btn dropdown-toggle btn-icon-only" data-bs-toggle="dropdown" aria-expanded="false">
                                    <svg
                                        xmlns="http://www.w3.org/2000/svg"
                                        width="24"
                                        height="24"
                                        viewBox="0 0 24 24"
                                        fill="none"
                                        stroke="currentColor"
                                        stroke-width="2"
                                        stroke-linecap="round"
                                        stroke-linejoin="round"
                                        class="feather feather-more-horizontal"
                                    >
                                        <circle cx="12" cy="12" r="1"></circle>
                                        <circle cx="19" cy="12" r="1"></circle>
                                        <circle cx="5" cy="12" r="1"></circle>
                                    </svg>
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="ddlStatistics">
                                    <li><a href="javascript:;" class="dropdown-item">Voir</a></li>
                                    <li><a href="javascript:;" class="dropdown-item">Telecharger</a></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="widget-content">
                        <div class="row">
                            <div class="col-6">
                                <div class="w-detail">
                                    <p class="w-title">Visites totales</p>
                                    <p class="w-stats">15</p>
                                </div>
                                <apexchart v-if="total_visit_options" height="58" type="line" :options="total_visit_options" :series="total_visit_series"></apexchart>
                            </div>
                            <div class="col-6">
                                <div class="w-detail">
                                    <p class="w-title">Visites payées</p>
                                    <p class="w-stats">7</p>
                                </div>
                                <apexchart v-if="paid_visit_options" height="58" type="line" :options="paid_visit_options" :series="paid_visit_series"></apexchart>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xl-4 col-lg-6 col-md-6 col-sm-12 col-12 layout-spacing">
                <div class="widget widget-expenses">
                    <div class="widget-heading">
                        <h5>Produit</h5>
                        <div class="task-action">
                            <div class="dropdown btn-group">
                                <a href="javascript:;" id="ddlExpenses" class="btn dropdown-toggle btn-icon-only" data-bs-toggle="dropdown" aria-expanded="false">
                                    <svg
                                        xmlns="http://www.w3.org/2000/svg"
                                        width="24"
                                        height="24"
                                        viewBox="0 0 24 24"
                                        fill="none"
                                        stroke="currentColor"
                                        stroke-width="2"
                                        stroke-linecap="round"
                                        stroke-linejoin="round"
                                        class="feather feather-more-horizontal"
                                    >
                                        <circle cx="12" cy="12" r="1"></circle>
                                        <circle cx="19" cy="12" r="1"></circle>
                                        <circle cx="5" cy="12" r="1"></circle>
                                    </svg>
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="ddlExpenses">
                                    <li><a href="javascript:;" class="dropdown-item">Cette semaine</a></li>
                                    <li><a href="javascript:;" class="dropdown-item">La semaine dernière</a></li>
                                    <li><a href="javascript:;" class="dropdown-item">le mois dernier</a></li>
                                </ul>
                            </div>
                        </div>
                    </div>

                    <div class="widget-content">
                        <p class="value">
                            $ 30
                            <span>Cette semaine </span>
                            <svg
                                xmlns="http://www.w3.org/2000/svg"
                                width="24"
                                height="24"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="2"
                                stroke-linecap="round"
                                stroke-linejoin="round"
                                class="feather feather-trending-up"
                            >
                                <polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline>
                                <polyline points="17 6 23 6 23 12"></polyline>
                            </svg>
                        </p>
                        <div class="w-progress-stats">
                            <div class="progress">
                                <div role="progressbar" aria-valuemin="0" aria-valuemax="100" aria-valuenow="57" class="progress-bar bg-gradient-secondary" style="width: 57%"></div>
                            </div>
                            <div class="w-icon">57%</div>
                        </div>
                    </div>
                </div>
            </div>

            <div id="chartColumn" class="col-xl-6 col-md-12 col-lg-12 col-sm-12 col-xs-12 layout-spacing">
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

             <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                <div class="widget widget-revenue">
                    <div class="widget-heading">
                        <h5>Nombre facture par mois</h5>
                        <div class="dropdown btn-group">
                            <a href="javascript:;" id="ddlRevenue" class="btn dropdown-toggle btn-icon-only" data-bs-toggle="dropdown" aria-expanded="false">
                                <svg
                                    xmlns="http://www.w3.org/2000/svg"
                                    width="24"
                                    height="24"
                                    viewBox="0 0 24 24"
                                    fill="none"
                                    stroke="currentColor"
                                    stroke-width="2"
                                    stroke-linecap="round"
                                    stroke-linejoin="round"
                                    class="feather feather-more-horizontal"
                                >
                                    <circle cx="12" cy="12" r="1"></circle>
                                    <circle cx="19" cy="12" r="1"></circle>
                                    <circle cx="5" cy="12" r="1"></circle>
                                </svg>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="ddlRevenue">
                                <li><a href="javascript:;" class="dropdown-item">Hebdomadaire</a></li>
                                <li><a href="javascript:;" class="dropdown-item">Mensuel</a></li>
                                <li><a href="javascript:;" class="dropdown-item">Annuel</a></li>
                            </ul>
                        </div>
                    </div>

                    <div class="widget-content">
                        <!-- <div class="chart-title">Total Facture<span class="text-primary ms-1">50</span></div> -->
                        <apexchart v-if="revenue_options" height="325" type="area" :options="revenue_options" :series="revenue_series"></apexchart>
                    </div>
                </div>
            </div>

            <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing" v-if="invoices && invoices.length>0">
                <div class="widget widget-recent-orders">
                    <div class="widget-heading">
                        <h5>Détail des 3 dernières factures émises</h5>
                    </div>
                    <div class="widget-content table-responsive">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th><div class="th-content">Réference</div></th>
                                    <th><div class="th-content th-heading">Prix</div></th>
                                    <th><div class="th-content">Date</div></th>
                                    <th><div class="th-content">Status</div></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="invoice in invoices" :key="invoice.id" >
                                    <td>
                                        <div class="td-content">{{invoice.invoiceNumber}}</div>
                                    </td>
                                    
                                    <td>
                                      <div class="td-content"><span>{{invoice.amount}} €</span></div>
                                    </td>
                                    <td><div class="td-content text-primary">{{invoice.created_at_raw}}</div></td>
                                    <td>
                                      <div class="td-content"><span class="badge badge-success">{{invoice.status}}</span></div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- <div  v-if="invoices && invoices.length>0" class="col-xl-6 col-md-6 col-lg-6 col-sm-6 col-xs-12 layout-spacing">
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
            </div> -->


            <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing" v-if="customer_draft && customer_draft.length>0">
                <div class="widget widget-recent-orders">
                    <div class="widget-heading">
                        <h5>Liste des 3 derniers brouillons en attente de validation</h5>
                    </div>
                    <div class="widget-content table-responsive">
                        <table class="table">
                            <thead>
                                <tr>
                                  <th><div class="th-content th-heading">Image</div></th>
                                  <th><div class="th-content th-heading">Nom</div></th>
                                    <th><div class="th-content">Réference</div></th>
                                    <th><div class="th-content">Date</div></th>
                                    <th><div class="th-content">Eau</div></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="invoice in customer_draft" :key="invoice.id" >
                                  
                                    <td>
                                  
                                        <div class="td-content">
                                                    <div class="avatar avatar-sm avatar-info me-1">
                                                        <span class="avatar-title rounded-circle">
                                                            {{ invoice.name ? invoice.name[0] :''}}{{  invoice.firstname ? invoice.firstname[0] :'' }}
                                                        </span>
                                                    </div>
                                                  </div>
                                    </td>
                                    <td>
                                      <div class="td-content">{{ invoice.name }}</div>
                                    </td>
                                    <td>
                                            <div class="td-content">{{invoice.ref}}</div>
                                    </td>

                                    
                                    
                                    <td><div class="td-content text-primary">{{invoice.created_at_row}}</div></td>
                                    <td>
                                      <div class="td-content"><span class="">{{invoice.superficie}}</span></div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

           <!-- <div id="chartColumn" v-if="customer_draft && customer_draft.length > 0" class="col-xl-6 col-md-6 col-lg-6 col-sm-6 col-xs-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Liste des 3 derniers brouillons en attente de validation</h6>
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
        </div> -->


            <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing" v-if="oldest_customer_invoices && oldest_customer_invoices.length>0">
                <div class="widget widget-recent-orders">
                    <div class="widget-heading">
                        <h5>Les 3 plus anciennes factures client impayées</h5>
                    </div>
                    <div class="widget-content table-responsive">
                        <table class="table">
                            <thead>
                                <tr>
                                  <th><div class="th-content th-heading">Image</div></th>
                                  <th><div class="th-content th-heading">Nom</div></th>
                                    <th><div class="th-content">Prenom</div></th>
                                    <th><div class="th-content">Date</div></th>
                                    <th><div class="th-content">Eau</div></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="invoice in oldest_customer_invoices" :key="invoice.id" >
                                  
                                    <td>
                                  
                                        <div class="td-content">
                                                    <div class="avatar avatar-sm avatar-info me-1">
                                                        <span class="avatar-title rounded-circle">
                                                            {{ invoice.name ? invoice.name[0] :''}}{{  invoice.firstname ? invoice.firstname[0] :'' }}
                                                        </span>
                                                    </div>
                                                  </div>
                                    </td>
                                    <td>
                                      <div class="td-content">{{ invoice.name }}</div>
                                    </td>
                                    <td>
                                            <div class="td-content">{{invoice.firstname}}</div>
                                    </td>

                                    
                                    
                                    <td><div class="td-content text-primary">{{invoice.created_at_row}}</div></td>
                                    <td>
                                      <div class="td-content"><span class="">{{invoice.superficie}}</span></div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
           </div>
            
         <!-- <div id="chartColumn" v-if="oldest_customer_invoices && oldest_customer_invoices.length > 0" class="col-xl-6 col-md-6 col-lg-6 col-sm-6 col-xs-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h6>Les 3 plus anciennes factures client impayées</h6>
                  </div>
              </div>
            </div>
            <div class="panel br-6 p-0">
              <div class="custom-table">
                <div class="">
                  <div class="table-responsive">
                    <table class="improved-table"> 
                      <tbody>
                        <tr v-for="invoice in oldest_customer_invoices" :key="invoice.id">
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
        </div> -->
        </div>

      </div>

    </div>
  </div>
</template>

<script setup>
import '@/assets/sass/elements/avatar.scss';
import '@/assets/sass/widgets/widgets.scss';
import { computed, ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import apexchart from 'vue3-apexcharts';
import { useStore } from 'vuex';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Acceuil' });
import Shimmer from "vue3-loading-shimmer";
const revenue_series = ref([]);

// import '@/assets/sass/scrollspyNav.scss';
// import highlight from '@/components/plugins/highlight.vue';

const invoiceData = ref([]);
const series_3 = ref([]);
const invoices = ref([]);
const customer_draft = ref([]);
const oldest_customer_invoices = ref([]);
const isLoading = ref(false);

const store = useStore();

const getMonthFromIsoString = (dateString) => {
  const date = new Date(dateString);
  const month = date.getMonth();
  return month;
}

const getInvoices = async () => {
  isLoading.value = true; // Set loading flag before request
  try {
    const invoiceResponse = await apiClient.get('/invoices');
    // console.log('invoiceResponse.data', invoiceResponse.data);
    invoices.value = invoiceResponse.data.last_five_invoices;
    customer_draft.value = invoiceResponse.data.last_five_customer_draft;
    oldest_customer_invoices.value = invoiceResponse.data.oldest_five_customer_invoice;
    // console.log('oldest_customer_invoices',oldest_customer_invoices.value);

    invoiceData.value = invoiceResponse.data.invoices.map(invoice => ({
      month: getMonthFromIsoString(invoice.created_at),
      amount: parseFloat(invoice.amount),
      cumac: parseFloat(invoice.cumac).toFixed(2),
    }));

    const amountsByMonth = Array(12).fill(0);
    invoiceData.value.forEach(invoice => {
      amountsByMonth[invoice.month] += invoice.amount;
    });

    const countsByMonth = Array(12).fill(0);
    invoiceData.value.forEach(invoice => {
      countsByMonth[invoice.month] += 1;
      // countsByMonth[invoice.month - 1] += 1; // Adjust month to 0-based index

    });
    console.log('amountsByMonth',amountsByMonth);

    series_3.value = [
      {
        name: 'Factures',
        data: amountsByMonth
      },
    ];

    revenue_series.value = [
      {
        name: 'Factures',
        data: countsByMonth
      },
    ];

    console.log('invoiceData.value', invoiceData.value);
  } catch (error) {
    console.error('Error fetching invoices:', error);
  } finally {
    isLoading.value = false; // Set loading flag to false after request
  }
};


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
          return '$ ' + val.toFixed(2) + ' Montant';
        },
      },
    },
  };
});

//  //Revenue
//  const revenue_options = computed(() => {
//         const is_dark = store.state.is_dark_mode;
//         return {
//             chart: {
//                 fontFamily: 'Nunito, sans-serif',
//                 zoom: { enabled: false },
//                 toolbar: { show: false },
//             },
//             dataLabels: { enabled: false },
//             stroke: { show: true, curve: 'smooth', width: 2, lineCap: 'square' },
//             dropShadow: { enabled: false, opacity: 0.2, blur: 10, left: -7, top: 22 },
//             colors: is_dark ? ['#2196f3', '#e7515a'] : ['#1b55e2', '#e7515a'],
//             markers: {
//                 discrete: [
//                     { seriesIndex: 0, dataPointIndex: 6, fillColor: '#1b55e2', strokeColor: '#fff', size: 7 },
//                     { seriesIndex: 1, dataPointIndex: 5, fillColor: '#e7515a', strokeColor: '#fff', size: 7 },
//                 ],
//             },
//             labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
//             xaxis: {
//                 axisBorder: { show: false },
//                 axisTicks: { show: false },
//                 crosshairs: { show: true },
//                 labels: { offsetX: 0, offsetY: 5, style: { fontSize: '12px', fontFamily: 'Nunito, sans-serif', cssClass: 'apexcharts-xaxis-title' } },
//             },
//             yaxis: {
//                 tickAmount: 7,
//                 labels: {
//                     formatter: function (value) {
//                         return value / 1000 + 'M';
//                     },
//                     offsetX: -10,
//                     offsetY: 0,
//                     style: { fontSize: '12px', fontFamily: 'Nunito, sans-serif', cssClass: 'apexcharts-yaxis-title' },
//                 },
//             },
//             grid: {
//                 borderColor: is_dark ? '#191e3a' : '#e0e6ed',
//                 strokeDashArray: 5,
//                 xaxis: { lines: { show: true } },
//                 yaxis: { lines: { show: false } },
//                 padding: { top: 0, right: 0, bottom: 0, left: 0 },
//             },
//             legend: {
//                 position: 'top',
//                 horizontalAlign: 'right',
//                 offsetY: 0,
//                 fontSize: '16px',
//                 fontFamily: 'Nunito, sans-serif',
//                 markers: { width: 10, height: 10, strokeWidth: 0, strokeColor: '#fff', fillColors: undefined, radius: 12, onClick: undefined, offsetX: 0, offsetY: 0 },
//                 itemMargin: { horizontal: 20, vertical: 5 },
//             },
//             tooltip: { theme: 'dark', marker: { show: true }, x: { show: false } },
//             fill: {
//                 type: 'gradient',
//                 gradient: {
//                     type: 'vertical',
//                     shadeIntensity: 1,
//                     inverseColors: !1,
//                     opacityFrom: is_dark ? 0.19 : 0.28,
//                     opacityTo: 0.05,
//                     stops: is_dark ? [100, 100] : [45, 100],
//                 },
//             },
//         };
//     });


// ApexCharts options
const revenue_options = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: {
      fontFamily: 'Nunito, sans-serif',
      zoom: { enabled: false },
      toolbar: { show: false },
    },
    dataLabels: { enabled: false },
    stroke: { show: true, curve: 'smooth', width: 2, lineCap: 'square' },
    dropShadow: { enabled: false, opacity: 0.2, blur: 10, left: -7, top: 22 },
    colors: is_dark ? ['#2196f3', '#e7515a'] : ['#1b55e2', '#e7515a'],
    markers: {
      discrete: [
        { seriesIndex: 0, dataPointIndex: 6, fillColor: '#1b55e2', strokeColor: '#fff', size: 7 },
        { seriesIndex: 1, dataPointIndex: 5, fillColor: '#e7515a', strokeColor: '#fff', size: 7 },
      ],
    },
    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
    xaxis: {
      axisBorder: { show: false },
      axisTicks: { show: false },
      crosshairs: { show: true },
      labels: { offsetX: 0, offsetY: 5, style: { fontSize: '12px', fontFamily: 'Nunito, sans-serif', cssClass: 'apexcharts-xaxis-title' } },
    },
    yaxis: {
      tickAmount: 7,
      labels: {
        formatter: function (value) {
          return value.toFixed(2);
        },
        offsetX: -10,
        offsetY: 0,
        style: { fontSize: '12px', fontFamily: 'Nunito, sans-serif', cssClass: 'apexcharts-yaxis-title' },
      },
    },
    grid: {
      borderColor: is_dark ? '#191e3a' : '#e0e6ed',
      strokeDashArray: 5,
      xaxis: { lines: { show: true } },
      yaxis: { lines: { show: false } },
      padding: { top: 0, right: 0, bottom: 0, left: 0 },
    },
    legend: {
      position: 'top',
      horizontalAlign: 'right',
      offsetY: 0,
      fontSize: '16px',
      fontFamily: 'Nunito, sans-serif',
      markers: { width: 10, height: 10, strokeWidth: 0, strokeColor: '#fff', fillColors: undefined, radius: 12, onClick: undefined, offsetX: 0, offsetY: 0 },
      itemMargin: { horizontal: 20, vertical: 5 },
    },
    tooltip: { theme: 'dark', marker: { show: true }, x: { show: false } },
    fill: {
      type: 'gradient',
      gradient: {
        type: 'vertical',
        shadeIntensity: 1,
        inverseColors: !1,
        opacityFrom: is_dark ? 0.19 : 0.28,
        opacityTo: 0.05,
        stops: is_dark ? [100, 100] : [45, 100],
      },
    },
  };
});
</script>
