<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader dual-loader mx-auto"></div>
        </div>
        <div v-else>
 <!-- <h4 class="mb-4">Détail Intervention</h4>
            <label for="file-upload" class="custom-file-upload">
    Open PDF
    </label>
    <input id="file-upload" type="file" @change="openDocument" class="btn" />
    <PSPDFKitContainer :pdfFile="pdfFile" @loaded="handleLoaded" /> -->


            <!-- <div class="row mb-4">
                <div class="col-md-3">
                    <div v-if="intervention?.customer?.images && intervention?.customer?.images.length > 0">
                        <img :src="intervention?.customer?.images[0].url" alt="" width="250" />
                    </div>
                    <div v-else>
                        <img :src="avatar" alt="" width="280" height="190" />
                    </div>
                </div>
                <div class="col-md-6">
                    <p>{{ intervention.customer ? intervention.customer.name + ' ' + intervention.customer.firstname : '' }}
                    </p>
                    <p>{{ intervention.customer ? intervention.customer.email : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.profession : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.address : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.type_logement : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.lieu_habilitations : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.superficie + ' ' +
                        intervention.customer.type_logement:'' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.numeros_contrat_edl : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.numeros_contrat_edf : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.numeros_contrat_edf : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.observation : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.contact : '' }}</p>
                    <p>{{ intervention.customer ? intervention.customer.date_heure_intervation : '' }}</p>
                </div>
            </div>

           

            <div class="mb-5 float-right">
                <button id="btn-add-contact" @click="add_piece" type="button" class="btn btn-sm btn-info mr-2">Ajouter
                    un
                    document</button>
                <button id="btn-add-signature" @click="add_signature" type="button"
                    class="btn btn-sm btn-info mr-2">Signature electronique</button>

                <button type="button" class="btn btn-sm btn-info mr-2">REOUVRIR</button>
                <button type="button" @click="send_mail" class="btn btn-sm btn-info mr-2">ENVOYER EMAIL</button>
                <button type="button" class="btn btn-sm btn-outline-danger"
                    @click="delete_intervention(intervention.id)">Supprimer</button>
            </div>
            <div class="mb-4">
                <p><strong>Motif:</strong> {{ intervention.motif }}</p>
                <p><strong>Date début:</strong> {{ intervention.date_debut }}</p>
                <p><strong>Date fin:</strong> {{ intervention.date_fin }}</p>
                <p><strong>Quatité main d'oeuvre:</strong> {{ intervention.qtt_main_doeuvre }}</p>
            </div> -->

            <div class="intervention-details row mb-4">
  <div class="col-md-3 customer-image">
    <template v-if="intervention?.customer?.images && intervention?.customer?.images.length > 0">
      <img :src="intervention?.customer?.images[0].url" alt="Customer Image" width="250" />
    </template>
    <template v-else>
      <img :src="avatar" alt="Default Customer Image" width="280" />
    </template>
  </div>
  <div class="col-md-5 customer-info">
    <h2>{{ intervention.customer ? intervention.customer.name + ' ' + intervention.customer.firstname : '' }}</h2>
    <ul>
      <li v-if="intervention.customer?.email">Email: {{ intervention.customer.email }}</li>
      <li v-if="intervention.customer?.profession">Profession: {{ intervention.customer.profession }}</li>
      <li v-if="intervention.customer?.address">Address: {{ intervention.customer.address }}</li>
      <li v-if="intervention.customer?.type_logement">Logement: {{ intervention.customer.type_logement }} {{ intervention.customer?.superficie ? ' (' + intervention.customer.superficie + ')' : '' }}</li>
      <li v-if="intervention.customer?.lieu_habilitations">Lieu d'Habitations: {{ intervention.customer.lieu_habilitations }}</li>
      <li v-if="intervention.customer?.numeros_contrat_edl">Contrat EDL: {{ intervention.customer.numeros_contrat_edl }}</li>
      <li v-if="intervention.customer?.numeros_contrat_edf">Contrat EDF: {{ intervention.customer.numeros_contrat_edf }}</li>
      <li v-if="intervention.customer?.observation">Observation: {{ intervention.customer.observation }}</li>
      <li v-if="intervention.customer?.contact">Contact: {{ intervention.customer.contact }}</li>
      <li v-if="intervention.customer?.date_heure_intervation">Date et Heure d'Intervention: {{ intervention.customer.date_heure_intervation }}</li>
    </ul>
  </div>
  <div class="col-md-4 intervention-actions float-right">
        <button id="btn-add-contact" @click="add_piece" type="button" class="btn btn-sm btn-info mr-2 mb-2">Ajouter un document</button>

        <button id="btn-add-signature"  v-if="intervention.status==='Facture'" @click="add_signature" type="button" class="btn btn-sm btn-info mr-2 mb-2">Signature electronique</button>

        <button type="button" @click="reOuvrir" class="btn btn-sm btn-info mr-2 mb-2">REOUVRIR</button>
        <button type="button" @click="send_mail" class="btn btn-sm btn-info mb-2 mr-2">ENVOYER EMAIL</button>
        
         <button type="button" v-if="intervention.status === 'Brouillon'" class="btn btn-sm btn-dark mb-2 mr-2 " @click="changeStatus(intervention.id,'Installer')">Installer</button>
                      
                      <button type="button" v-if="intervention.status==='Installer'" class="mb-2 mr-2 btn btn-sm btn-dark" @click="closeIntervation(intervention.id)">Valider</button>

                      <button type="button" v-if="intervention.status==='Valider'" class="mb-2 mr-2 btn btn-sm btn-dark" @click="facture(intervention.id,'Facture en cours')">
                        Factures en cours
                      </button>


                      <router-link  :to="`/attestation/add/${intervention.id}`" v-if="intervention.status==='Facture en cours'" class="mb-2 mr-2 btn btn-sm btn-dark">

                        Facturé
                      </router-link>

                      


                      <span class="badge badge-success mb-2 mr-2" v-if="intervention.status==='Signer'" >Signé</span>
                      <span class="badge badge-danger mb-2 mr-2" v-if="intervention.status==='Annuler'" >Annuler</span>
                      <span class="badge badge-warning mb-2 mr-2" v-if="intervention.status==='Anomalies'" >anomalies</span>

                      <button type="button" v-if="intervention.status==='Signer'" class=" mb-2 mr-2badge" @click="changeStatus(intervention.id,'Signer')">
                        
                      </button>

        <button type="button" class="btn btn-sm btn-outline-danger mb-2 mr-2" @click="delete_intervention(intervention.id)">Supprimer</button>


    </div>    
