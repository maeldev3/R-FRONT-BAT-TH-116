<template>
  <div>
      
    <div v-if="isLoading" class="d-flex justify-content-center my-5">
      <div class="loader dual-loader mx-auto"></div>
      </div>
      <div v-else>
        <div class="d-flex justify-content-between align-items-center mb-4">
          <div class="ml-3">
            <h3 >Stock à une Date Spécifique</h3>

          </div>
              <div class="d-flex align-items-center mr-4">
                  <div class="me-3 mr-2">
                      <label for="entrepot-select" class="form-label">Choix entrepôt</label>
                      <select id="entrepot-select" class="form-control" v-model="choix_entrepot" @change="fetchStockAtDate">
                          <option :value="item.id" v-for="item in entrepot" :key="item.id">{{ item.nom }}</option>
                      </select>
                  </div>
                  <div>
                      <label for="date-select" class="form-label">Date</label>
                      <input type="date" id="date-select" class="form-control" v-model="date" @change="fetchStockAtDate">
                  </div>
              </div>
          </div>
          <div class="layout-px-spacing">
                <div class="row layout-top-spacing">
                    <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
                        <div class="panel br-6 p-0">
                            <div class="custom-table">
                                <v-client-table :data="items" :columns="columns" :options="table_option">
                                    <template #actions="props">
                                        <div class="actions text-center">
                                            <a href="javascript:;" class="cancel" @click="delete_row(props.row)">
                                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" class="feather feather-x-circle table-cancel">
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
import { ref, onMounted } from 'vue';
import { apiClient } from "@/config/api.config";
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Stock à date' });

const isLoading = ref(true);

// Initialize date with the current date
const date = ref(new Date().toISOString().slice(0, 10));
const items = ref([]);
const choix_entrepot = ref(null);
const entrepot = ref([]);

const fetchStockAtDate = async () => {
  if (!choix_entrepot.value) return;
  isLoading.value = true;
  try {
    const response = await apiClient.get(`/entrepots/${choix_entrepot.value}/stock-at-date`, {
      params: { date: date.value }
    });
    const entrepot = response.data.entrepot;
    const responseDate = response.data.date;
    items.value = response.data.produits.map(item => ({
        Non_Entrepot: entrepot.nom,
        Numeros_Serie: item.numeros_series,
        Reference_Societe: item.refsociete,
        Total_Quantite: item.quantite,
        Date: responseDate
    }));
    console.log('items', items.value);
  } catch (error) {
    console.error('Erreur lors de la récupération du stock:', error);
  } finally {
    isLoading.value = false;
  }
}

const columns = ref([
  'Non_Entrepot',
  'Reference_Societe',
  'Numeros_Serie',
  'Total_Quantite',
  'Date'
]);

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

onMounted(async() => {
  try {
    const entrepotResponse = await apiClient.get('/entrepots/fitreinfo');
    entrepot.value = entrepotResponse.data;
    if (entrepot.value.length > 0) {
      choix_entrepot.value = entrepot.value[0].id;
      await fetchStockAtDate();
    }
  } catch (error) {
    console.error('Erreur lors de la récupération des entrepôts:', error);
  }
  isLoading.value = false;
});
</script>

<style scoped>
/* Ajoutez ici vos styles */
</style>
