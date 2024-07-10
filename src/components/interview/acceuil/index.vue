<template>
    <div>
        <div class="mb-5 float-right">
                                <button type="button" class="btn btn-sm btn-info mr-2">Ajouter un document</button>
                                <button type="button" class="btn btn-sm btn-info mr-2">REOUVRIR</button>
                                <button type="button" class="btn btn-sm btn-info mr-2">ENVOYER EMAIL</button>
                                <button type="button" class="btn btn-sm btn-outline-danger"
                                    @click="delete_intervention(intervention.id)">Supprimer</button>
                            </div>

                            <h4 class="mb-4">Détail Intervention</h4>

                            <div class="mb-4">
                                <p><strong>Motif:</strong> {{ intervention.motif }}</p>
                                <p><strong>Date début:</strong> {{ intervention.date_debut }}</p>
                                <p><strong>Date fin:</strong> {{ intervention.date_fin }}</p>
                                <p><strong>Quatité main d'oeuvre:</strong> {{ intervention.qtt_main_doeuvre }}</p>
                            </div>
                            <div class="row layout-top-spacing">
                                <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12">
                                    <div id="tooltip" class="row layout-spacing">
                                        <div class="statbox panel box box-shadow">
                                            <div class="panel-heading">
                                                <div class="row">
                                                    <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                                                        <h4>Description</h4>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="panel-body">
                                                <quill-editor v-model="motif" :options="options1">

                                                </quill-editor>
                                                <div 
                                                    class="d-flex float-right mt-2 mb-2">
                                                    <!-- <button
                                                        v-if="intervention.status === 'Facture en cours' && intervention.status !== 'Installer' && intervention.status !== 'Valider'"
                                                        class="btn btn-info mr-2"
                                                        @click="status('Planifier')">Planifier</button>
                                                    <button class="btn btn-info mr-2"
                                                        @click="status('Installer')">Installer</button>
                                                    <button
                                                        v-if="intervention.status !== 'Anomalie' && intervention.status !== 'Facture en cours' && intervention.status !== 'Planifier'"
                                                        class="btn btn-info mr-2"
                                                        @click="closeIntervation(intervention.id)">Terminer</button>
                                                    <button
                                                        v-if="intervention.status !== 'Facture en cours' && intervention.status !== 'Planifier'"
                                                        class="btn btn-info mr-2"
                                                        @click="status('Anomalie')">Anomalie</button> -->

                                                        <button type="button" v-if="intervention.status === 'Brouillon'" class="btn btn-sm btn-dark" @click="changeStatus(intervention.id,'Installer')">Installer</button>
                      
                                                        <button type="button" v-if="intervention.status==='Installer'" class="btn btn-sm btn-dark" @click="closeIntervation(intervention.id)">Valider</button>

                                                        <button type="button" v-if="intervention.status==='Valider'" class="btn btn-sm btn-dark" @click="facture(intervention.id,'Facture en cours')">
                                                            Factures en cours
                                                        </button>

                                                        

                                                        <router-link type="button" :to="`attestation/add/${intervention.id}`" v-if="intervention.status==='Facture en cours'" class="btn btn-sm btn-dark">
                                                            Facturé
                                                        </router-link>

                                                        <button type="button" v-if="intervention.status==='Facture'" class="btn btn-sm btn-dark" @click="signer(intervention.id,'Signer')">
                                                            Signé
                                                        </button>


                                                        <span class="badge badge-success" v-if="intervention.status==='Signer'" >Signé</span>
                                                        <span class="badge badge-danger" v-if="intervention.status==='Annuler'" >Annuler</span>
                                                        <span class="badge badge-warning" v-if="intervention.status==='Anomalies'" >anomalies</span>

                                                        <button type="button" v-if="intervention.status==='Signer'" class="badge" @click="changeStatus(intervention.id,'Signer')">
                                                        </button>

                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                </div>

                                <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                                    <div class="widget widget-top-selling-products">
                                        <div class="widget-heading">
                                            <h5>Objet liés</h5>
                                        </div>

                                        <div class="widget-content table-responsive">
                                            <table class="table">

                                                <tbody>
                                                    <tr>
                                                        <td>
                                                            <div class="td-content d-flex">
                                                                <img :src="cameras" alt="product" />
                                                                <div class="align-self-center">
                                                                    <p class="prd-name">Facture</p>
                                                                    <p class="prd-category text-primary">Client</p>
                                                                </div>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content"><span
                                                                    class="pricing">FAC9045-04930</span></div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content"><span
                                                                    class="discount-pricing">22903</span></div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content">20/03/2010</div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content">
                                                                <a href="javascript:void(0);"
                                                                    class="text-secondary"><svg
                                                                        xmlns="http://www.w3.org/2000/svg" width="24"
                                                                        height="24" viewBox="0 0 24 24" fill="none"
                                                                        stroke="currentColor" stroke-width="2"
                                                                        stroke-linecap="round" stroke-linejoin="round"
                                                                        class="feather feather-chevrons-right">
                                                                        <polyline points="13 17 18 12 13 7"></polyline>
                                                                        <polyline points="6 17 11 12 6 7"></polyline>
                                                                    </svg>
                                                                    Referral</a>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>


                                <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                                    <div class="widget widget-top-selling-products">
                                        <div class="widget-heading">
                                            <h5>Fichier jointes</h5>
                                        </div>

                                        <div class="widget-content table-responsive">
                                            <!-- <h5>    Modèle de document Brasseur d'air </h5> -->
                                            <table class="table">
                                                <tbody>
                                                    <tr>
                                                        <td>
                                                            <div class="td-content d-flex">

                                                                <div class="align-self-center">
                                                                    <p class="prd-name">Image</p>
                                                                    <p class="prd-category text-primary">Client</p>
                                                                </div>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content"><span class="pricing">loupe</span>
                                                            </div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content"><span
                                                                    class="discount-pricing">50k</span></div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content">09/12/2024</div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content">
                                                                <a href="javascript:void(0);" class="text-danger">
                                                                    <svg xmlns="http://www.w3.org/2000/svg" width="24"
                                                                        height="24" viewBox="0 0 24 24" fill="none"
                                                                        stroke="currentColor" stroke-width="1.5"
                                                                        stroke-linecap="round" stroke-linejoin="round"
                                                                        class="feather feather-trash">
                                                                        <polyline points="3 6 5 6 21 6"></polyline>
                                                                        <path
                                                                            d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                                                        </path>
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </td>
                                                    </tr>

                                                </tbody>
                                            </table>
                                        </div>




                                    </div>
                                </div>

                                <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                                    <div class="widget widget-recent-orders">
                                        <div class="widget-heading">
                                            <h5>Les 10 derniers évènements liés</h5>
                                        </div>
                                        <div class="widget-content table-responsive">
                                            <table class="table">
                                                <thead>
                                                    <tr>
                                                        <th>
                                                            <div class="th-content">Ref</div>
                                                        </th>
                                                        <th>
                                                            <div class="th-content">Par</div>
                                                        </th>
                                                        <th>
                                                            <div class="th-content">Type</div>
                                                        </th>
                                                        <th>
                                                            <div class="th-content th-heading">Tiers</div>
                                                        </th>
                                                        <th>
                                                            <div class="th-content">Date</div>
                                                        </th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td>
                                                            <div class="td-content">PR0945-8390</div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content text-primary">Headphone</div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content">Standart</div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content"><span>type</span></div>
                                                        </td>
                                                        <td>
                                                            <div class="td-content"><span
                                                                    class="badge badge-success">20/09/2023</span></div>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>


                            </div>
    </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { apiClient } from "@/config/api.config";