</div>

<div class="intervention-summary mb-4">
  <h6>Intervention Details</h6>
  <ul>
    <li v-if="intervention.motif">Motif: {{ intervention.motif }}</li>
    <li v-if="intervention.date_debut">Date Début: {{ intervention.date_debut }}</li>
    <li v-if="intervention.date_fin">Date Fin: {{ intervention.date_fin }}</li>
    <li v-if="intervention.cumac">Cumac: {{ intervention.cumac }}</li>
    <li v-if="intervention.qtt_total">Quantité total : {{ intervention.qtt_total }}</li>
    <li v-if="intervention.qtt_main_doeuvre">Quantité main d'oeuvre: {{ intervention.qtt_main_doeuvre }}</li>
    <li v-if="intervention.cout_materiel">Coût materiel: {{ intervention.cout_materiel }}</li>
  </ul>
</div>

            <div class="row ">
                <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                    <div class="widget widget-recent-orders">
                            <div class="widget-heading">
                            <h6>Description</h6>
                     </div>
                    <div class="panel-body">
                                <quill-editor v-model="motif" :options="options1">
                                </quill-editor>
                            </div>
                    </div>
                    
                </div>

                <div v-if="intervention.customer && intervention.customer.images.length > 0"
                    class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                    <div class="widget widget-top-selling-products">
                        <div class="widget-heading">
                            <h6>Objet liés</h6>
                        </div>

                        <div class="widget-content table-responsive">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>
                                            <div class="th-content">Image</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Taille</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Type</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Date</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Action</div>
                                        </th>
                                    </tr>
                                </thead>

                                <tbody>
                                    <tr v-for="image in intervention.customer.images" :key="image.id">
                                        <td>

                                            <a :href="image.url" target="_blank" rel="noopener noreferrer">
                                                <div class="td-content d-flex">
                                                    <img :src="image.url" alt="product" />
                                                    <div class="align-self-center">
                                                        <p class="prd-category text-primary"></p>
                                                    </div>
                                                </div>
                                            </a>
                                        </td>
                                        <td>
                                            <div class="td-content"><span class="pricing">{{ image.size }}k</span></div>
                                        </td>
                                        <td>
                                            <div class="td-content"><span class="discount-pricing">{{ image.mime_type
                                                    }}</span></div>
                                        </td>
                                        <td>
                                            <div class="td-content">{{ image.updated_at }}</div>
                                        </td>
                                        <td>
                                            <div class="td-content">
                                                <a href="javascript:void(0);" class="text-danger">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                        viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="1.5" stroke-linecap="round"
                                                        stroke-linejoin="round" class="feather feather-trash">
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

                <div v-if="intervention.customer && intervention.customer.documents.length > 0"
                    class="col-xl-6 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing">
                    <div class="widget widget-top-selling-products">
                        <div class="widget-heading">
                            <h6>Fichier jointes</h6>
                        </div>

                        <div class="widget-content table-responsive">
                            <!-- <h5>    Modèle de document Brasseur d'air </h5> -->
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>
                                            <div class="th-content">Fichier</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Taille</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Type</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Date</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Action</div>
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr v-for="document in intervention.customer.documents" :key="document.id">
                                        <td>
                                            <a :href="document.url" target="_blank" rel="noopener noreferrer">
                                                <div class="td-content d-flex">

                                                    <div class="align-self-center">
                                                        <p class="prd-name">{{ document.filename }}</p>
                                                        <p class="prd-category text-primary"></p>
                                                    </div>
                                                </div>
                                            </a>
                                        </td>
                                        <td>
                                            <div class="td-content"><span class="pricing">{{ document.mime_type
                                                    }}</span>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="td-content"><span class="discount-pricing">{{ document.size
                                                    }}k</span></div>
                                        </td>
                                        <td>
                                            <div class="td-content">{{ document.created_at }}</div>
                                        </td>
                                        <td>
                                            <div class="td-content">
                                                <a href="javascript:void(0);" class="text-danger">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                        viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="1.5" stroke-linecap="round"
                                                        stroke-linejoin="round" class="feather feather-trash">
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

                <!--  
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
                                            <div class="td-content"><span class="badge badge-success">20/09/2023</span>
                                            </div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                --->
            </div>

            <div id="addPieceModal" class="modal fade" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-md modal-dialog-centered">
                    <div class="modal-content mailbox-popup">
                        <div class="modal-header">
                            <h5 class="modal-title">Ajouter Document</h5>
                            <button type="button" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close"
                                class="btn-close"></button>
                        </div>
                        <form @submit.prevent="savePiece()" class="task-form">

                            <div class="modal-body">
                                <div class="add-contact-box">
                                    <div class="add-contact-content">
                                        <form id="addContactModalTitle">
                                            <div class="d-flex justify-content-center mb-4">
                                                <div class="upload pe-md-4">
                                                    <input ref="fl_profile" type="file" class="d-none" accept="image/*"
                                                        @change="filesPhotos" />

                                                    <img :src="selected_file ? selected_file : avatar" alt="profile"
                                                        class="profile-preview" @click="$refs.fl_profile.click()" />
                                                    <p class="mt-2">Telecharge image</p>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="form-group mb-4">
                                                        <label>Titre</label>
                                                        <input type="text" v-model="form.title" class="form-control"
                                                            placeholder="Titre" />
                                                    </div>
                                                </div>

                                                <div class="col-md-6">
                                                    <div class="form-group mb-4">
                                                        <label>Contenu</label>
                                                        <input type="text" v-model="form.content" class="form-control"
                                                            placeholder="contenu" />
                                                    </div>
                                                </div>

                                            </div>

                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="form-group mb-4">
                                                        <label>Fichier</label>
                                                        <!-- <input type="file"  @change="change_piece" class="form-control" placeholder="Nom" /> -->
                                                        <div class="d-flex">
                                                            <input type="file" @change="change_piece"
                                                                accept=".zip,.pdf,.xls,.xlsx,.txt.doc,.docx"
                                                                class="form-control-file" />
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>


                                        </form>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn btn-default" @click="clearForm" data-dismiss="modal"
                                    data-bs-dismiss="modal"><i class="flaticon-cancel-12"></i>Annuler</button>
                                <button type="submit" class="btn btn-primary" :disabled="btndocument">
                                    <span v-if="!btndocument">Ajouter</span>
                                    <span v-else>
                                        <span class="spinner-border spinner-border-sm mr-2" role="status"
                                            aria-hidden="true"></span>
                                        Envoi en Cours...
                                    </span>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <div id="composeMailModal" class="modal fade" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-md modal-dialog-centered">
                    <div class="modal-content mailbox-popup">
                        <div class="modal-header">
                            <h5 class="modal-title">Message</h5>
                            <button type="button" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close"
                                class="btn-close"></button>
                        </div>
                        <div class="modal-body">
                            <div class="compose-box">
                                <div class="compose-content">
                                    <form>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="d-flex mb-4 mail-form">
                                                    <select v-model="params.from" class="form-select">
                                                        <option value="maeldev3@mail.com" selected>Info
                                                            &lt;maelrbm3@gmail.com&gt;</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="d-flex mb-4 mail-to">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                        viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                                                        class="feather feather-user">
                                                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                                        <circle cx="12" cy="7" r="4"></circle>
                                                    </svg>
                                                    <div class="flex-1">
                                                        <input v-model="params.to" type="email" class="form-control"
                                                            placeholder="To" />
                                                        <span class="validation-text"></span>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col-md-6">
                                                <div class="d-flex mb-4 mail-cc">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                        viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                                                        class="feather feather-list">
                                                        <line x1="8" y1="6" x2="21" y2="6"></line>
                                                        <line x1="8" y1="12" x2="21" y2="12"></line>
                                                        <line x1="8" y1="18" x2="21" y2="18"></line>
                                                        <line x1="3" y1="6" x2="3" y2="6"></line>
                                                        <line x1="3" y1="12" x2="3" y2="12"></line>
                                                        <line x1="3" y1="18" x2="3" y2="18"></line>
                                                    </svg>
                                                    <div class="flex-1">
                                                        <input type="text" v-model="params.cc" class="form-control"
                                                            placeholder="Cc" />
                                                        <span class="validation-text"></span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="d-flex mb-4 mail-subject">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                                stroke-linecap="round" stroke-linejoin="round"
                                                class="feather feather-mail">
                                                <path
                                                    d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                                                </path>
                                                <polyline points="22,6 12,13 2,6"></polyline>
                                            </svg>
                                            <div class="w-100">
                                                <input type="text" v-model="params.title" class="form-control"
                                                    placeholder="Subject" />
                                                <span class="validation-text"></span>
                                            </div>
                                        </div>

                                        <div class="d-flex">
                                            <input type="file" @change="fileEmail" multiple="multiple"
                                                accept="image/*,.zip,.pdf,.xls,.xlsx,.txt.doc,.docx"
                                                class="form-control-file" />
                                        </div>

                                        
                                        
                                        <quill-editor ref="editor" v-model:value="params.description"
                                            :options="editor_options" style="min-height: 200px"
                                            @ready="quillEditorReady($event)"></quill-editor>
                                        

                                    </form>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-default" data-dismiss="modal" data-bs-dismiss="modal"
                                aria-label="Close">Annuler</button>

                            <button type="button" class="btn btn-primary" @click="save_mail('send')"
                                :disabled="btnemail">
                                <span v-if="!btnemail">Envoyer</span>
                                <span v-else>
                                    <span class="spinner-border spinner-border-sm mr-2" role="status"
                                        aria-hidden="true"></span>
                                    Envoi en Cours...
                                </span>
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div id="addSignatureModal" class="modal fade" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-md modal-dialog-centered">
                    <div class="modal-content mailbox-popup">
                        <div class="modal-header">
                            <h5 class="modal-title">Faire signer le devis</h5>
                            <button type="button" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close"
                                class="btn-close"></button>
                        </div>
                        <form @submit.prevent="sendEmailSignature()" class="task-form">

                            <div class="modal-body">
                                <div class="add-contact-box">
                                    <div class="add-contact-content">
                                        <form id="addContactModalTitle">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="d-flex mb-4 mail-form">
                                                        <select class="form-select">
                                                            <option v-for="document in filteredDocuments"
                                                                :key="document.id" :value="document.url">
                                                                {{ document.filename }}
                                                            </option>
                                                        </select>
                                                    </div>
                                                </div>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn btn-default" data-dismiss="modal"
                                    data-bs-dismiss="modal"><i class="flaticon-cancel-12"></i>Annuler</button>
                                <button type="submit" class="btn btn-primary" :disabled="btnsendsignature">
                                    <span v-if="!btnsendsignature">Envoyer</span>
                                    <span v-else>
                                        <span class="spinner-border spinner-border-sm mr-2" role="status"
                                            aria-hidden="true"></span>
                                        Envoi en Cours...
                                    </span>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <div id="reouvrirModal" class="modal fade" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-md modal-dialog-centered">
                    <div class="modal-content mailbox-popup">
                        <div class="modal-header">
                            <h5 class="modal-title">Modifier Information</h5>
                            <button type="button" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close"
                                class="btn-close"></button>
                        </div>
                        <form @submit.prevent="updatedClient()" class="task-form">

                            <div class="modal-body">
                                <div class="add-contact-box">
                                    <div class="add-contact-content">
                                        <form id="addContactModalTitle">
                                            <div class="row">
                                                <div class="col-md-4">
                                                     <div class="form-group">
                                                       <label>Tva</label>
                                                       <input type="number" class="form-control" placeholder="Tva"/>
                                                     </div>
                                                 </div>
                                                 <div class="col-md-4">
                                                     <div class="form-group">
                                                       <label>Revenu fiscal</label>
                                                       <input type="number" class="form-control"  placeholder="Revenu fiscal"/>
                                                     </div>
                                                     </div>
                                                <div class="col-md-4">
                                                 <div class="form-group">
                                                   <label>Bénéficiaire</label>
                                                   <input type="number" class="form-control"  placeholder="Bénéficiaire"/>
                                                 </div>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-md-4">
                                                     <div class="form-group">
                                                       <label>Contrat edl</label>
                                                       <input type="number" class="form-control" placeholder="Numeros contrat edl"/>
                                                     </div>
                                                 </div>
                                                 <div class="col-md-4">
                                                     <div class="form-group">
                                                       <label>Contrat edf</label>
                                                       <input type="number" class="form-control"  placeholder="Nombre Contrat EDF"/>
                                                     </div>
                                                     </div>
                                                <div class="col-md-4">
                                                 <div class="form-group">
                                                   <label>Nbre personnes</label>
                                                   <input type="number" class="form-control"  placeholder="Nbre personne"/>
                                                 </div>
                                                </div>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn btn-default" data-dismiss="modal"
                                    data-bs-dismiss="modal"><i class="flaticon-cancel-12"></i>Annuler</button>
                                <button type="submit" class="btn btn-primary" :disabled="btnsendsignature">
                                    <span v-if="!btnsendsignature">Modifier</span>
                                    <span v-else>
                                        <span class="spinner-border spinner-border-sm mr-2" role="status"
                                            aria-hidden="true"></span>
                                        Envoi en Cours...
                                    </span>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

        </div>
    </div>
