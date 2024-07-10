<template>
    <div>
        <div class="">
            <div v-if="isLoading" class="d-flex justify-content-center">
                <div class="loader mx-auto"></div>
            </div>
            <div v-else v-scroll-spy class="row">
                <div id="chartDonut" class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-xs-12  layout-spacing mb-5">
                    <div class="statbox panel box box-shadow">
                        <div class="panel-heading">
                            <div class="row">
                                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                                    <h6>Statistique Intervention
                                    </h6>
                                    <!-- <button type="button" data-bs-toggle="popover" data-bs-trigger="hover" data-bs-content="On Hover" class="btn btn-primary">add</button>  -->
                                </div>
                            </div>
                        </div>
                        <div class="panel-body">
                            <apexchart v-if="options_7" height="350" type="donut" :options="options_7"
                                :series="series_7"></apexchart>
                        </div>
                    </div>
                </div>

                <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                    <div class="widget widget-recent-orders">
                        <div class="widget-heading">
                            
                            <h5>Liste des 5 derniers Valide interventions</h5>
                        </div>
                        <div class="widget-content table-responsive">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>
                                            <div class="th-content">Client</div>
                                        </th>
                                        <th>
                                            <div class="th-content ">Nom</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Main d'oeuvre</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Date début</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Statut</div>
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr v-for="item of intervention_valide" :key="item.id">
                                        <td>
                                            <router-link
                                                :to="{ name: 'information_interventions', params: { id: item.id } }">
                                                <div class="td-content">
                                                    <!-- <img :src="perso" alt="avatar" />
                                            <span>{{ item.customer.name }}</span> -->
                                                    <div class="avatar avatar-sm avatar-success me-1">
                                                        <span class="avatar-title rounded-circle">
                                                            {{ item.customer.name[0] }}{{ item.customer.firstname[0] }}
                                                        </span>
                                                    </div>
                                                </div>
                                            </router-link>

                                        </td>
                                        <td>

                                            <div class="td-content">
                                                <router-link
                                                    :to="{ name: 'information_interventions', params: { id: item.id } }">
                                                    <span>{{ item.customer.name }}
                                                    </span>
                                                </router-link>
                                            </div>

                                        </td>
                                        <td>
                                            <router-link
                                                :to="{ name: 'information_interventions', params: { id: item.id } }">
                                                <div class="td-content text-primary">{{ item.qtt_main_doeuvre }}</div>
                                            </router-link>
                                        </td>
                                        <td>
                                            <router-link
                                                :to="{ name: 'information_interventions', params: { id: item.id } }">

                                                <div class="td-content">{{ item.date_debut }}</div>
                                            </router-link>
                                        </td>
                                        <td>
                                            <div class="td-content"><span
                                                    class="badge badge-success">{{ item.status }}</span></div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                    <div class="widget widget-recent-orders">
                        <div class="widget-heading">
                            <h5>Liste des 5 derniers brouillons interventions</h5>
                        </div>
                        <div class="widget-content table-responsive">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>
                                            <div class="th-content">Client</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Nom</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Main d'oeuvre</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Date début</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Statut</div>
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr v-for="item of intervention_brouillon" :key="item.id">
                                        <td>
                                            <router-link
                                                :to="{ name: 'information_interventions', params: { id: item.id } }">
                                                <div class="td-content">
                                                    <div class="avatar avatar-sm avatar-info me-1">
                                                        <span class="avatar-title rounded-circle">
                                                            {{ item.customer.name[0] }}{{ item.customer.firstname[0] }}
                                                        </span>
                                                    </div>
                                                </div>
                                            </router-link>
                                        </td>
                                        <td>
                                            <router-link
                                                :to="{ name: 'information_interventions', params: { id: item.id } }">

                                                <div class="td-content"><span>{{ item.customer.name }}</span>

                                                </div>
                                            </router-link>
                                        </td>
                                        <td>
                                            <router-link
                                                :to="{ name: 'information_interventions', params: { id: item.id } }">
                                                <div class="td-content text-primary">{{ item.qtt_main_doeuvre }}</div>
                                            </router-link>
                                        </td>
                                        <td>
                                            <router-link
                                                :to="{ name: 'information_interventions', params: { id: item.id } }">
                                                <div class="td-content">{{ item.date_debut }}</div>
                                            </router-link>
                                        </td>

                                        <td>
                                            <div class="td-content"><span
                                                    class="badge badge-warning">{{ item.status }}</span></div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</template>

<script setup>
import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/elements/popover.scss';
import '@/assets/sass/widgets/widgets.scss';
import '@/assets/sass/elements/avatar.scss';
// import '@/assets/sass/elements/tooltip.scss';

import { computed, ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import apexchart from 'vue3-apexcharts';
import { useStore } from 'vuex';
import { useMeta } from '@/composables/use-meta';
import perso from '../../../public/assets/photos/profil/drag-1.jpeg';
useMeta({ title: 'Statistique Intervention' });

const store = useStore();

const code_arr = ref([]);
const series_7 = ref([])
const isLoading = ref(false);
const intervention_valide = ref([]);
const intervention_brouillon = ref([]);


//Radial
const series_8 = ref([44, 55, 67, 83]);

//Donut
const options_7 = computed(() => {
    const is_dark = store.state.is_dark_mode;
    const labels = ['Brouillon', 'Validée'];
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

const Statistique = async () => {
    isLoading.value = true; // Set loading flag before request

    try {
        const invoiceResponse = await apiClient.get('/interventions/statistique');
        console.log('invoiceResponse', invoiceResponse.data);

        let draft = invoiceResponse.data.draft > 0 ? invoiceResponse.data.draft : 0;
        let valide = invoiceResponse.data.valide > 0 ? invoiceResponse.data.valide : 0;
        intervention_valide.value = invoiceResponse.data.listValide;
        intervention_brouillon.value = invoiceResponse.data.listDraft;
        series_7.value = [draft, valide];
    } catch (error) {
        console.error('Error fetching invoices:', error);
    } finally {
        isLoading.value = false; // Set loading flag to false after request
    }
};

onMounted(async () => {
    initPopover();
    Statistique();
})
const initPopover = () => {
    var popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'));
    popoverTriggerList.map(function (popoverTriggerEl) {
        return new window.bootstrap.Popover(popoverTriggerEl);
    });
};

</script>