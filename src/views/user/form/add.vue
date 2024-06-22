<!-- 
<template>
    <div class="d-flex justify-content-center mb-5">
      <div class="col-md-8">
        <div class="card ">
          <h3 class="text-center mt-4 mb-4">Formulaire Ajouter Client</h3>
          <div class="card-body">
            <form @submit.prevent="handleSubmit">
              <h5 class="mb-3">Informations Personnelles</h5>
              <div class="row mb-3">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="name">Nom: <span class="text-danger">*</span></label>
                    <input type="text" id="name" v-model="formData.name" class="form-control" >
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
                    <input   type="text" id="lieu_habilitations" v-model="formData.lieu_habilitations" class="form-control">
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
                    <input required type="datetime-local" id="date_heure_intervation" v-model="formData.date_heure_intervation" class="form-control">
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
                <span v-if="!loading">Enregistre</span>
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
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import { apiLogin,apiClient } from '@/config/api.config';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Ajouter client' });


const router = useRouter();

const errors = ref({}); // Array or object for storing specific field errors
const showPassword = ref(false);
const loading = ref(false); // Flag to indicate loading state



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

        const response = await apiClient.post('/customer', formData.value);
        loading.value = false; 
        showMessage('Registration customer successful! Please login.');

        router.push(`/user`);
    } catch (error) {
        console.error('Error creating user:', error);
        // Handle creation error (e.g., show error message)
        loading.value = false; // Set loading state to true on form submission

    }
};

</script>

<style scoped>
  .form-group {
    margin-bottom: 1rem;
  }
  .input-group-text {
    cursor: pointer;
  }
</style> -->



<template>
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
          <span v-if="!loading">Enregistre</span>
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
import { onMounted, ref } from 'vue';

import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/forms/file-upload-with-preview.min.css';
import FileUploadWithPreview from 'file-upload-with-preview';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Formulaire Client' });
import { useRouter } from 'vue-router';
import { apiLogin, apiClient } from '@/config/api.config';




const router = useRouter();

const errors = ref({}); // Array or object for storing specific field errors
const showPassword = ref(false);
const loading = ref(false); // Flag to indicate loading state


const code_arr = ref([]);

onMounted(() => {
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
  date_heure_intervation: '',
  type_agent: '',
  email: '',
  password: '',
  passwordConfirmation: '',
  file:null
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
  console.log('data',formData.value);
  try {
    loading.value = true;
    const response = await apiClient.post('/customer',formData.value,{
          headers: {
            'Content-Type': 'multipart/form-data', 
          },
        });
    loading.value = false;
    showMessage('Registration client succes.');
    router.push(`/user`);
  } catch (error) {
    console.error('Error creating user:', error);
    loading.value = false; // Set loading state to true on form submission

  }
};


 const handleFileProcessing =(file) =>{
    // Implement logic to display a preview, send to server, etc.
    // You can use the FileReader API for preview or a library like Axios for server communication

    // Example preview using FileReader (replace with your desired processing):
    const reader = new FileReader();
    reader.readAsDataURL(file);
    reader.onload = (e) => {
      const previewImage = document.querySelector('.custom-file-container__image-preview');
      previewImage.style.backgroundImage = `url(${e.target.result})`; // Display preview image
    };
  }

</script>



<style scoped>
  .form-group {
    margin-bottom: 1rem;
  }
  .input-group-text {
    cursor: pointer;
  }
  /* Style the heading */
h5.supplementary-info-heading {
  text-align: center; /* Center the heading text */
  margin-bottom: 2rem; /* Add some spacing below the heading */
  font-weight: 600; /* Increase font weight for emphasis */
  color: #333; /* Use a dark gray color for contrast */
}

/* Style the form group container */
.form-group {
  margin-bottom: 1.5rem; /* Add spacing between form groups */
}

/* Style the form labels */
label {
  display: block; /* Make labels block-level for better spacing */
  margin-bottom: 0.5rem; /* Add some space between labels and inputs */
  font-weight: 500; /* Increase font weight for labels */
  color: #666; /* Use a lighter gray color for labels */
}

/* Style the form inputs */
input[type="text"],
input[type="number"],
input[type="datetime-local"],
select {
  width: 100%; /* Make inputs span the full width */
  padding: 0.8rem; /* Add some padding for better visual appearance */
  border: 1px solid #ccc; /* Add a subtle border */
  border-radius: 4px; /* Add rounded corners for a modern look */
  box-sizing: border-box; /* Ensure padding and border are included in width calculation */
}

/* Style the required indicator (red asterisk) */
.text-danger {
  margin-left: 5px; /* Add some space to the left of the asterisk */
}
/* Style the custom dropdown arrow (replace with your desired arrow image) */
select {
  appearance: none; /* Remove default dropdown arrow */
  padding-right: 0.8rem; /* Add space for the custom arrow */
  background-image: url("data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMCAxMCI+PGVsbCBkPSJNNSAybDIgMiBMMCA4IiBmaWxsPSIjYWFhIi8+PC9zdmc+"); /* Replace with your base64 encoded SVG image data */
  background-repeat: no-repeat;
  background-position: right 0.5rem center; /* Position the arrow at the right edge */
  background-size: 12px; /* Adjust the size of the arrow image */
}

/* Style the select element on focus (optional) */
select:focus {
  outline: 1px solid #ccc; /* Add a light outline on focus */
}
</style>