</template>

<script setup>
import { ref, onMounted, computed, watch } from 'vue';

import { apiClient } from "@/config/api.config";
import { useRouter, useRoute } from 'vue-router';
import '@/assets/sass/widgets/widgets.scss';
import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/components/tabs-accordian/custom-tabs.scss';import Quill from 'quill';
import { quillEditor } from 'vue3-quill';
import 'vue3-quill/lib/vue3-quill.css';
import '@/assets/sass/apps/mailbox.scss';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Détail Information client intervention' });
import perso from '../../../../public/assets/photos/profil/profile-32.jpeg';
import cameras from '../../../../public/assets/photos/profil/product-camera.jpg';
import avatar from '../../../../public/assets/photos/profil/file-preview.png';
import masonry from '../../../../public/assets/photos/profil/masonry-blog-style-3.jpeg';
import Swal from 'sweetalert2';
import { confirm, confirmstatus, showMessage } from '@/services/swal';
import { uploadFile } from '@/services/fileUploadService';
import PSPDFKitContainer from "@/components/PSPDFKitContainer.vue";
const btndocument = ref(false);




const intervention = ref({});
const router = useRouter();
const route = useRoute();
const intervention_id = ref({});
const motif = ref('');
let addPieceModal = ref(null);
const btnLoading = ref(false);
const selected_file = ref(null);
const composeMailModal = ref(null);
const default_data = { id: null, from: 'info@mail.com', to: '', cc: '', title: '', file: null, description: '', blob: null };
const params = ref(default_data);
const quillEditorObj = ref(null);
const isLoading = ref(false);
const btnemail = ref(false);
const addSignatureModal = ref(null);
const btnsendsignature = ref(null);
const filteredDocuments = ref([]);
const addReouvrirModal =ref(null);



