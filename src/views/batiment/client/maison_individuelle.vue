<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader dual-loader mx-auto"></div>
        </div>
        <div v-else>
    
            <div class="layout-px-spacing">
                <h3>Maison Individuelle</h3>
                <div class="row layout-top-spacing">
                    <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
                        <div class="panel br-6 p-0">
                            <div class="custom-table">
                                <v-client-table :data="items" :columns="columns" :options="table_option">
                                    <template #actions="props">
                                        <div class="actions text-center">
                                            <a href="javascript:;" class="cancel" @click="view_row(props.row)">
                                                <button type="button" class="btn btn-primary btn-sm">Voir</button>
                                            </a>
                                        </div>
                                    </template>
                                    <template #salary="props"> ${{ props.row.salary }} </template>
                                </v-client-table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
   </div>
</div>
</template>

<script setup>
    import { onMounted, ref } from 'vue';
    import { useMeta } from '@/composables/use-meta';
    useMeta({ title: 'Maison Individuelle'});
    import { apiClient } from "@/config/api.config";

    const columns = ref(['nom', 'adresse', 'téléphone', 'logement','nature_des_travaux','taille_du_chauffe_eau','zone_climatique','statut','actions']);
    const items = ref([]);
    const isLoading = ref(false);
    
    const table_option = ref({
        perPage: 10,
        perPageValues: [5, 10, 20, 50],
        skin: 'table table-hover',
        columnsClasses: { actions: 'actions text-center' },
        pagination: { nav: 'scroll', chunk: 5 },
        texts: {
            count: 'Showing {from} to {to} of {count}',
            filter: '',
            filterPlaceholder: 'Search...',
            limit: 'Results:',
        },
        sortable: ['nom', 'adresse', 'téléphone', 'logement','nature_des_travaux','taille_du_chauffe_eau','zone_climatique','statut'],
        sortIcon: {
            base: 'sort-icon-none',
            up: 'sort-icon-asc',
            down: 'sort-icon-desc',
        },
        resizableColumns: false,
    });


    const getAppartement = async () => {
        isLoading.value = true; 
    try {
        const appartementResponse = await apiClient.get('/buildenergie/indivudiel');
        console.log('produitResponse',appartementResponse);
        items.value =   appartementResponse.data.map(item => ({
            nom: item.name,
            adresse: item.address,
            téléphone: item.phone,
            logement: item.type_logement,
            nature_des_travaux: item.nature_travaux,
            taille_du_chauffe_eau: item.superficie,
            zone_climatique: item.zone_climatique,
            statut: item.status,
    }));
    } catch (error) {
        console.error('Error fetching appartement:', error);
    }finally {
        isLoading.value = false; // Set loading flag to false after request
    }
};
    onMounted(() => {
        getAppartement();
    });

    const view_row = (item) => {
        alert('ID: ' + item.id + ', Name: ' + item.name);
    };
</script>
