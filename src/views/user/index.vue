<template>
  <div class="container">
    <div class="row mb-4">
      <div class="col-md-6">
        <h2>Liste des clients</h2>
      </div>
      <div class="col-md-6 text-right">
        <router-link to="/user/form/add" class="btn btn-primary" type="button">Ajouter</router-link>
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
          <div class="col-sm-12 col-md-6"></div>
          <div class="col-sm-12 col-md-6"></div>
        </div>
        <div class="row">
          <div class="col-sm-12">
            <table id="example2" class="table table-bordered table-hover dataTable dtr-inline"
              aria-describedby="example2_info">
              <thead>
                <tr>
                  <th>Name</th>
                  <th>Firstname</th>
                  <th>Profession</th>
                  <th>Address</th>
                  <th>Phone</th>
                  <th>Type Logement</th>
                  <th>Phonenumber</th>
                  <th>Lieu Habilitations</th>
                  <th>Nature Travaux</th>
                  <th>Superficie</th>
                  <th>Code Agent</th>
                  <th>Date Heure Intervation</th>
                  <th>Type Agent</th>
                  <th>Email</th>
                  <th>Role</th>
                  <th>Created At</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="user in users" :key="user.id">
                  <td>{{ user.name }}</td>
                  <td>{{ user.firstname }}</td>
                  <td>{{ user.profession }}</td>
                  <td>{{ user.address }}</td>
                  <td>{{ user.phone }}</td>
                  <td>{{ user.type_logement }}</td>
                  <td>{{ user.phonenumber }}</td>
                  <td>{{ user.lieu_habilitations }}</td>
                  <td>{{ user.nature_travaux }}</td>
                  <td>{{ user.superficie }}</td>
                  <td>{{ user.code_agent }}</td>
                  <td>{{ user.date_heure_intervation }}</td>
                  <td>{{ user.type_agent }}</td>
                  <td>{{ user.email }}</td>
                  <td>{{ user.role }}</td>
                  <td>{{ user.created_at }}</td>
                </tr>
              </tbody>
              <tfoot>
                <tr>
                  <th>Name</th>
                  <th>Firstname</th>
                  <th>Profession</th>
                  <th>Address</th>
                  <th>Phone</th>
                  <th>Type Logement</th>
                  <th>Phonenumber</th>
                  <th>Lieu Habilitations</th>
                  <th>Nature Travaux</th>
                  <th>Superficie</th>
                  <th>Code Agent</th>
                  <th>Date Heure Intervation</th>
                  <th>Type Agent</th>
                  <th>Email</th>
                  <th>Role</th>
                  <th>Created At</th>
                </tr>
              </tfoot>
            </table>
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

const router = useRouter();
const users = ref([]);
const isLoading = ref(false);
const error = ref(null);

onMounted(async () => {
  isLoading.value = true;
  try {
    const response = await apiClient.get('/users');
    console.log('user', response.data);
    users.value = response.data;
  } catch (err) {
    error.value = err;
    console.error('Erreur lors de la récupération des opérations:', err);
  } finally {
    isLoading.value = false;
  }
});

const handleViewOperation = (id) => {
  router.push(`/attestation/detail/${id}`);
};
</script>

<!-- 
<script setup>
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";

const router = useRouter();
const users = ref([]);
const isLoading = ref(false);

onMounted(async () => {
  isLoading.value = true;
  try {
    const response = await apiClient.get('/users');
    console.log('user', response.data);
    users.value = response.data;
  } catch (error) {
    console.error('Erreur lors de la récupération des opérations:', error);
  } finally {
    isLoading.value = false;
  }
});

const handleViewOperation = (id) => {
  router.push(`/attestation/detail/${id}`);
};
</script> -->