const form = {
    title: '',
    content: '',
    image: null,
    file: null,
    customer_id: null,
    blobFile: null,
    blobImage: null
}
const customer_id = ref({});



onMounted(async () => {
    initPopup();
    //isLoading.value = true;
    intervention_id.value = route.params.id;
    initTooltip();
    const response = await apiClient.get(`/interventions/${route.params.id}`,{params:{ limit: 4 }});
    console.log('response', response.data);
    intervention.value = response.data;
    filteredDocuments.value = intervention.value.customer.documents.filter(item => item.mime_type === 'application/pdf');
    console.log('filteredDocuments', filteredDocuments.value);
    form.customer_id = response.data.customer_id;
    customer_id.value =response.data.customer_id;
    //isLoading.value = false;
});
  const editor_options = ref({
    modules: {
        toolbar: [[{ header: [1, 2, false] }], ['bold', 'italic', 'underline'], ['code-block']],
    },
    placeholder: 'Ecrire ...',
  });
const initPopup = () => {
    addPieceModal = new window.bootstrap.Modal(document.getElementById('addPieceModal'));
    composeMailModal.value = new window.bootstrap.Modal(document.getElementById('composeMailModal'));
    addSignatureModal.value = new window.bootstrap.Modal(document.getElementById('addSignatureModal'));
    addReouvrirModal.value = new window.bootstrap.Modal(document.getElementById('reouvrirModal'));

};
const initTooltip = () => {
    setTimeout(() => {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        tooltipTriggerList.map((tooltipTriggerEl) => {
            return new window.bootstrap.Tooltip(tooltipTriggerEl);
        });
    });
};