import { useRouter, useRoute } from 'vue-router';
import '@/assets/sass/widgets/widgets.scss';
import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/components/tabs-accordian/custom-tabs.scss';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Détail Information client intervention' });
import perso from '../../../../public/assets/photos/profil/profile-32.jpeg';
import cameras from '../../../../public/assets/photos/profil/product-camera.jpg';
import masonry from '../../../../public/assets/photos/profil/masonry-blog-style-3.jpeg';
import Swal from 'sweetalert2'; 
import { confirm,confirmstatus,showMessage } from '@/services/swal';

// import Quill from 'quill'; 
import { quillEditor } from 'vue3-quill';
import 'vue3-quill/lib/vue3-quill.css';

const intervention = ref({});
const router = useRouter();
const route = useRoute();
const intervention_id = ref({});
const motif = ref('');




onMounted(async () => {
    intervention_id.value = route.params.id;
    console.log('route.params.id',route.params.id);
    initTooltip();
    const response = await apiClient.get(`/interventions/${route.params.id}`);
    console.log('response', response.data);
    intervention.value = response.data;
});

const options1 = ref({
    modules: {
        //toolbar: [[{ header: [1, 2, false] }], ['bold', 'italic', 'underline'], ['image', 'code-block']],
        toolbar: [
            ['bold', 'italic', 'underline', 'strike'],
            ['blockquote', 'code-block'],
            [{ header: 1 }, { header: 2 }],
            [{ list: 'ordered' }, { list: 'bullet' }],
            [{ script: 'sub' }, { script: 'super' }],
            [{ indent: '-1' }, { indent: '+1' }],
            [{ direction: 'rtl' }],
            [{ size: ['small', false, 'large', 'huge'] }],
            [{ header: [1, 2, 3, 4, 5, 6, false] }],
            [{ color: [] }, { background: [] }],
            [{ font: [] }],
            [{ align: [] }],
            ['clean'],
            ['link', 'image', 'video']
        ]
    },
});



