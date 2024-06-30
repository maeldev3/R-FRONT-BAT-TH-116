<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader dual-loader mx-auto"></div>
        </div>
        <div v-else>
    
    <div class="layout-px-spacing">
        <h3>Liste produit batiment</h3>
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
    useMeta({ title: 'Produit batiment'});
    import { apiClient } from "@/config/api.config";

    const columns = ref(['numéros_séries', 'réference_societe', 'prix', 'date','actions']);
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
        sortable: ['numéros_séries', 'réference_societe', 'prix', 'date'],
        sortIcon: {
            base: 'sort-icon-none',
            up: 'sort-icon-asc',
            down: 'sort-icon-desc',
        },
        resizableColumns: false,
    });


    const getProduit = async () => {
        isLoading.value = true; // Set loading flag to false after request
    try {
        const produitResponse = await apiClient.get('/buildenergie/produit');
        console.log('produitResponse',produitResponse);
        items.value =   produitResponse.data.map(item => ({
            numéros_séries: item.numeros_series,
            réference_societe: item.refsociete,
            prix: item.prix,
            date: item.date,
    }));
    } catch (error) {
        console.error('Error fetching produit:', error);
    }finally {
        isLoading.value = false; // Set loading flag to false after request
    }
};
    onMounted(() => {
        getProduit();
    });

    const view_row = (item) => {
        alert('ID: ' + item.id + ', Name: ' + item.name);
    };
</script>
