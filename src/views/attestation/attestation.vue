
<template>
  <div class="container">
    <div class="row mb-4">
      <div class="col-md-6">
        <h2>Liste des attestations sur l'honneur</h2>
      </div>
      <div class="col-md-6 text-right">
        <router-link to="/attestation/add" class="btn btn-primary" type="button">Ajouter</router-link>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      </div>
    </div>

    <div v-else-if="operations.length > 0">
      <div class="row">
        <div v-for="(operation) in operations" :key="operation.id" class="col-md-6 mb-4">
          <div class="card shadow-sm border-0">
            <div class="card-header bg-primary text-white">
              <h5 class="card-title">{{ operation.nom_site }}</h5>
            </div>
            <div class="card-body">
              <p class="card-text">
                <span class="label-text">Date d'engagement:</span> <span class="value-text">{{ operation.date_engagement }}</span><br />
                <span class="label-text">Date de preuve:</span> <span class="value-text">{{ operation.date_preuve }}</span><br />
                <span class="label-text">Type de logement:</span> <span class="value-text">{{ operation.type_logement }}</span><br />
                <span class="label-text">Taille du chauffe-eau:</span> <span class="value-text">{{ operation.taille_chauffe_eau }}</span><br />
                <span class="label-text">Zone climatique:</span> <span class="value-text">{{ operation.zone_climatique }}</span><br />
                <span class="label-text">Certificats kWh Cumac:</span> <span class="value-text">{{ operation.certificats_kwh_cumac }}</span><br />
                <span class="text-warning">Assigned User:</span> <span class="value-text">{{ getAssignedUserName(operation.user_id) }}</span>
              </p>
              <div class="form-group">
                <label for="userSelect">Assign User:</label>
                <select v-model="selectedUser[operation.id]" @change="assignUser(operation.id)" class="form-control" id="userSelect">
                  <option disabled value="">Select User</option>
                  <option v-for="user in users" :value="user.id" :key="user.id">{{ user.name }}</option>
                </select>
              </div>
              <button class="btn btn-info btn-sm mt-2" @click="handleViewOperation(operation.id)">Voir détails</button>
            </div>
          </div>
        </div>
      </div>

      <!-- Pagination -->
    <div class="d-flex justify-content-center mb-5">
      <nav aria-label="Page navigation">
        <ul class="pagination">
          <!-- Bouton "First" -->
          <li class="page-item" :class="{ disabled: pagination.current_page === 1 }">
            <a class="page-link" href="#" @click.prevent="changePage(1)">First</a>
          </li>

          <!-- Bouton "Previous" -->
          <li class="page-item" :class="{ disabled: !pagination.prev_page_url }">
            <a class="page-link" href="#" @click.prevent="changePage(pagination.current_page - 1)">Previous</a>
          </li>

          <!-- Boutons de pagination numérotés -->
          <li v-for="page in pagination.last_page" :key="page" class="page-item" :class="{ active: page === pagination.current_page }">
            <a class="page-link" href="#" @click.prevent="changePage(page)">{{ page }}</a>
          </li>

          <!-- Bouton "Next" -->
          <li class="page-item" :class="{ disabled: !pagination.next_page_url }">
            <a class="page-link" href="#" @click.prevent="changePage(pagination.current_page + 1)">Next</a>
          </li>

          <!-- Bouton "Last" -->
          <li class="page-item" :class="{ disabled: pagination.current_page === pagination.last_page }">
            <a class="page-link" href="#" @click.prevent="changePage(pagination.last_page)">Last</a>
          </li>
        </ul>
      </nav>
    </div>

    </div>

    <div v-else>
      <p>Aucune attestation trouvée.</p>
    </div>
  </div>
</template>

<!-- <script setup>
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import { showMessage } from "@/services/swal";

const router = useRouter();
const operations = ref([]);
const isLoading = ref(false);
const selectedUser = ref({});
const users = ref([]);