const fileEmail = (event) => {
    params.value.file = event.target.files[0];
}
const filesPhotos = async (event) => {
    form.image = event.target.files[0];
    selected_file.value = URL.createObjectURL(event.target.files[0]);
};
const change_piece = (event) => {
    form.file = event.target.files[0];
}

const sendEmailSignature = async () => {
    let form = {
        to: 'maeldev3@gmail.com',
    }
}

const add_piece = () => {
    addPieceModal.show();
}
const reOuvrir = ()=>{
    addReouvrirModal.value.show();
}
const updatedClient=()=>{
    console.log('test');
}

const add_signature = async () => {
    addSignatureModal.value.show();
    const response = await apiClient.get(`/pdf`);
    console.log('response',response);
}
const quillEditorReady = (quill) => {
    console.log('Quill editor is ready', event);
    // quillEditorObj.value = quill;
};
const save_mail = async (type) => {
    console.log('params.value.file', params.value)
    btnemail.value = true;
    try {
        if (!params.value.to) {
            showMessage('l\'adresse e-mail est requise', 'error');
            return true;
        }
        if (!params.value.title) {
            showMessage('L\'Objet est requis', 'error');
            return true;
        }

        if (params.value.file) {
            const [blob] = await Promise.all([
                uploadFile(params.value.file, 'energie/photos/email').catch(error => {
                    console.error('Error uploading file:', error);
                    return null; // Or handle error differently
                }),
            ]);
            params.value.blob = blob;
        }
        console.log('params', params.value);
        const response = await apiClient.post(`/interventions/mailcustomer`, params.value);
        console.log('response', response)
        showMessage('Mail envoyée Succes.');
        clearFormEmail();
        composeMailModal.value.hide();
    } catch (error) {
        console.log('error email', error)
        btnemail.value = false;
    }
};
const send_mail = () => {
    composeMailModal.value.show();
}
const clearFormEmail = () => {
  params.value = { ...default_data }; // Reset to the default data object
};




