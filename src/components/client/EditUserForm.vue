<!-- <template>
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
   -->
   <!-- <template>
    <div class="d-flex justify-content-center mr-5 ml-5 mb-5">
      <form @submit.prevent="handleSubmit" class="mb-5">
      <div v-scroll-spy class="">
        <div class="row">
        <div id="fuSingleFile" class="col-lg-6 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Photos de Profil</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <div class="custom-file-container" data-upload-id="myFirstImage">
                <label>Téléchargement (Fichier unique)
                  <a href="javascript:void(0)" class="custom-file-container__image-clear"
                    title="Clear Image">x</a></label>
                <label class="custom-file-container__custom-file">
                  <input type="file" @change="handleFileUpload"  class="custom-file-container__custom-file__custom-file-input" accept="image/*" />
                  <input type="hidden"  name="MAX_FILE_SIZE" value="10485760" />
                  <span class="custom-file-container__custom-file__custom-file-control"></span>
                </label>
                <div class="custom-file-container__image-preview"></div>
              </div>
  
            </div>
          </div>
        </div>
        <div class="col-lg-6 layout-spacing mt-4">
          <div class="panel-heading mt-1">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Informations Personnelles</h4>
                </div>
              </div>
            </div>
  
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
              <input type="text" id="profession" v-model="formData.profession" class="form-control">
            </div>
          </div>
          <div class="col-md-6">
            <div class="form-group">
              <label for="address">Adresse:</label>
              <input type="text" id="address" v-model="formData.address" class="form-control">
            </div>
          </div>
        </div>
        <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Contact et Logement</h4>
                </div>
              </div>
            </div>
  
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
              <input required type="number" id="superficie" v-model="formData.superficie" class="form-control">
  
            </div>
          </div>
  
        </div>
  
        <div class="row mb-3">
          <div class="col-md-6">
            <div class="form-group">
              <label for="date_heure_intervation">Date et Heure d'Intervention: <span class="text-danger">*</span></label>
              <input required type="datetime-local" id="date_heure_intervation" v-model="formData.date_heure_intervation"
                class="form-control">
            </div>
          </div>
          <div class="col-md-6">
            <div class="form-group">
              <label for="type_agent">Type d'Agent: <span class="text-danger">*</span></label>
              <select required id="type_agent" v-model="formData.type_agent" class="form-control">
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
  </template>
   -->

  