onMounted(async () => {
  isLoading.value = true;
 
  try {
    const response = await apiClient.get('/operations');
    operations.value = response.data;
    // Initialize selectedUser with current assigned user
    operations.value.forEach(operation => {
      selectedUser.value[operation.id] = operation.user_id || '';
    });
  } catch (error) {
    console.error('Erreur lors de la récupération des opérations:', error);
  } finally {
    isLoading.value = false;
  }

  try {
    const userData = await apiClient.get('/filterUser');
    users.value = userData.data;
  } catch (error) {
    console.error('Erreur lors de la récupération des utilisateurs:', error);
  } finally {
    isLoading.value = false;
  }
});

const handleViewOperation = (id) => {
  router.push(`/attestation/detail/${id}`);
};

const assignUser = async (operationId) => {
  try {
    const response = await apiClient.post(`/operations/${operationId}/assign-user`, {
      user_id: selectedUser.value[operationId]
    });
    showMessage(response.data.message)
    // Update the operation's assigned user
    const operation = operations.value.find(op => op.id === operationId);
    if (operation) {
      operation.user_id = selectedUser.value[operationId];
    }
  } catch (error) {
    console.error('Erreur lors de l\'assignation de l\'utilisateur:', error);
  }
};

// Helper function to get the assigned user's name
const getAssignedUserName = (userId) => {
  const user = users.value.find(user => user.id === userId);
  return user ? user.name : 'No user assigned';
};
</script> -->


<script setup>
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import { showMessage } from "@/services/swal";

const router = useRouter();
const operations = ref([]);
const isLoading = ref(false);
const selectedUser = ref({});
const users = ref([]);
const filters = ref({
  start_date: '',
  end_date: ''
});
const perPage = ref(10);
const pagination = ref({
  current_page: 1,
  last_page: 1
});

const fetchOperations = async (url = '/operations') => {
  isLoading.value = true;
  try {
    const params = {
      start_date: filters.value.start_date,
      end_date: filters.value.end_date,
      page: pagination.value.current_page || 1,
      per_page: perPage.value
    };
    const response = await apiClient.get(url, { params });
    operations.value = response.data.data;
    pagination.value = response.data;
    // Initialize selectedUser with current assigned user
    operations.value.forEach(operation => {
      selectedUser.value[operation.id] = operation.user_id || '';
    });
  } catch (error) {
    console.error('Erreur lors de la récupération des opérations:', error);
  } finally {
    isLoading.value = false;
  }
};

onMounted(async () => {
  isLoading.value = true;
  try {
    await fetchOperations();
    const userData = await apiClient.get('/filterUser');
    users.value = userData.data;
  } catch (error) {
    console.error('Erreur lors de la récupération des données:', error);
  } finally {
    isLoading.value = false;
  }
});

const handleViewOperation = (id) => {
  router.push(`/attestation/detail/${id}`);
};

const assignUser = async (operationId) => {
  try {
    const response = await apiClient.post(`/operations/${operationId}/assign-user`, {
      user_id: selectedUser.value[operationId]
    });
    showMessage(response.data.message);
    // Update the operation's assigned user
    const operation = operations.value.find(op => op.id === operationId);
    if (operation) {
      operation.user_id = selectedUser.value[operationId];
    }
  } catch (error) {
    console.error('Erreur lors de l\'assignation de l\'utilisateur:', error);
  }
};

// Helper function to get the assigned user's name
const getAssignedUserName = (userId) => {
  const user = users.value.find(user => user.id === userId);
  return user ? user.name : 'No user assigned';
};

// Fonction de suppression d'une opération
const deleteOperation = async (operationId) => {
  try {
    const response = await apiClient.delete(`/operations/${operationId}`);
    showMessage(response.data.message);
    // Recharger les opérations après suppression
    await fetchOperations();
  } catch (error) {
    console.error('Erreur lors de la suppression de l\'opération:', error);
  }
};

</script>


<style scoped>
.spinner-border {
  width: 3rem;
  height: 3rem;
}
.card-header {
  background-color: #007bff;
  color: white;
}
.card {
  border-radius: 0.75rem;
  overflow: hidden;
}
.card-body {
  padding: 1.25rem;
}
.card-body p {
  margin-bottom: 0;
}
.card-text {
  line-height: 1.5;
}
.label-text {
  font-weight: bold;
  color: #007bff;
}
</style>





