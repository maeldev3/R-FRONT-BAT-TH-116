<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader dual-loader mx-auto"></div>
        </div>
        <div v-else>
            <div class="layout-px-spacing">
                <h3>Clients en a planifier</h3>
                <div class="row layout-top-spacing">
                    <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
                        <div class="panel br-6 p-0">
                            <div class="custom-table">
                                <v-client-table :data="items" :columns="columns" :options="table_option">
                                    <template #actions="props">
                                        <div class="d-flex text-center">
                                            <button type="button" v-if="props.row.Statut === 'A Planifier'" class="btn btn-sm btn-dark" @click="changeStatus(props.row.id,'Planifier')">Planifier</button>

                                            <router-link :to="`/client/detail/${props.row.id}`" class="ml-1 cancel" >
                                                <button type="button" class="btn btn-primary btn-sm">Voir</button>
                                            </router-link>

                                            <router-link :to="`/user/form/edit/${props.row.id}`" title="Modifier"
                                                data-bs-toggle="tooltip" data-bs-placement="top">
                                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                    viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                                                    class="feather feather-edit-2">
                                                    <path d="M17 3a2.828 2.828 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5L17 3z">
                                                    </path>
                                                </svg>
                                            </router-link>
                                            <router-link to="#" @click="delete_row(props.row.id)" role="button"
                                                title="Supprimer" data-bs-toggle="tooltip" data-bs-placement="top">
                                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                    viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                                                    class="feather feather-trash">
                                                    <polyline points="3 6 5 6 21 6"></polyline>
                                                    <path
                                                        d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                                    </path>
                                                </svg>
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
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Clients en planifier' });
const isLoading = ref(false);
import { confirm,confirmstatus,showMessage } from '@/services/swal';
const items_all = ref([]);

const columns = ref([
    // 'id',
    'Référence', // ref
    'Nom', // Status_devis
    'Adresse', // utilisateur
    'Nature_Travaux',
    'Statut',
    'Profession',
    'actions',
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
    const customerResponse = await apiClient.get('/customer/aplanifier');
    console.log('customerResponse', customerResponse);
    items_all.value =items.value = customerResponse.data.map(item => ({
        id: item.id,
        Référence: item.ref,
        Nom: item.name,
        Adresse: item.address,
        Nature_Travaux: item.nature_travaux,
        Statut: item.status,
        Profession: item.profession,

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

const changeStatus= async(id,status)=>{
    const confirmed = await confirmstatus(status);
    if (confirmed) {
      let form = {
        status: status,
        customer_id: id,
    }
    const response = await apiClient.post('customer/changestatus', form);
    if(response.status===200){
        items.value.forEach(customer => {
          if (response.data && response.data.status) {
            items_all.value = response.data.status;
          }
      });
    showMessage(`Le statut client a été modifié en ${status} avec succès`, 'success');
    }
    
    }
} 
</script>