<template>
  <div>
    <form @submit.prevent="handleSubmit" class="mb-5">
    <div v-scroll-spy class="">
      <div class="row">
      <div id="fuSingleFile" class="col-lg-4 layout-spacing">
        <div class="statbox panel box box-shadow">
          <div class="panel-heading">
            <div class="row">
              <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                <h4>Photos de Profil</h4>
              </div>
            </div>
          </div>
          <div class="panel-body">
            <div class="custom-file-container" data-upload-id="myFirstImage">
              <label>Téléchargement (Fichier unique)
                <a href="javascript:void(0)" class="custom-file-container__image-clear"
                  title="Clear Image">x</a></label>
              <label class="custom-file-container__custom-file">
                <input type="file" @change="handleFileUpload"  class="custom-file-container__custom-file__custom-file-input" accept="image/*" />
                <input type="hidden"  name="MAX_FILE_SIZE" value="10485760" />
                <span class="custom-file-container__custom-file__custom-file-control"></span>
              </label>
              <div class="custom-file-container__image-preview"></div>
            </div>

          </div>
        </div>
      </div>
      <div class="col-lg-8 layout-spacing">
        <div class="panel-heading mt-1">
            <div class="row">
              <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                <h4>Informations Personnelles</h4>
              </div>
            </div>
          </div>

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
            <input type="text" id="profession" v-model="formData.profession" class="form-control">
          </div>
        </div>
        <div class="col-md-6">
          <div class="form-group">
            <label for="address">Adresse:</label>
            <input type="text" id="address" v-model="formData.address" class="form-control">
          </div>
        </div>
      </div>
      <div class="panel-heading">
            <div class="row">
              <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                <h4>Contact et Logement</h4>
              </div>
            </div>
          </div>

        <div class="row mb-3">
        <div class="col-md-6">
          <div class="form-group">
            <label for="phone">Téléphone: <span class="text-danger">*</span></label>
            <input required type="number" id="phone" v-model="formData.phone" class="form-control">
          </div>
        </div>
        <div class="col-md-6">
          <div class="form-group">
            <label for="type_logement">Type de Logement: <span class="text-danger">*</span></label>
           <!-- <select required id="type_logement" v-model="formData.type_logement" class="form-control">
              <option value="Maison individuelle">Maison individuelle</option>
              <option value="Appartement">Appartement</option>
            </select>
            -->
            <multiselect v-model="formData.type_logement" :options="options2" :searchable="true" placeholder="Choisir..." selected-label="" select-label="" deselect-label=""></multiselect>
          </div>
        </div>
        <div class="col-md-6">
          <div class="form-group">
            <label for="phone">Contact: <span class="text-danger">*</span></label>
            <input required type="number" id="phone" v-model="formData.contact" class="form-control">
          </div>
        </div>
      </div>
      

        
      </div>
    </div>
  </div>
      <h5 class="mb-3">Informations Supplémentaires</h5>
      <div class="row mb-3">
        <div class="col-md-4">
          <div class="form-group">
            <label for="lieu_habilitations">Lieu des Habilitations:</label>
            <input type="text" id="lieu_habilitations" v-model="formData.lieu_habilitations" class="form-control">
          </div>
        </div>
        <div class="col-md-4">
          <div class="form-group">
            <label for="nature_travaux">Nature des Travaux: <span class="text-danger">*</span></label>
            <input required type="text" id="nature_travaux" v-model="formData.nature_travaux" class="form-control">
          </div>
        </div>
        <div class="col-md-4">
          <div class="form-group">
            <label for="superficie">Taille du chauffe-eau : <span class="text-danger">*</span></label>
           <!-- <input required type="number" id="superficie" v-model="formData.superficie" class="form-control"> -->
            <multiselect v-model="formData.superficie" :options="options3" :searchable="true" placeholder="Choisir..." selected-label="" select-label="" deselect-label=""></multiselect>

          </div>
        </div>
      </div>

      <div class="row mb-3">
        <div class="col-md-4">
          <div class="form-group">
            <label for="date_heure_intervation">Date et Heure d'Intervention: <span class="text-danger">*</span></label>
            <input required type="datetime-local" id="date_heure_intervation" v-model="formData.date_heure_intervation"
              class="form-control">
          </div>
        </div>
        <div class="col-md-4">
          <div class="form-group">
            <label for="type_agent">Type d'Agent: <span class="text-danger">*</span></label>
            <!--<select required id="type_agent" v-model="formData.type_agent" class="form-control">
              <option value="locataire">Locataire</option>
              <option value="proprietaire">Proprietaire</option>
            </select>
          -->
            <multiselect v-model="formData.type_agent" :options="options1" :searchable="true" placeholder="Choisir..." selected-label="" select-label="" deselect-label=""></multiselect>


          </div>
        </div>
        <div class="col-md-4">
          <div class="form-group">
            <label for="email">Email: <span class="text-danger">*</span></label>
            <div class="input-group">
            <span class="input-group-text" id="basic-addon1">@</span>
              <input v-model="formData.email" type="email" id="email" class="form-control" placeholder="Email" required>
            </div>
          </div>
        </div>
      </div>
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
</template>

  <script setup>
  import { ref, onMounted } from 'vue';
  import Multiselect from '@suadelabs/vue3-multiselect';
  import '@suadelabs/vue3-multiselect/dist/vue3-multiselect.css';
  import { useRouter, useRoute } from 'vue-router';
  import { apiClient } from '@/config/api.config';
  import '@/assets/sass/forms/file-upload-with-preview.min.css';
  import FileUploadWithPreview from 'file-upload-with-preview';
  import { useMeta } from '@/composables/use-meta';
  useMeta({ title: 'Modifier Client' });
  import '@/assets/sass/scrollspyNav.scss';

  


  

  
  const router = useRouter();
  const route = useRoute();
  
  const errors = ref({}); 
  const showPassword = ref(false);
  const loading = ref(false); 
  const isLoading = ref(false);
  const options1 = ref(['Locataire', 'Proprietaire']);
 const options2 = ref(['Maison individuelle', 'Appartement']);
 const options3 = ref(['10-150L', '>150L']);
  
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
    passwordConfirmation: '',
    file:null,
    contact:''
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

  const handleFileUpload=(event)=> {
    // Access the uploaded file object from the event
    const uploadedFile = event.target.files[0];

    // Check if a file is selected
    if (!uploadedFile) {
      return; // Handle empty selection (optional)
    }

    // Validate file size (optional)
    if (uploadedFile.size > 10485760) { // Assuming the size limit is in bytes
      console.error('File size exceeds limit!');
      return; // Handle large files (optional)
    }

    // Update `formData.file` with the uploaded file
   formData.value.file = uploadedFile;

    // Further processing (e.g., display preview, send to server)
    // handleFileProcessing(uploadedFile); // Call a separate method for processing
  }
  
  const handleSubmit = async () => {
    try {
      loading.value = true;
      console.log('formData.value',formData.value);
      const response = await apiClient.put(`/customer/${route.params.id}`, formData.value,{
          headers: {
            'Content-Type': 'multipart/form-data', 
          },
        });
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
      console.log('response',response);
      Object.assign(formData.value, response.data);
      isLoading.value = false;
    } catch (error) {
      console.error('Error fetching user data:', error);
      isLoading.value = false;
    }
  };
  
  onMounted(() => {
    fetchClientData();
    initTooltip();

  //single file upload
  new FileUploadWithPreview('myFirstImage', {
    images: {
      baseImage: import('@/assets/images/file-preview.png'),
      backgroundImage: '',
    },
  });
  });
  const initTooltip = () => {
  setTimeout(() => {
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    tooltipTriggerList.map((tooltipTriggerEl) => {
      return new window.bootstrap.Tooltip(tooltipTriggerEl);
    });
  });
};
  
  </script>
  
  <style scoped>
    .form-group {
      margin-bottom: 1rem;
    }
    .input-group-text {
      cursor: pointer;
    }
  </style>
