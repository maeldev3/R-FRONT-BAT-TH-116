   <template>
    <div class="container">
        <div class="container">
            <div v-scroll-spy class="row">
                <div id="chartDonut" class="col-xl-6 layout-spacing">
                    <div class="statbox panel box box-shadow">
                        <div class="panel-heading">
                            <div class="row">
                                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                                    <h4>Intervention</h4>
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
    useMeta({ title: 'Statistique Intervention' });
  
    const store = useStore();
  
    const code_arr = ref([]);
    const series_7 = ref([])
    // const series_7 = ref([44, 55, 41, 17]);
  
    //Radial
    const series_8 = ref([44, 55, 67, 83]);
  
    //Donut
    const options_7 = computed(() => {
        const is_dark = store.state.is_dark_mode;
        const labels = [ 'Brouillon','Validéé']; 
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
    try {
      const invoiceResponse = await apiClient.get('/interventions/statistique');
      console.log('invoiceResponse',invoiceResponse.data);
       let draft = invoiceResponse.data.draft > 0 ? invoiceResponse.data.draft : 0;
       let valide = invoiceResponse.data.valide > 0 ? invoiceResponse.data.valide:0;
      series_7.value = [draft,valide];
    } catch (error) {
      console.error('Error fetching invoices:', error);
  
    }
  };
  
    onMounted(()=>{
      getInvoices();
    })
  
  </script>
  