const savePiece = async () => {
    btndocument.value = true;

    try {
        
        if (form.file || form.image) {
            if (form.file) {
                form.blobFile = await uploadFile(form.file, 'energie/photos/client');
            }

            if (form.image) {
                form.blobImage = await uploadFile(form.image, 'energie/photos/client');
            }
            console.log('form', form);
            const response = await apiClient.post('documents/', form, {
                headers: {
                    'Content-Type': 'multipart/form-data',
                },
            });
            btnLoading.value = false;
            if (response.status === 200) {
                clearForm();
                console.log('Piece saved successfully:', response.data);
                if (response.data.image) {
                    intervention.value.customer.images.push(response.data.image);
                }
                if (response.data.document) {
                    intervention.value.customer.documents.push(response.data.document);
                }
                console.log('intervention.value', intervention.value);
                showMessage('Enregistrement document avec Succès.');
            }
            btndocument.value = false;
        }
        addPieceModal.hide();
    } catch (error) {
        btndocument.value = false;
        console.error('Error saving piece:', error);
        // Handle error, e.g., notify user, retry, etc.
    }
};




const clearForm = () => {
    
  form.value = { // Reset to an empty object
    title: '',
    content: '',
    image: null,
    file: null,
    customer_id: null,
    blobFile: null,
    blobImage: null
  };
};






