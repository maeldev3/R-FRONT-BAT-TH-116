<template>
    <div class="d-flex justify-content-center mb-5">
      <div class="col-md-8">
        <div class="card ">
          <h3 class="text-center mt-4 mb-4">Formulaire Modifier Client</h3>
          <div class="card-body">
            <form @submit.prevent="handleSubmit">
              <h5 class="mb-3">Informations Personnelles</h5>
              <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="name">Nom: <span class="text-danger">*</span></label>
                    <input type="text" id="name" v-model="formData.name" class="form-control">
                  </div>
                </div>
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="firstname">Prénom:</label>
                    <input required type="text" id="firstname" v-model="formData.firstname" class="form-control">
                  </div>
                </div>
              </div>
              
              <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="profession">Profession: <span class="text-danger">*</span></label>
                    <input  type="text" id="profession" v-model="formData.profession" class="form-control">
                  </div>
                </div>
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="address">Adresse:</label>
                    <input type="text" id="address" v-model="formData.address" class="form-control">
                  </div>
                </div>
              </div>
  
              <h5 class="mb-3">Contact et Logement</h5>
              <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="phone">Téléphone: <span class="text-danger">*</span></label>
                    <input required type="tel" id="phone" v-model="formData.phone" class="form-control">
                  </div>
                </div>
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="type_logement">Type de Logement: <span class="text-danger">*</span></label>
                    <select required id="type_logement" v-model="formData.type_logement" class="form-control">
                      <option value="Maison individuelle">Maison individuelle</option>
                      <option value="Appartement">Appartement</option>
                    </select>
                  </div>
                </div>
              </div>
  
              <h5 class="mb-3">Informations Supplémentaires</h5>
              <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="lieu_habilitations">Lieu des Habilitations:</label>
                    <input type="text" id="lieu_habilitations" v-model="formData.lieu_habilitations" class="form-control">
                  </div>
                </div>
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="nature_travaux">Nature des Travaux: <span class="text-danger">*</span></label>
                    <input required type="text" id="nature_travaux" v-model="formData.nature_travaux" class="form-control">
                  </div>
                </div>
              </div>
  
              <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="superficie">Superficie: <span class="text-danger">*</span></label>
                    <select required id="type_logement" v-model="formData.superficie" class="form-control">
                      <option value="10-150L">10-150L</option>
                      <option value=">150L">&gt;150L</option>
                    </select>
                  </div>
                </div>
                <!-- <div class="col-md-6">
                  <label for="zone_climatique">Zone climatique: <span class="text-danger">*</span></label>
                  <select id="zone_climatique" class="form-control form-select" v-model="formData.zone_climatique" required>
                    <option value="H1">H1</option>
                    <option value="H2">H2</option>
                    <option value="H3">H3</option>
                  </select>
                </div> -->
              </div>
  
              <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="date_heure_intervation">Date et Heure d'Intervention: <span class="text-danger">*</span></label>
                    <input  type="datetime-local" id="date_heure_intervation" v-model="formData.date_heure_intervation" class="form-control">
                  </div>
                </div>
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="type_agent">Type d'Agent: <span class="text-danger">*</span></label>
                    <select  id="type_agent" v-model="formData.type_agent" class="form-control">
                      <option value="locataire">Locataire</option>
                      <option value="proprietaire">Proprietaire</option>
                    </select>
                  </div>
                </div>
              </div>
  
              <h5 class="mb-3">Compte Utilisateur</h5>
              <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="email">Email: <span class="text-danger">*</span></label>
                    <div class="input-group">
                      <input v-model="formData.email" type="email" id="email" class="form-control" placeholder="Email" required>
                      <div class="input-group-append">
                        <div class="input-group-text">
                          <span class="fas fa-envelope"></span>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
  
              <!-- <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="password">Mot de Passe: <span class="text-danger">*</span></label>
                    <div class="input-group">
                      <input v-model="formData.password" :type="showPassword ? 'text' : 'password'" id="password" class="form-control" placeholder="Password" :disabled="loading">
                      <div class="input-group-append">
                        <div class="input-group-text" @click="togglePasswordVisibility" style="cursor: pointer;">
                          <span :class="showPassword ? 'fas fa-eye' : 'fas fa-lock'"></span>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="passwordConfirmation">Confirmer Mot de Passe: <span class="text-danger">*</span></label>
                    <div class="input-group">
                      <input v-model="formData.passwordConfirmation" :type="showPassword ? 'text' : 'password'" id="passwordConfirmation" class="form-control" placeholder="Retype password" :disabled="loading">
                      <div class="input-group-append">
                        <div class="input-group-text">
                          <span class="fas fa-lock"></span>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
   -->
              <div class="float-right">
                <button type="submit" class="btn btn-primary" :disabled="loading">
                  <span v-if="!loading">Modifier</span>
                  <span v-else>
                    <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
                    Chargement...
                  </span>
                </button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  </template>
  
  <script setup>
  import { ref, onMounted } from 'vue';
  import { useRouter, useRoute } from 'vue-router';
  import { apiClient } from '@/config/api.config';
  
  const router = useRouter();
  const route = useRoute();
  
  const errors = ref({}); 
  const showPassword = ref(false);
  const loading = ref(false); 
  const isLoading = ref(false);
  
  const togglePasswordVisibility = () => {
    showPassword.value = !showPassword.value;
  };
  
  const formData = ref({
    name: '',
    firstname: '',
    profession: '',
    address: '',
    phone: '',
    type_logement: '',
    lieu_habilitations: '',
    nature_travaux: '',
    superficie: '',
    zone_climatique:'',
    date_heure_intervation: '',
    type_agent: '',
    email: '',
    password: '',
    passwordConfirmation: ''
  });
  
  const showMessage = (msg = '', type = 'success') => {
    const toast = window.Swal.mixin({
      toast: true,
      position: 'top',
      showConfirmButton: false,
      timer: 3000,
    });
    toast.fire({
      icon: type,
      title: msg,
      padding: '10px 20px',
    });
  };
  
  const handleSubmit = async () => {
    try {
      loading.value = true;
      const response = await apiClient.put(`/customer/${route.params.id}`, formData.value);
      loading.value = false;
      showMessage('Customer information updated successfully!');
      router.push(`/user`);
    } catch (error) {
      console.error('Error updating user:', error);
      loading.value = false;
    }
  };
  
  const fetchClientData = async () => {
    try {
      isLoading.value = true;
      const response = await apiClient.get(`/customer/${route.params.id}`);
      Object.assign(formData.value, response.data);
      isLoading.value = false;
    } catch (error) {
      console.error('Error fetching user data:', error);
      isLoading.value = false;
    }
  };
  
  onMounted(() => {
    fetchClientData();
  });
  
  </script>
  
  <style scoped>
    .form-group {
      margin-bottom: 1rem;
    }
    .input-group-text {
      cursor: pointer;
    }
  </style>
