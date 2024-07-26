<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader dual-loader mx-auto"></div>
        </div>
        <div v-else>
            <div class="layout-px-spacing">
                <h3>Liste Clients</h3>
                
                <!--
                <div class="d-flex justify-content-between">
                    <div class="d-flex justify-content-start col-md-7  pt-3 pb-0">
                        <select id="client" class="form-control form-select mr-1" @change="filteredItemsCustomer"
                            required v-model="selectedCustomer">
                            <option value="">Sélectionner un tiers</option>
                            <option v-for="customer in customers" :key="customer.id" :value="customer.id">
                                {{ customer.name }}
                            </option>
                        </select>
                        <select id="assignedUser" class="ml-1 form-control form-select" @change="filteredItemsUser"
                            v-model="selectedUser" required>
                            <option value="">Sélectionner un Utilisateur</option>
                            <option v-for="user in users" :key="user.id" :value="user.id"><i
                                    class="far fa-user nav-icon"></i> {{ user.name }}</option>
                        </select>

                        
                            <select id="assignedUser" class="ml-1 form-control form-select" @change="filteredItemsStatus"
                            v-model="selectedStatus" required>
                            <option value="">Sélectionner un Status</option>
                            <option v-for="status in liststatus" :key="status" :value="status">{{ status }}</option>
                        </select>
                    </div>
                    <div class="d-flex justify-content-end pt-3 pb-0">
                        <div class="d-flex align-items-center flex-column flex-sm-row me-1 mr-2">
                            <span class="text-nowrap me-sm-2"></span>
                            <input v-model="min_date" type="date" class="form-control" placeholder="Minimum date..."
                                @change="date_range_change()" />
                        </div>
                        <div class="d-flex align-items-center flex-column flex-sm-row ms-1 ml-2">
                            <span class="text-nowrap me-sm-2"></span>
                            <input v-model="max_date" type="date" class="form-control" placeholder="Maximum date..."
                                @change="date_range_change()" />
                        </div>
                    </div>
                </div>
                

                 
                <div class="row">
                <div class="col-md-7 col-sm-12">
                    <div class="d-flex flex-column">
                        <label for="client">Client</label>
                        <select id="client" class="form-select form-select-sm" @change="filteredItemsCustomer" required v-model="selectedCustomer">
                            <option value="">Sélectionner un tiers</option>
                            <option v-for="customer in customers" :key="customer.id" :value="customer.id">{{ customer.name }}</option>
                        </select>

                        <label for="assignedUser">Utilisateur</label>
                        <select id="assignedUser" class="form-select form-select-sm" @change="filteredItemsUser" required v-model="selectedUser">
                            <option value="">Sélectionner un Utilisateur</option>
                            <option v-for="user in users" :key="user.id" :value="user.id"><i class="far fa-user nav-icon"></i> {{ user.name }}</option>
                        </select>

                        <label for="assignedUser">Status</label>
                        <select id="assignedUser" class="form-select form-select-sm" @change="filteredItemsStatus" required v-model="selectedStatus">
                            <option value="">Sélectionner un Status</option>
                            <option v-for="status in liststatus" :key="status" :value="status">{{ status }}</option>
                        </select>
                    </div>
                </div>
                <div class="col-md-5 col-sm-12">
                    <div class="d-flex flex-column">
                    <label for="min_date">Date Min</label>
                    <input v-model="min_date" type="date" class="form-control form-control-sm" @change="date_range_change()" />
                    <label for="max_date">Date Max</label>
                    <input v-model="max_date" type="date" class="form-control form-control-sm" @change="date_range_change()" />
                    </div>
                </div>
                </div> 
                -->

                <div class="row">
                    <div class="mb-1 col-xl-2 col-lg-2  col-md-2 col-sm-3 col-6">
                         <label for="client">Client</label>
                            <select id="client" class="form-select form-select-sm" @change="filteredItemsCustomer" required v-model="selectedCustomer">
                                <option value="">Sélectionner un tiers</option>
                                <option v-for="customer in customers" :key="customer.id" :value="customer.id">{{ customer.name }}</option>
                            </select>
                    </div>
                    <div class="mb-1 col-xl-2 col-lg-2  col-md-2 col-sm-3 col-6">
                            <label for="assignedUser">Utilisateur</label>
                            <select id="assignedUser" class="form-select form-select-sm" @change="filteredItemsUser" required v-model="selectedUser">
                                <option value="">Sélectionner un Utilisateur</option>
                                <option v-for="user in users" :key="user.id" :value="user.id"><i class="far fa-user nav-icon"></i> {{ user.name }}</option>
                            </select>
                    </div>
                    <div class="mb-1 pr-4 col-xl-2 col-lg-2  col-md-2  col-sm-2 col-4">
                       <label for="assignedUser">Status</label>
                        <select id="assignedUser" class="form-select form-select-sm" @change="filteredItemsStatus" required v-model="selectedStatus">
                                <option value="">Sélectionner un Status</option>
                                <option v-for="status in liststatus" :key="status" :value="status">{{ status }}</option>
                       </select>
                    </div>
                    <div class="mb-1 pl-2 col-xl-2 offset-xl-2 col-lg-2 offset-lg-2 col-md-2 offset-md-2 col-sm-2  col-4">
                      <label for="min_date">Date Min</label>
                        <input v-model="min_date" type="date" class="form-control form-control-sm" @change="date_range_change()" />
                    </div>
                    <div class="mb-1 col-xl-2 col-lg-2  col-md-2 col-sm-2 col-4">
                       <label for="max_date">Date Max</label>
                        <input v-model="max_date" type="date" class="form-control form-control-sm" @change="date_range_change()" />
                    </div>
                </div>
                <div class="row layout-top-spacing">
                    <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
                        <div class="panel br-6 p-0">
                            <div class="custom-table">
                                <v-client-table :data="items" :columns="columns" :options="table_option">
                                    <template #actions="props">
                                        <div class="d-flex text-center">

                                            <button type="button" v-if="props.row.Statut === 'A Planifier'" class="btn btn-sm btn-dark" @click="changeStatus(props.row.id,'Planifier')">Planifier</button>


                                            <router-link :to="`/client/detail/${props.row.id}`" class="ml-1 cancel">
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
import { confirm,confirmstatus,showMessage } from '@/services/swal';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'liste clients' });
const isLoading = ref(false);
const customers = ref([]);
const users = ref([]);
const min_date = ref('');
const max_date = ref('');
const items_all =ref([]);
const selectedCustomer = ref('');
const selectedUser = ref('');
const selectedStatus=ref('');


