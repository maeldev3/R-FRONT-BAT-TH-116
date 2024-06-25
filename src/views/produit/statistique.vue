<template>
    <div class="">
        <div class="">
            <div v-if="isLoading" class="d-flex justify-content-center">
        <div class="spinner-border text-primary" role="status" aria-hidden="true">
        </div>
      </div>
            <div v-else v-scroll-spy class="row">
                <div id="chartDonut" class="col-xl-6 col-lg-6 col-md-6 col-sm-12 col-xs-12  layout-spacing mb-5">
                    <div class="statbox panel box box-shadow">
                        <div class="panel-heading">
                            <div class="row">
                                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                                    <h6>Statistique Intervention</h6>
                                </div>
                            </div>
                        </div>
                        <div class="panel-body">
                            <apexchart v-if="options_7" height="350" type="donut" :options="options_7" :series="series_7"></apexchart>
                        </div>
                    </div>
                </div>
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
    useMeta({ title: 'Statistique Intervention' });
  
    const store = useStore();
  
    const code_arr = ref([]);
    const series_7 = ref([])
    const isLoading = ref(false);
    // const series_7 = ref([44, 55, 41, 17]);
  
    //Radial
    const series_8 = ref([44, 55, 67, 83]);
  
    //Donut
    const options_7 = computed(() => {
        const is_dark = store.state.is_dark_mode;
        const labels = [ 'Total produit','Total quantité en stock','Prix Moyenne','Produit Le Plus Cher','Produit Le Moins Cher']; 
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
        isLoading.value = true; // Set loading flag before request

    try {
      const invoiceResponse = await apiClient.get('/produits/statistics');
      console.log('invoiceResponse',invoiceResponse.data);
       const state = invoiceResponse.data;
       console.log('state','state')
       let totalProduits = state.totalProduits > 0 ? state.totalProduits : 0;
       let totalQuantiteEnStock = state.totalQuantiteEnStock > 0 ? state.totalQuantiteEnStock:0;
       let prixMoyen = state.prixMoyen > 0 ? state.prixMoyen:0;
       let produitLePlusCher = state.produitLePlusCher > 0 ? state.produitLePlusCher:0;
       let produitLeMoinsCher = state.produitLeMoinsCher > 0 ? state.produitLeMoinsCher:0;

       

      series_7.value = [totalProduits,totalQuantiteEnStock,prixMoyen,produitLePlusCher,produitLeMoinsCher];
      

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
  