const changeStatus = async (id, status) => {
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
                    if (response.data && response.data.status) {
                        intervention.value.status = response.data.status;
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

const facture = async (id, status) => {
    const confirmed = await confirmstatus(status);
    if (confirmed) {
        let form = {
            status: status,
            id: id,
        }
        const response = await apiClient.post('interventions/facture', form);
        console.log('response pdf',response);
        const { pdf, interview } = response.data;
        if (typeof intervention.value === 'object' && intervention.value !== null) {
            // Check if the intervention with the given ID exists
                if (interview && interview.status) {
                    intervention.value.status = response.data.interview.status;
                }
        } else {
            console.error('intervention.value is not an object.');
        }
        showMessage(`Le statut de l\'intervention a été modifié en ${status} avec succès`, 'success');

        if(pdf){
         // Convert base64 to Blob
        const byteCharacters = atob(pdf);
        const byteNumbers = new Array(byteCharacters.length);
        for (let i = 0; i < byteCharacters.length; i++) {
          byteNumbers[i] = byteCharacters.charCodeAt(i);
        }
        const byteArray = new Uint8Array(byteNumbers);
        const blob = new Blob([byteArray], { type: 'application/pdf' });
        console.log('blob',blob);

        let formPdf = {
           file:{
            type:'',
            size:''
           },
           blobFile:null,
           customer_id:customer_id.value,
           typeDocument:'Devis'
        }
        formPdf.file.type=blob.type;
        formPdf.file.size=blob.size;
        formPdf.blobFile = await uploadFile(blob, 'energie/photos/client');
        console.log('filePdf',formPdf);
        const responsepdf = await apiClient.post('documents/pdf', formPdf,{
                headers: {
                    'Content-Type': 'multipart/form-data',
                },
        });
         console.log('responsepdf',responsepdf);
         if(responsepdf.status===200){
            intervention.value.customer.documents.push(responsepdf.data);
         }

        // Create a link to download the Blob
        const link = document.createElement('a');
        link.href = URL.createObjectURL(blob);
        link.download = 'invoice.pdf';
        console.log('link',link);
        console.log('link',link);
        link.click();
        URL.revokeObjectURL(link.href);
        } 
        
        

    }
}

const signer = async (id, status) => {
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
        let form_valider = { id: id, motif: '' }
        const responseCloseIntervention = await apiClient.post(`/interventions/valider`, form_valider);
        console.log('responseCloseIntervention:', responseCloseIntervention);

        if (responseCloseIntervention.status === 200) {
            if (responseCloseIntervention.data && responseCloseIntervention.data.status) {
                        intervention.value.status = responseCloseIntervention.data.status;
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
        await apiClient.delete(`/interventions/${item}`);
        showMessage('Intervention a été bien supprimé.', 'success');
        router.push('/interview');
    }
};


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
    placeholder: intervention.value.motif?  intervention.value.motif : 'Entrez Motif',
});


const pdfFile = ref("/document.pdf");
const handleLoaded = (instance) => {
    console.log("PSPDFKit has loaded: ", instance);
}

const openDocument = (event) => {
    console.log('pdfFile.value', pdfFile.value);
    // To access the Vue.js instance data properties, use `this` keyword.
    if (pdfFile.value && pdfFile.value.startsWith('blob:')) {
        window.URL.revokeObjectURL(pdfFile.value);
    }
    pdfFile.value = window.URL.createObjectURL(event.target.files[0]);
}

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