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
        <div class="col-md-6">
          <div class="form-group">
            <label for="phone">Numéros TVA: <span class="text-danger">*</span></label>
            <input required type="number" id="phone" v-model="formData.numeros_tva" class="form-control">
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

      <h5 class="mb-3">Informations fiscales</h5>
      <div class="row mb-3">
        <div class="col-md-4">
          <div class="form-group">
            <label for="lieu_habilitations">Numeros Fiscal</label>
            <input type="number" id="lieu_habilitations" v-model="formData.numeros_fiscal" class="form-control">
          </div>
        </div>
        <div class="col-md-4">
          <div class="form-group">
            <label for="nature_travaux">Nombre de personnes: <span class="text-danger">*</span></label>
            <input required type="number" id="nature_travaux" v-model="formData.nombre_persone" class="form-control">
          </div>
        </div>
        <div class="col-md-4">
          <div class="form-group">
            <label for="superficie">Revenu fiscal <span class="text-danger">*</span></label>
           <input required type="number" id="superficie" v-model="formData.revenus_fiscal" class="form-control">
          </div>
        </div>
      </div>

      <h5 class="mb-3">Informations EDF</h5>
      <div class="row mb-3">
        <div class="col-md-4">
          <div class="form-group">
            <label for="lieu_habilitations">Numeros Contrat EDL</label>
            <input type="number" id="lieu_habilitations" v-model="formData.numeros_contrat_edl" class="form-control">
          </div>
        </div>
        <div class="col-md-4">
          <div class="form-group">
            <label for="nature_travaux">Nombre Contrat EDF<span class="text-danger"></span></label>
            <input  type="number" id="nature_travaux" v-model="formData.numeros_contrat_edf" class="form-control">
          </div>
        </div>
        <div class="col-md-4">
          <div class="form-group">
            <label for="superficie">Bénéficiaire <span class="text-danger"></span></label>
           <input  type="number" id="superficie" v-model="formData.beneficiaire" class="form-control">
          </div>
        </div>
      </div>
      <div class="row mb-3">
        <div class="col-md-4">
          <div class="form-group">
            <label for="lieu_habilitations">Observation</label>
            <textarea v-model="formData.observation" id=""  class="form-control"></textarea>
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
import Multiselect from '@suadelabs/vue3-multiselect';
import '@suadelabs/vue3-multiselect/dist/vue3-multiselect.css';
import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/forms/file-upload-with-preview.min.css';
import FileUploadWithPreview from 'file-upload-with-preview';
import { useMeta } from '@/composables/use-meta';
import { useRouter } from 'vue-router';
import { apiLogin, apiClient } from '@/config/api.config';
useMeta({ title: 'Ajouter Client' });
import { uploadFile } from '@/services/fileUploadService';



const router = useRouter();
const loading = ref(false); // Flag to indicate loading state
const options1 = ref(['Locataire', 'Proprietaire']);
const options2 = ref(['Maison individuelle', 'Appartement']);
const options3 = ref(['10-150L', '>150L','>200','>250','>300']);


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
  file:null,
  contact:'',
  blob:null,

  revenus_fiscal:'',
  numeros_fiscal:'',
  nombre_persone:'',
  numeros_tva:'',
  numeros_contrat_edf:'',
  numeros_contrat_edl:'',
  beneficiaire:'',
  observation:''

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

const handleFileUpload= async(event)=> {
    const uploadedFile = event.target.files[0];
    if (!uploadedFile) {
      return; // Handle empty selection (optional)
    }
    // Validate file size (optional)
    if (uploadedFile.size > 10485760) { // Assuming the size limit is in bytes
      console.error('File size exceeds limit!');
      return; // Handle large files (optional)
    }

    
    formData.value.file = uploadedFile;
    

    
}

const handleSubmit = async () => {
  console.log('data',formData.value);
  try {
    loading.value = true;
    // if(formData.value.file){
    //   formData.value.blob = await uploadFile(formData.value.file,'energie/photos/client');
    // }
    const response = await apiClient.post('/customer',formData.value,{
          headers: {
            'Content-Type': 'multipart/form-data', 
          },
        });
    loading.value = false;
    console.log('response',response)
    showMessage('Enregistrement du client réussi');
    router.push(`/user`);
  } catch (error) {
    console.error('Error creating user:', error);
    loading.value = false; // Set loading state to true on form submission

  }
};

</script>



<style scoped>
 .select2 .multiselect__option--highlight {
        background: #fff;
        color: #4361ee;
    }
    .select2 .multiselect__option--selected {
        background-color: rgba(27, 85, 226, 0.23921568627450981);
        color: #4361ee;
        font-weight: normal;
    }
    .select2 .multiselect__option--disabled {
        background: inherit !important;
    }
    .select2 .multiselect__tag {
        color: #000;
        background: #e4e4e4;
    }
    .select2 .multiselect__tag-icon:after {
        color: #000 !important;
    }
    .select2 .multiselect__tag-icon:focus,
    .select2 .multiselect__tag-icon:hover {
        background: inherit;
    }
</style>