const content1 = ref(`
<h1>This is a heading text...</h1>
                                        <br/>
                                        <p> Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla dui arcu, pellentesque id mattis sed, mattis semper erat. Etiam commodo arcu a mollis consequat. Curabitur pretium auctor tortor, bibendum placerat elit feugiat et. Ut ac turpis nec dui ullamcorper ornare. Vestibulum finibus quis magna at accumsan. Praesent a purus vitae tortor fringilla tempus vel non purus. Suspendisse eleifend nibh porta dolor ullamcorper laoreet. Ut sit amet ipsum vitae lectus pharetra tincidunt. In ipsum quam, iaculis at erat ut, fermentum efficitur ipsum. Nunc odio diam, fringilla in auctor et, scelerisque at lorem. Sed convallis tempor dolor eu dictum. Cras ornare ornare imperdiet. Pellentesque sagittis lacus non libero fringilla faucibus. Aenean ullamcorper enim et metus vestibulum, eu aliquam nunc placerat. Praesent fringilla dolor sit amet leo pulvinar semper. </p>
                                        <br/>
                                        <p> Curabitur vel tincidunt dui. Duis vestibulum eget velit sit amet aliquet. Curabitur vitae cursus ex. Aliquam pulvinar vulputate ullamcorper. Maecenas luctus in eros et aliquet. Cras auctor luctus nisl a consectetur. Morbi hendrerit nisi nunc, quis egestas nibh consectetur nec. Aliquam vel lorem enim. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Nunc placerat, enim quis varius luctus, enim arcu tincidunt purus, in vulputate tortor mi a tortor. Praesent porta ornare fermentum. Praesent sed ligula at ante tempor posuere a at lorem. </p>
                                        <br/>
                                        <p> Aliquam diam felis, vehicula ut ipsum eu, consectetur tincidunt ipsum. Vestibulum sed metus ac nisi tincidunt mollis sed non urna. Vivamus lacinia ullamcorper interdum. Sed sed erat vel leo venenatis pretium. Sed aliquet sem nunc, ut iaculis dolor consectetur et. Vivamus ligula sapien, maximus nec pellentesque ut, imperdiet at libero. Vivamus semper nulla lectus, id dapibus nulla convallis id. Quisque elementum lectus ac dui gravida, ut molestie nunc convallis. Pellentesque et odio non dolor convallis commodo sit amet a ante. </p>
`);



const initTooltip = () => {
    setTimeout(() => {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        tooltipTriggerList.map((tooltipTriggerEl) => {
            return new window.bootstrap.Tooltip(tooltipTriggerEl);
        });
    });
};


const changeStatus= async(id,status)=>{
    const confirmed = await confirmstatus(status);
    if (confirmed) {
      let form = {
        status: status,
        intervention_id: id,
    }
    const response = await apiClient.post('interventions/changestatus', form);
    console.log('response', response);
    
            if (response.status === 200) {
            // Check if intervention.value is an object
            if (typeof intervention.value === 'object' && intervention.value !== null) {
                // Check if the intervention with the given ID exists
                if (intervention.value.hasOwnProperty(id)) {
                    if (response.data && response.data.status) {
                        intervention.value[id].status = response.data.status;
                    }
                } else {
                    console.warn(`Intervention with ID ${id} not found.`);
                }
            } else {
                console.error('intervention.value is not an object.');
            }
        } else {
            console.error('API request failed with status:', response.status);
        }

    showMessage(`Le statut de l\'intervention a été modifié en ${status} avec succès`, 'success');
    }
    
    
} 

const facture = async(id,status)=>{
  const confirmed = await confirmstatus(status);
    if (confirmed) {
      let form = {
        status: status,
        id: id,
    }
    const response = await apiClient.post('interventions/facture', form);
    console.log('response', response);
    
    if (typeof intervention.value === 'object' && intervention.value !== null) {
                // Check if the intervention with the given ID exists
                if (intervention.value.hasOwnProperty(id)) {
                    if (response.data && response.data.status) {
                        intervention.value[id].status = response.data.status;
                    }
                } else {
                    console.warn(`Intervention with ID ${id} not found.`);
                }
            } else {
                console.error('intervention.value is not an object.');
            }
    showMessage(`Le statut de l\'intervention a été modifié en ${status} avec succès`, 'success');
    
    }
}

