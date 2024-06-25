<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="spinner-border text-primary" role="status" aria-hidden="true">
            </div>
        </div>
        <div v-else>
<h3>Clients en cours</h3>
    <div class="layout-px-spacing">       
        <div class="row layout-top-spacing">
            <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
                <div class="panel br-6 p-0">
                    <div class="custom-table">
                        <v-client-table :data="items" :columns="columns" :options="table_option">
                            <template #actions="props">
                                <div class="actions text-center">
                                    <a href="javascript:;" class="cancel" @click="delete_row(props.row)">
                                        <svg
                                            xmlns="http://www.w3.org/2000/svg"
                                            width="24"
                                            height="24"
                                            viewBox="0 0 24 24"
                                            fill="none"
                                            stroke="currentColor"
                                            stroke-width="1.5"
                                            stroke-linecap="round"
                                            stroke-linejoin="round"
                                            class="feather feather-x-circle table-cancel"
                                        >
                                            <circle cx="12" cy="12" r="10"></circle>
                                            <line x1="15" y1="9" x2="9" y2="15"></line>
                                            <line x1="9" y1="9" x2="15" y2="15"></line>
                                        </svg>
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
    
import { ref, onMounted, watch,computed } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";

    import { useMeta } from '@/composables/use-meta';
    useMeta({ title: 'Clients en cours' });
const isLoading = ref(false);
    
const columns = ref([
  'Référence', // ref
  'Nom', // Status_devis
  'Addres', // utilisateur
  'Nature_Travaux',
  'Status',
  'Proffession',
  'Action',
]);
    const items = ref([]);
    const table_option = ref({
  perPage: 10,
  perPageValues: [5, 10, 20, 50,100,200],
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


   const  bind_data = async()=>{
    isLoading.value = true;
    const customerResponse = await apiClient.get('/customer/entente');
    console.log('customerResponse',customerResponse);
    items.value = customerResponse.data.map(item => ({
      Référence: item.ref,
      Nom: item.name,
      Addres: item.address,
      Nature_Travaux: item.nature_travaux,
      Status: item.status,
      Proffession: item.profession,
    
    }));
    isLoading.value= false;
   }

   
   onMounted(() => {
        bind_data();
    });
    
    const delete_row = (item) => {
        if (confirm('Are you sure want to delete selected row ?')) {
            items.value = items.value.filter((d) => d.id != item.id);
        }
    };
</script>
