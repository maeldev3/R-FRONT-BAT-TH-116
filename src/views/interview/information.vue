<template>
    <div>
        <div class="col-lg-12 col-12 layout-spacing">
            <div class="statbox panel box box-shadow">

                <div class="panel-body border-top-tab tabs">
                    <ul class="nav nav-tabs mb-3 mt-3" id="borderTop" role="tablist">
                        <li class="nav-item">
                            <a class="nav-link active" id="border-top-home-tab" data-bs-toggle="tab"
                                href="#border-top-home" role="tab" aria-controls="border-top-home" aria-selected="true">

                                Intervention</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" id="border-top-profile-tab" data-bs-toggle="tab"
                                href="#border-top-profile" role="tab" aria-controls="border-top-profile"
                                aria-selected="false">

                                Contact Intervention</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" id="border-top-contact-tab" data-bs-toggle="tab"
                                href="#border-top-contact" role="tab" aria-controls="border-top-contact"
                                aria-selected="false">


                                Note</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" id="border-top-setting-tab" data-bs-toggle="tab"
                                href="#border-top-setting" role="tab" aria-controls="border-top-setting"
                                aria-selected="false">
                                Fichiers jointes</a>
                        </li>
                    </ul>
                    <div class="tab-content" id="borderTopContent">
                        <div class="tab-pane fade show active" id="border-top-home" role="tabpanel"
                            aria-labelledby="border-top-home-tab">

                            <div class="mb-5 float-right">
                                <button type="button" class="btn btn-sm btn-info mr-2">Ajouter un document</button>
                                <button type="button" class="btn btn-sm btn-info mr-2">REOUVRIR</button>
                                <button type="button" class="btn btn-sm btn-info mr-2">ENVOYER EMAIL</button>
                                <button type="button" class="btn btn-sm btn-outline-danger">Supprimer</button>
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
                                                <quill-editor v-model="content1" :options="options1"
                                                    @blur="onEditorBlur($event)" @focus="onEditorFocus($event)"
                                                    @ready="onEditorReady($event)" @change="onEditorChange($event)">

                                                    <div id="toolbar" slot="toolbar">
                                                        <button type="button" data-bs-toggle="tooltip"
                                                            data-bs-placement="bottom" class="ql-bold"
                                                            title="Bold"></button>
                                                        <button type="button" data-bs-toggle="tooltip"
                                                            data-bs-placement="bottom" class="ql-underline"
                                                            title="Underline"></button>
                                                        <button type="button" data-bs-toggle="tooltip"
                                                            data-bs-placement="bottom" class="ql-italic"
                                                            title="Add italic text <cmd+i>"></button>
                                                        <button type="button" data-bs-toggle="tooltip"
                                                            data-bs-placement="bottom" class="ql-image"
                                                            title="Upload image"></button>
                                                        <button type="button" data-bs-toggle="tooltip"
                                                            data-bs-placement="bottom" class="ql-code-block"
                                                            title="Show code"></button>
                                                    </div>
                                                </quill-editor>
                                                <div class="d-flex float-right mt-2 mb-2">
                                                    <button class="btn btn-info mr-2">Valide</button>
                                                    <button class="btn btn-info mr-2">Signer</button>
                                                    <button class="btn btn-info mr-2">Anomalie</button>
                                                    <button class="btn btn-info mr-2">Terminer</button>
                                                    <button class="btn btn-info">Installer</button>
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
                                                                <img :src="cameras"
                                                                    alt="product" />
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

                            </div>


                            <div class="row layout-top-spacing">
                                <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                                    <div class="widget widget-top-selling-products">
                                        <div class="widget-heading">
                                            <h5>Fichier jointes</h5>
                                        </div>

                                        <div class="widget-content table-responsive">
                                            <div class="alert alert-light-dark alert-dismissible border-0" role="alert">
                                                Modèle de document Brasseur d'air <button type="button"
                                                    class="ml-5 btn btn-outline-dark">Generer</button>
                                            </div>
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



                        <div class="tab-pane fade" id="border-top-profile" role="tabpanel"
                            aria-labelledby="border-top-profile-tab">
                            <div class="media">
                                <img class="me-3" :src="perso" alt="Generic placeholder image" />
                                <div class="media-body">
                                    Cras sit amet nibh libero, in gravida nulla. Nulla vel metus scelerisque ante
                                    sollicitudin. Cras purus odio, vestibulum in vulputate at, tempus viverra
                                    turpis. Fusce condimentum nunc ac nisi vulputate fringilla. Donec lacinia congue
                                    felis in faucibus.
                                </div>
                            </div>
                        </div>
                        <div class="tab-pane fade" id="border-top-contact" role="tabpanel"
                            aria-labelledby="border-top-contact-tab">
                            <p class="dropcap dc-outline-primary">
                                Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor
                                incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis
                                nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute
                                irure dolor in reprehenderit in voluptate velit esse cillum dolore
                                eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa
                                qui officia deserunt mollit anim id est laborum.
                            </p>
                        </div>
                        <div class="tab-pane fade" id="border-top-setting" role="tabpanel"
                            aria-labelledby="border-top-setting-tab">
                            <blockquote class="blockquote">
                                Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor
                                incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis
                                nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo
                            </blockquote>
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
import { useRouter, useRoute } from 'vue-router';
import '@/assets/sass/widgets/widgets.scss';
import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/components/tabs-accordian/custom-tabs.scss';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Détail Information client intervention' });
import perso from '../../../public/assets/photos/profil/profile-32.jpeg';
import cameras from '../../../public/assets/photos/profil/product-camera.jpg';

// import Quill from 'quill'; 
import { quillEditor } from 'vue3-quill';
import 'vue3-quill/lib/vue3-quill.css';

const intervention = ref({});
const router = useRouter();
const route = useRoute();


onMounted(async () => {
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



const onEditorBlur = (quill) => {
    console.log('editor blur!', quill)
}
const onEditorFocus = (quill) => {
    console.log('editor focus!', quill)
}
const onEditorReady = (quill) => {
    console.log('editor ready!', quill)
}
const onEditorChange = ({ quill, html, text }) => {
    console.log('editor change!', quill, html, text)
    //state._content = html
}

const initTooltip = () => {
    setTimeout(() => {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        tooltipTriggerList.map((tooltipTriggerEl) => {
            return new window.bootstrap.Tooltip(tooltipTriggerEl);
        });
    });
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