const signer = async(id,status)=>{
  const confirmed = await confirmstatus(status);
    if (confirmed) {
      let form = {
        status: status,
        id: id,
    }
    const response = await apiClient.post('interventions/signer', form);
    console.log('response', response);
    
    if (response.status === 200) {
    const updatedInterventionIndex = intervention.value.findIndex(intervention => intervention.id === id);

    if (updatedInterventionIndex !== -1) {
        if (response.data && response.data.status) {
        intervention.value[updatedInterventionIndex].status = response.data.status;
        }
    } else {
        console.warn(`Intervention with ID ${id} not found.`);
    }
    } else {
    console.error('API request failed with status:', response.status);
    }
    
  
    showMessage(`Le statut de l\'intervention a été modifié en ${status} avec succès`, 'success');
    }

    
}

const closeIntervation = async (id) => {
  const confirmation = await Swal.fire({
    title: 'Valider l\'intervention ?', // Clear and concise title
    text: "Êtes-vous sûr(e) de vouloir valider cette intervention ? Cette action est irréversible.", // Informative and action-oriented text
    icon: 'warning',
    showCancelButton: true,
    confirmButtonColor: '#3085d6', 
    cancelButtonColor: '#d33',     
    confirmButtonText: 'Oui, fermer', 
    cancelButtonText: 'Annuler',
  });

  if (!confirmation.isConfirmed) {
    return; // User canceled confirmation
  }

  try {
      let form_valider = {id:id,motif:''}
    const responseCloseIntervention = await apiClient.post(`/interventions/valider`,form_valider);
    console.log('responseCloseIntervention:', responseCloseIntervention);

    if (responseCloseIntervention.status === 200) {
            // Check if intervention.value is an object
            if (typeof intervention.value === 'object' && intervention.value !== null) {
                // Check if the intervention with the given ID exists
                if (intervention.value.hasOwnProperty(id)) {
                    if (response.data && response.data.status) {
                        intervention.value[id].status = response.data.status;
                    }
                } else {
                    console.warn(`Intervention with ID ${id} not found.`);
                }
            } else {
                console.error('intervention.value is not an object.');
            }
       
      Swal.fire({
        position: 'top-end',
        icon: 'success',
        title: 'Intervention Terminée avec succès !',
        showConfirmButton: false,
        timer: 1500 // Auto-close after 1.5 seconds
      });
    } else {
      // Handle non-200 status codes (e.g., display an error message)
      Swal.fire({
        icon: 'error',
        title: 'Erreur lors de la fermeture de l\'intervention',
        text: `Une erreur est survenue (statut : ${responseFermetureIntervention.status})`,
        showConfirmButton: true
      });
    }
  } catch (error) {
    console.error('Error closing intervention:', error);
    // Handle errors during API call (e.g., network errors)
    Swal.fire({
      icon: 'error',
      title: 'Erreur lors de la fermeture de l\'intervention',
      text: 'Une erreur inattendue est survenue. Veuillez réessayer plus tard.',
      showConfirmButton: true
    });
  }
};




const delete_intervention = async (item) => {
    const confirmed = await confirm();
    if (confirmed) {
        items.value = items.value.filter((d) => d.id !== item);
        await apiClient.delete(`/interventions/${item}`);
        showMessage('Intervention a été bien supprimé.', 'success');
    }
};



</script>

<style>
.ql-toolbar.ql-snow .ql-picker-label {
    border: 1px solid transparent;
    color: #4361ee;
}

.ql-snow .ql-stroke {
    fill: none;
    stroke: #4361ee;
    stroke-linecap: round;
    stroke-linejoin: round;
    stroke-width: 2;
}

.ql-snow .ql-fill,
.ql-snow .ql-stroke.ql-fill {
    fill: #4361ee;
}

.ql-toolbar.ql-snow {
    border: 1px solid #bfc9d4;
    box-sizing: border-box;
    font-family: 'Helvetica Neue', 'Helvetica', 'Arial', sans-serif;
    padding: 8px;
    border-radius: 6px;
}

.ql-container.ql-snow {
    border-top: 0px;
    margin-top: 10px;
    padding: 13px 0;
    border: 1px solid #bfc9d4 !important;
    border-radius: 6px;
}
</style>