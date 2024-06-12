<template>
  <div class="container">
    <div class="row mb-4">
      <div class="col-md-6">
        <h6>Liste des clients</h6>
      </div>
      <div class="col-md-6 text-right">
        <router-link to="/user/form/add" class="btn btn-primary btn btn-xs" type="button">+</router-link>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border" role="status">
          <span class="visually-hidden"></span>
        </div>
      </div>
    </div>

    
    <div v-else class="card-body">
      <div id="example2_wrapper" class="dataTables_wrapper dt-bootstrap4">
        <div class="row">
          <div class="col-sm-12">
            <table id="example2" class="table table-bordered table-hover dataTable dtr-inline"
              aria-describedby="example2_info">
              <thead>
                <tr>
                  <th>Name</th>
                  <th>Profession</th>
                  <th>Address</th>
                  <th>Phone</th>
                  <th>Nature Travaux</th>
                  <th>Code Agent</th>
                  <th>Date Heure Intervation</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="user in users.data" :key="user.id">
                  <td>{{ user.name }} {{ user.firstname }}</td>
                  <td>{{ user.profession }}</td>
                  <td>{{ user.address }}</td>
                  <td>{{ user.phone }}</td>
                  <td>{{ user.nature_travaux }}</td>
                  <td>{{ user.user.name  }} {{ user.user.firstname  }} <small class="badge bg-primary">{{ user.user.role.name  }}</small></td>
                  <td>{{ user.date_heure_intervation }}</td>
                  <td> <span :class="{ 'bg-warning': user.status === 'Pending', 'bg-info': user.status === 'InProgress', 'bg-success': user.status === 'Completed', 'bg-danger': user.status === 'Cancelled' }"> {{ user.status }}</span></td>
                  <td>
                    <div class="row">
                      <div class="col-md-6">
                        <router-link :to="`/user/form/edit/${user.id}`" class="btn btn-xs btn-warning"> <i class="fas fa-edit"></i></router-link>
                      </div>
                      <div class="col-md-6">
                        <button class="btn btn-xs btn-danger" @click="confirmDelete(user.id)"> <i class="fas fa-trash-alt"></i></button>
                      </div>
                    </div>
                  </td>
                </tr>
              </tbody>
              <tfoot>
                <tr>
                  <th>Name</th>
                  <th>Profession</th>
                  <th>Address</th>
                  <th>Phone</th>
                  <th>Nature Travaux</th>
                  <th>Code Agent</th>
                  <th>Date Heure Intervation</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </tfoot>
            </table>
          </div>
        </div>
        <div class="row mb-5">
          <div class="col-sm-12">
            <nav aria-label="Page navigation">
              <ul class="pagination">
                <li class="page-item" :class="{ disabled: !users.prev_page_url }">
                  <a class="page-link" href="#" @click.prevent="fetchUsers(users.prev_page_url)">Précédent</a>
                </li>
                <li class="page-item" :class="{ disabled: !users.next_page_url }">
                  <a class="page-link" href="#" @click.prevent="fetchUsers(users.next_page_url)">Suivant</a>
                </li>
              </ul>
            </nav>
          </div>
        </div>
      </div>
    </div>

    
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="deleteModalLabel">Confirmer la suppression</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body">
            Êtes-vous sûr de vouloir supprimer ce client ?
          </div>
          <div class="modal-footer">
            <div class="row">
              <div class="col-md-6">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
              </div>

              <div class="col-md-6">
              <button type="button" class="btn btn-danger" @click="deleteUser">Supprimer</button>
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
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import { Modal } from 'bootstrap';

import {showMessage} from '@/services/swal';

const router = useRouter();
const users = ref([]);
const isLoading = ref(false);
const error = ref(null);
const userIdToDelete = ref(null);

const fetchUsers = async (url = '/customer') => {
  isLoading.value = true;
  try {
    const response = await apiClient.get(url);
    console.log('user', response.data);
    users.value = response.data;
  } catch (err) {
    error.value = err;
    console.error('Erreur lors de la récupération des opérations:', err);
  } finally {
    isLoading.value = false;
  }
};

const confirmDelete = (id) => {
  userIdToDelete.value = id;
  const deleteModal = new Modal(document.getElementById('deleteModal'));
  deleteModal.show();
};

const deleteUser = async () => {
  try {
    await apiClient.delete(`/customer/${userIdToDelete.value}`);
    fetchUsers(); // Refresh the list after deletion
    showMessage('Client a été bien supprimé.','danger');
  } catch (err) {
    console.error('Erreur lors de la suppression du client:', err);
  } finally {
    const deleteModal = Modal.getInstance(document.getElementById('deleteModal'));
    deleteModal.hide();
  }
};

onMounted(() => {
  fetchUsers();
});
</script>

<style  scoped>

.row {
  display: flex;
}

.col-md-6 {
  flex: 1;
}

.btn-xs {
  font-size: 0.8rem; 
  padding: 5px 8px; 
}

/* @media (max-width: 768px) {
  .table th,
  .table td {
    white-space: nowrap; 
    overflow: hidden; 
    text-overflow: ellipsis; 
  }

  .table th[data-field="Name"],
  .table td[data-field="Name"] {
    width: 10%; 
  }
} */


</style>