const columns = ref([
    'Référence', // ref
    'Nom', // Status_devis
    'Adresse', 
    'Utilisateur', 
    'Nature_Travaux',
    'Statut',
    'Profession',
    'Date_Intervention',
    'actions',
]);
const liststatus =ref([
    'Brouillon',
    'Signer',
    'Facture',
    'Planifier',
    'Facture en cours',
    'Installer',
    'Anomalies',
    'Valider',
    'Annuler',
    'A Planifier'
])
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
    const customerResponse = await apiClient.get('/customer/list');
    users.value=customerResponse.data.users;
    customers.value = customerResponse.data.customers;
    isLoading.value = false;
    items_all.value = items.value = customerResponse.data.customers.map(item => ({
        id: item.id,
        Référence: item.ref,
        Nom: item.name,
        Profession: item.profession,
        Adresse: item.address,
        Nature_Travaux: item.nature_travaux,
        Statut: item.status,
        user_id: item.user_id,
        Utilisateur:item.user.name,
        Date_Intervention:item.date_heure_intervation,
    }));
    
    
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

const filteredItemsStatus=()=>{
    let dt = items_all.value;
    console.log('selectedStatus.value',selectedStatus.value);
        if (selectedStatus.value != '' && selectedStatus.value != null) {
            dt = dt.filter((d) => d.Statut === selectedStatus.value);
        }
    items.value = dt;
}

const filteredItemsCustomer = () => {
    console.log('selectedCustomer.value',selectedCustomer.value);
    if (selectedCustomer.value) {
      const dt = items_all.value;
      const filteredDt = dt.filter((item) => item.id === selectedCustomer.value);
      console.log('filteredDt', filteredDt);
      items.value = filteredDt;
    } else {
      items.value = items_all.value;
    }


}

const filteredItemsUser = () => {
    if (selectedUser.value) {
      const dt = items_all.value;
      const filteredDt = dt.filter((item) => item.user_id === selectedUser.value);
      items.value = filteredDt;
    } else {
      items.value = items_all.value;
    }

}

const date_range_change = () => {
  let dt = items_all.value;
  const targetDate = new Date(min_date.value);
  const previousDay = new Date(targetDate.setDate(targetDate.getDate() - 1));
  console.log('previousDay',previousDay);

  const minDateObj = min_date.value ? new Date(previousDay) : null;
  const maxDateObj = max_date.value ? new Date(max_date.value) : null;
  if (minDateObj || maxDateObj ) {
    dt = dt.filter(
      (d) =>
        new Date(d.Date_Intervention) >= minDateObj &&
        (!maxDateObj || new Date(d.Date_Intervention) <= maxDateObj)
    );
  }
  items.value = dt;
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
