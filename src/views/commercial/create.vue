<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader dual-loader mx-auto"></div>

        </div>
        <div v-else>
            <div class="layout-px-spacing">
                <h3>Ajouter intervention</h3>
                <div class="row layout-top-spacing">
                    <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
                        <div class="panel br-6 p-0">
                            <div class="custom-table">
                                <v-client-table :data="items" :columns="columns" :options="table_option">
                                    <template #intervention="props">
                                        <div class="d-flex text-center">
                                            <router-link :to="`/client/detail/${props.row.id}`" class="cancel" >
                                                <button type="button" class="btn btn-primary btn-sm">Voir</button>
                                            </router-link>

                                            <router-link :to="`/interview/form/${props.row.id}`" class="ml-2 cancel" >
                                                <button type="button" class="btn btn-success btn-sm">Ajouter intevention</button>
                                            </router-link>

                                        </div>
                                    </template>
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

import { ref, onMounted, watch, computed } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import { confirm } from '@/services/swal';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Clients en brouillon' });
const isLoading = ref(false);


const columns = ref([
    // 'Référence', // ref
    'Prenom',
    'Nom', // Status_devis
    // 'Adresse', 
    // 'Nature_Travaux',
    'Statut',
    // 'Profession',
    'Date',
    'intervention',
]);
const items = ref([]);
const table_option = ref({
    perPage: 10,
    perPageValues: [5, 10, 20, 50, 100, 200],
    skin: 'table table-hover',
    columnsClasses: { action: 'actions text-center' },
    sortable: [],
    pagination: { nav: 'scroll', chunk: 5 },
    texts: {
        count: 'Affichage de {from} à {to} sur {count}',
        filter: '',
        filterPlaceholder: 'Rechercher...',
        limit: 'Résultats:',
    },
    resizableColumns: false,
});


const bind_data = async () => {
    isLoading.value = true;
    const customerResponse = await apiClient.get('/customer/planifier');
    console.log('customerResponse', customerResponse);
    items.value = customerResponse.data.map(item => ({
        id:item.id,
        Référence: item.ref,
        Nom: item.name,
        Prenom: item.firstname,
        Adresse: item.address,
        Nature_Travaux: item.nature_travaux,
        Statut: item.status,
        Profession: item.profession,
        Date:item.date_heure_intervation

    }));
    isLoading.value = false;
}


onMounted(() => {
    bind_data();
});


const delete_row = async (item) => {
    const confirmed = await confirm();
    if (confirmed) {
        items.value = items.value.filter((d) => d.id !== item);
        await apiClient.delete(`/customer/${item}`);
        showMessage('Client a été bien supprimé.', 'success');
    }
};
</script>
