<template>
    <!-- <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader multi-loader mx-auto"></div>
        </div> -->
    <div class="layout-px-spacing app-contacts">
        <div class="row layout-spacing layout-top-spacing" id="cancel-row">
            <div class="col-lg-12">
                <div class="panel-body searchable-container" :class="[grid_type]">
                    <div class="row">
                        <div class="col-xl-4 col-lg-5 col-md-5 col-sm-7 filtered-list-search layout-spacing align-self-center">
                            <form class="form-inline my-2 my-lg-0">
                                <div class="">
                                    <svg
                                        xmlns="http://www.w3.org/2000/svg"
                                        width="24"
                                        height="24"
                                        viewBox="0 0 24 24"
                                        fill="none"
                                        stroke="currentColor"
                                        stroke-width="2"
                                        stroke-linecap="round"
                                        stroke-linejoin="round"
                                        class="feather feather-search"
                                    >
                                        <circle cx="11" cy="11" r="8"></circle>
                                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                                    </svg>
                                    <input type="text" v-model.trim="search_user" class="product-search form-control" v-on:keyup="search_contacts()" placeholder="Rechercher des contacts..." />
                                </div>
                            </form>
                        </div>

                        <div class="col-xl-8 col-lg-7 col-md-7 col-sm-5 text-sm-end text-center layout-spacing align-self-center">
                            <div class="d-flex justify-content-sm-end justify-content-center">
                                <a v-if="isSuperAdmin || usePermission(['Créer/modifier les autres utilisateurs'])" href="javascript:;" @click="edit_user">
                                    <svg
                                        id="btn-add-contact"
                                        xmlns="http://www.w3.org/2000/svg"
                                        width="24"
                                        height="24"
                                        viewBox="0 0 24 24"
                                        fill="none"
                                        stroke="currentColor"
                                        stroke-width="2"
                                        stroke-linecap="round"
                                        stroke-linejoin="round"
                                        class="feather feather-user-plus"
                                    >
                                        <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                        <circle cx="8.5" cy="7" r="4"></circle>
                                        <line x1="20" y1="8" x2="20" y2="14"></line>
                                        <line x1="23" y1="11" x2="17" y2="11"></line>
                                    </svg>
                                </a>

                                <div class="switch align-self-center">
                                    <a href="javascript:;" @click="grid_type = 'list'">
                                        <svg
                                            :class="{ 'active-view': grid_type == 'list' }"
                                            xmlns="http://www.w3.org/2000/svg"
                                            width="24"
                                            height="24"
                                            viewBox="0 0 24 24"
                                            fill="none"
                                            stroke="currentColor"
                                            stroke-width="2"
                                            stroke-linecap="round"
                                            stroke-linejoin="round"
                                            class="feather feather-list view-list me-1"
                                        >
                                            <line x1="8" y1="6" x2="21" y2="6"></line>
                                            <line x1="8" y1="12" x2="21" y2="12"></line>
                                            <line x1="8" y1="18" x2="21" y2="18"></line>
                                            <line x1="3" y1="6" x2="3" y2="6"></line>
                                            <line x1="3" y1="12" x2="3" y2="12"></line>
                                            <line x1="3" y1="18" x2="3" y2="18"></line>
                                        </svg>
                                    </a>
                                    <a href="javascript:;" @click="grid_type = 'grid'">
                                        <svg
                                            :class="{ 'active-view': grid_type == 'grid' }"
                                            xmlns="http://www.w3.org/2000/svg"
                                            width="24"
                                            height="24"
                                            viewBox="0 0 24 24"
                                            fill="none"
                                            stroke="currentColor"
                                            stroke-width="2"
                                            stroke-linecap="round"
                                            stroke-linejoin="round"
                                            class="feather feather-grid view-grid"
                                        >
                                            <rect x="3" y="3" width="7" height="7"></rect>
                                            <rect x="14" y="3" width="7" height="7"></rect>
                                            <rect x="14" y="14" width="7" height="7"></rect>
                                            <rect x="3" y="14" width="7" height="7"></rect>
                                        </svg>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="searchable-items" :class="[grid_type]">
                        <div class="items items-header-section">
                            <div class="item-content">
                                <div class="">
                                    <div class="checkbox-primary custom-control custom-checkbox d-inline-block">
                                        <input id="chkALl" type="checkbox" :checked="check_all_checkbox" class="custom-control-input" @change="check_all($event.target.checked)" />
                                        <label class="custom-control-label" for="chkALl"> </label>
                                    </div>

                                    <h4>Nom</h4>
                                </div>
                                <div class="user-email">
                                    <h4>E-mail</h4>
                                </div>
                                <div class="user-location">
                                    <h4 style="margin-left: 0">Localisation</h4>
                                </div>
                                <div class="user-phone">
                                    <h4 style="margin-left: 3px">Téléphone</h4>
                                </div>
                                <div class="action-btn" v-if="isSuperAdmin">
                                    <a href="javascript:;" @click="delete_selected()">
                                        <svg
                                            xmlns="http://www.w3.org/2000/svg"
                                            width="24"
                                            height="24"
                                            viewBox="0 0 24 24"
                                            fill="none"
                                            stroke="currentColor"
                                            stroke-width="2"
                                            stroke-linecap="round"
                                            stroke-linejoin="round"
                                            class="feather feather-trash-2 delete-multiple"
                                        >
                                            <polyline points="3 6 5 6 21 6"></polyline>
                                            <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                            <line x1="10" y1="11" x2="10" y2="17"></line>
                                            <line x1="14" y1="11" x2="14" y2="17"></line>
                                        </svg>
                                    </a>
                                </div>
                            </div>
                        </div>

                        <div v-for="(user, index) in filterd_contacts_list" class="items" :key="index">
                           
                            <div class="item-content" >
                                <div class="user-profile">
                                    <div class="checkbox-primary custom-control custom-checkbox" @click.stop="$event.stopPropagation()">
                                        <input type="checkbox" :id="`chk-${user.id}`" v-model="ids" class="custom-control-input" :value="user.id" />
                                        <label class="custom-control-label" :for="`chk-${user.id}`"></label>
                                    </div>
                                    
                                    <div v-if="user.images.length === 0" class="avatar avatar-sm  avatar-success ml-3 mr-3">
                                        <span  class="avatar-title rounded-circle">
                                            {{sbstrname(user)}}
                                            </span>
                                        </div>
                                        <!-- <img width="50px" height="50px" :src="getUserImageUrl(user?.images[0].filename)" v-if="user.images && user.images.length > 0" alt=""/> -->
                                        <img width="50px" height="50px" :src="user?.images[0].url" v-if="user.images && user.images.length > 0" alt=""/>

                                    <div class="user-meta-info">
                                        <p class="user-name">{{ user.name }} </p>
                                        <p class="user-work">{{ user.role ? user.role.name : '' }}</p>
                                    </div>
                                </div>
                                <div class="user-email">
                                    <p class="info-title">E-mail:</p>
                                    <p class="usr-email-addr">{{ user.email }}</p>
                                </div>
                                <div class="user-location">
                                    <p class="info-title">Address:</p>
                                    <p class="usr-location">{{ user.localisation }}</p>
                                </div>
                                <div class="user-phone">
                                    <p class="info-title">Phone:</p>
                                    <p class="usr-ph-no">{{ user.telephone }} </p>
                                </div>
                                <div class="action-btn" >
                                    <a  v-if="isSuperAdmin || usePermission(['Créer/modifier les autres utilisateurs'])" href="javascript:;" class="me-1" @click="edit_user(user)">
                                        <svg
                                            xmlns="http://www.w3.org/2000/svg"
                                            width="24"
                                            height="24"
                                            viewBox="0 0 24 24"
                                            fill="none"
                                            stroke="currentColor"
                                            stroke-width="2"
                                            stroke-linecap="round"
                                            stroke-linejoin="round"
                                            class="feather feather-edit-2 edit"
                                        >
                                            <path d="M17 3a2.828 2.828 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5L17 3z"></path>
                                        </svg>
                                    </a>
                                    <a  v-if="isSuperAdmin || usePermission(['Supprimer ou désactiver les autres utilisateurs'])" href="javascript:;" @click="delete_user(user)">
                                        <svg
                                            xmlns="http://www.w3.org/2000/svg"
                                            width="24"
                                            height="24"
                                            viewBox="0 0 24 24"
                                            fill="none"
                                            stroke="currentColor"
                                            stroke-width="2"
                                            stroke-linecap="round"
                                            stroke-linejoin="round"
                                            class="feather feather-user-minus delete"
                                        >
                                            <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                            <circle cx="8.5" cy="7" r="4"></circle>
                                            <line x1="23" y1="11" x2="17" y2="11"></line>
                                        </svg>
                                    </a>
                                 <router-link  v-if="isSuperAdmin" :to="`/services/detail/${user.id}`" role="button" class="btn btn-sm btn-dark">Voir</router-link>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div id="addContactModal" class="modal fade" aria-labelledby="exampleModalLabel" aria-hidden="true">
                        <div class="modal-dialog modal-md modal-dialog-centered">
                            <div class="modal-content mailbox-popup">
                                <div class="modal-header">
                                    <h5 class="modal-title">{{ params.id ? 'Modifier Utilisateur' : 'Ajouter Utilisateur' }}</h5>
                                    <button type="button" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close" class="btn-close"></button>
                                </div>
                                <div class="modal-body">
                                    <div class="add-contact-box">
                                        <div class="add-contact-content">
                                            <form id="addContactModalTitle">
                                                <div class="d-flex justify-content-center mb-4">
                                                    <div class="upload pe-md-4">
                                                        <input ref="fl_profile" type="file"  class="d-none" accept="image/*" @change="change_file" />
                                                       
                                                        <img
                                                        :src="selected_file ? selected_file :  ((params.images && params.images.length>0)? params.images[0].url: avatar)"     
                                                            alt="profile"
                                                            class="profile-preview"
                                                            @click="$refs.fl_profile.click()"
                                                        />
                                                        <p class="mt-2">Telecharge image</p>
                                                    </div>
                                                </div>
                                                <div class="row">
                                                    <div class="col-md-6">
                                                        <div class="form-group mb-4">
                                                            <label>Nom</label>
                                                            <input type="text" v-model="params.name" class="form-control" placeholder="Nom" />
                                                        </div>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <div class="form-group mb-4">
                                                            <label>Prénom</label>
                                                            <input type="text" v-model="params.firstname" class="form-control" placeholder="Prenom" />
                                                        </div>
                                                    </div>

                                                    
                                                </div>

                                                <div class="row">
                                                    <div class="col-md-6">
                                                        <div class="form-group mb-4">
                                                            <label>Rôle</label>
                                                           
<multiselect   :multiple="true" v-model="params.roles" :options="options2" :searchable="true" placeholder="Choisir..." selected-label="" select-label="" deselect-label=""></multiselect>
                                                        </div>
                                                    </div>

                                                    <div class="col-md-6">
                                                        <div class="form-group mb-4">
                                                            <label>Téléphone</label>
                                                            <input type="number" v-model="params.telephone" class="form-control" placeholder="Téléphone" />
                                                        
                                                            </div>
                                                    </div>
                                                </div>

                                                <div class="row">
                                                    <div class="col-md-6">
                                                        <div class="form-group mb-0">
                                                            <label>Address</label>
                                                            <input type="text" v-model="params.localisation" class="form-control" placeholder="Localisation" />
                                                        </div>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <div class="form-group mb-4">
                                                            <label>E-mail</label>
                                                            <input type="email" v-model="params.email" class="form-control" placeholder="E-mail"  required/>
                                                        </div>
                                                    </div>
                                                </div>

                                                

                                                  <div class="row" v-if="!params.id">
                                                        <div class="col-md-6">
                                                            <div class="form-group mb-0">
                                                                <label>Mot de passe</label>
                                                                <div class="">
                                                                    <input :type="pwd_type" v-model="params.password" class="form-control" placeholder="Mot de passe" />
                                                                    <span class="icon-show-password">
                                                                    <svg
                                                                            @click="set_pwd_type"
                                                                            xmlns="http://www.w3.org/2000/svg"
                                                                            width="24"
                                                                            height="24"
                                                                            viewBox="0 0 24 24"
                                                                            fill="none"
                                                                            stroke="currentColor"
                                                                            stroke-width="2"
                                                                            stroke-linecap="round"
                                                                            stroke-linejoin="round"
                                                                            id="toggle-password"
                                                                            class="feather feather-eye"
                                                                        >
                                                                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                                                            <circle cx="12" cy="12" r="3"></circle>
                                                                        </svg>
                                                                    </span>  
                                                                </div>
                                                            </div>
                                                         </div>
                                                        <div class="col-md-6">
                                                            <div class="form-group mb-4 ">
                                                                    <label>Confirmer mot de passe</label>
                                                                <div class="" >
                                                                    <input :type="pwd_type" v-model="params.confirme" class="form-control" placeholder="Confirmer mot de passe" />
                                                                    <span class="icon-show-password">
                                                                    <svg
                                                                            @click="set_pwd_type"
                                                                            xmlns="http://www.w3.org/2000/svg"
                                                                            width="24"
                                                                            height="24"
                                                                            viewBox="0 0 24 24"
                                                                            fill="none"
                                                                            stroke="currentColor"
                                                                            stroke-width="2"
                                                                            stroke-linecap="round"
                                                                            stroke-linejoin="round"
                                                                            id="toggle-password"
                                                                            class="feather feather-eye"
                                                                        >
                                                                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                                                            <circle cx="12" cy="12" r="3"></circle>
                                                                        </svg>
                                                                    </span>  
                                                                </div>
                                                             </div>
                                                         </div>
                                                    </div>

                                            </form>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-default" data-dismiss="modal" data-bs-dismiss="modal"><i class="flaticon-cancel-12"></i>Annuler</button>
                                    <!-- <button type="button" class="btn btn-primary" @click="save_user()">{{ params.id ? 'Modifier' : 'Ajouter' }}</button> -->
                                    <button type="button" class="btn btn-primary" @click="save_user()" :disabled="btnLoading">
                                        <span v-if="!btnLoading">{{ params.id ? 'Modifier' : 'Ajouter' }}</span>
                                        <span v-else>
                                            <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
                                            Envoi en Cours...
                                        </span>
                                        </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</template>
<style scoped>
  .searchable-container .switch {
      width: auto;
      height: auto;
  }
  .searchable-container .searchable-items.grid .items .user-profile .custom-checkbox {
      display: none !important;
  }
</style>

<script setup>
  import { computed, onMounted, ref } from 'vue';
 
  import { useRole, isSuperAdmin,usePermission } from '@/services/authService';

  import '@/assets/sass/apps/contacts.scss';
  //import '@/assets/sass/scrollspyNav.scss';
  import '@/assets/sass/elements/avatar.scss';
  import Multiselect from '@suadelabs/vue3-multiselect';
  import '@suadelabs/vue3-multiselect/dist/vue3-multiselect.css';
  import { uploadFile } from '@/services/fileUploadService';

  import avatar from '../../../public/assets/photos/profil/file-preview.png';
  import { useMeta } from '@/composables/use-meta';
  useMeta({ title: 'Liste Utilisateur' });
  import { apiClient } from "@/config/api.config";
  import { imageService } from '@/services/image.service';
  const options2=ref([]);
  const currentUser = ref(JSON.parse(localStorage.getItem('user'))); 


//   import { sbstrname } from "@/services/user.service";

  let addContactModal = ref(null);
  const params = ref({ id: null, name: '',prenom: '', email: '', roles: null, phone: '', localisation: '' ,file:null,profession:'',confirme: '', password: '',url:null});
  const contacts_list = ref([]);
  const filterd_contacts_list = ref([]);
  const search_user = ref('');
  const ids = ref([]);
  const grid_type = ref('list');
  const roles = ref([]);
  const selected_file = ref(null);
  const blob = ref();
  const pwd_type = ref('password');
  const isLoading = ref(false);
  const btnLoading = ref(false);
  

  onMounted(async() => {
      initPopup();
      contacts();
      
  });

  const check_all_checkbox = computed(() => {
      if (contacts_list.value.length && ids.value.length == contacts_list.value.length) {
          return true;
      } else {
          return false;
      }
  });

  const initPopup = () => {
      addContactModal = new window.bootstrap.Modal(document.getElementById('addContactModal'));
  };

  const contacts= async ()=>{
      isLoading.value = true;
      const response = await apiClient.get('/users/list');
      contacts_list.value = response.data.users;
      roles.value = response.data.roles;
      options2.value = response.data.roles.map((item)=>item.name);
      search_contacts();
      isLoading.value = false;
  }


  const change_file = async (event) => {
      params.value.file = event.target.files[0];
      selected_file.value = URL.createObjectURL(event.target.files[0]);
  };

  const search_contacts = () => {
      filterd_contacts_list.value = contacts_list.value.filter((d) => d.name.toLowerCase().includes(search_user.value));
  };

  const edit_user = (user) => {
    //   params.value = { id: null, name: '', email: '', role: '', phone: '', location: '' };
      params.value = { id: null, name: '', email: '', role_id: '', telephone: '', localisation: '',firstname: '', file:'',url:''};
      if (user) {
          params.value = JSON.parse(JSON.stringify(user));
      }
      addContactModal.show();
  };

  const save_user = async () => {
      console.log('params.value',params.value);
      if (params.value.id) {
          btnLoading.value = true;

        try {
          //update user
          let user = contacts_list.value.find((d) => d.id == params.value.id);
          user.name = params.value.name;
          user.email = params.value.email;
        //   user.role_id = params.value.role_id;
          user.telephone = params.value.telephone;
          user.localisation = params.value.localisation;
          let blob;
          if(params.value.file){
               blob = await uploadFile(params.value.file,'energie/photos/user');
          }

          let form  ={
            name:params.value.name,
            firstname:params.value.firstname,
            telephone:params.value.telephone,
            localisation:params.value.localisation,
            // role_id:params.value.role_id,
            email:params.value.email,
            file:params.value.file,
            user_id:user.id,
            blob:blob
          }
          
          const updateResponse = await apiClient.post(`/users/update/`,form,{headers: {'Content-Type': 'multipart/form-data'}});       
          if(updateResponse.data){
            btnLoading.value = false;
            selected_file.value = null;
            
            let updatedUser = updateResponse.data;
            let index = contacts_list.value.findIndex((d) => d.id == updatedUser.id);
            if (index !== -1) {
                contacts_list.value[index] = updatedUser;
                search_contacts();
            }
          }
        } catch (error) {
            // Handle errors
            console.error(error);
            btnLoading.value = false;
            }
            addContactModal.hide();
      } else {
        try {
        btnLoading.value = true;
        if (!params.value.name) {
          showMessage('Nom est requit.', 'error');
           btnLoading.value = false;
          return true;
        }
        if (!params.value.email) {
            showMessage('E-mail est requit.', 'error');
             btnLoading.value = false;
            return true;
        }
        if (!params.value.telephone) {
            showMessage('Telephone est requit.', 'error');
             btnLoading.value = false;
            return true;
        }
        if (!params.value.password) {
            showMessage('Mot de passe est requit.', 'error');
             btnLoading.value = false;
            return true;
        }

       if (!params.value.roles.length>0) {
            showMessage('Role est requit.', 'error');
             btnLoading.value = false;
            return true;
        }

        if (params.value.password !== params.value.confirme) {
                showMessage('Les mots de passe ne correspondent pas.', 'error');
                 btnLoading.value = false;
                return true;
            }

            //add user
          let max_user_id = contacts_list.value.reduce((max, character) => (character.id > max ? character.id : max), contacts_list.value[0].id);
          if (!max_user_id) {
              max_user_id = 0;
          }
          let blob;
          if(params.value.file){
               blob = await uploadFile(params.value.file,'energie/photos/user');
          }
                 
            let user = {
              id: max_user_id + 1,
              path: 'profile-30.png',
              name: params.value.name,
              email: params.value.email,
            //   role_id: params.value.role_id,
              telephone: params.value.telephone,
              localisation: params.value.localisation,
              file:params.value.file,
              password:params.value.password,
              firstname:params.value.firstname,
              blob:blob,
              roles:params.value.roles
          };
            const response = await apiClient.post('/users/store', user, {
                headers: {
                'Content-Type': 'multipart/form-data',
                }
            });
            if(response.data){
            selected_file.value = null;
            contacts_list.value.splice(0, 0, response.data);
            btnLoading.value = false;
            search_contacts();
            btnLoading.value = false;
            showMessage('Utilisateur enregistré avec succès.');
          }
            } catch (error) {
            // Handle errors
            console.error(error);
            btnLoading.value = false;
            }
            addContactModal.hide();
          }
          
          

      

};

  const delete_user = async (user) => {
    
    //   contacts_list.value = contacts_list.value.filter((d) => d.id != user.id);
    //   ids.value = ids.value.filter((d) => d != user.id);
    //   search_contacts();
    //   showMessage('Utilisateur supprimé avec succès.');
    
    if (confirm(`Êtes-vous sûr de vouloir supprimer l'utilisateur ${user.name} ?`)) {
        try {
            const response = await apiClient.delete(`/users/${user.id}`);

            if (response.status === 204) { // Vérifiez que la suppression a réussi (statut 204)
                contacts_list.value = contacts_list.value.filter((d) => d.id !== user.id);
                ids.value = ids.value.filter((d) => d !== user.id);
                search_contacts();
                showMessage('Utilisateur supprimé avec succès.');
            } else {
                showMessage('Échec de la suppression de l\'utilisateur.', 'error');
            }
        } catch (error) {
            console.error('Erreur lors de la suppression de l\'utilisateur:', error);
            showMessage('Une erreur est survenue lors de la suppression de l\'utilisateur.', 'error');
        }
    } else {
        showMessage('Suppression annulée.');
    }

  };

  const delete_selected = () => {
      if (!ids.value.length) {
          showMessage('Please select atleast one user.', 'info');
          return false;
      }

      contacts_list.value = contacts_list.value.filter((d) => !ids.value.includes(d.id));
      clear_selection();
      search_contacts();

      showMessage('Utilisateur supprimé avec success.');
  };

  const check_all = (is_checked) => {
      if (is_checked) {
          ids.value = contacts_list.value.map((d) => {
              return d.id;
          });
      } else {
          clear_selection();
      }
  };

  const clear_selection = () => {
      ids.value = [];
  };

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
 
  const sbstrname = (user) => {
  let initials = '';
  if (user.name) {
    initials += user.name[0].toUpperCase();
  }
  if (user.firstname) {
    initials += user.firstname[0].toUpperCase();
  }
  return initials || ''; 
};
const set_pwd_type = () => {
      if (pwd_type.value === 'password') {
          pwd_type.value = 'text';
      } else {
          pwd_type.value = 'password';
      }
  };
  
  const getUserImageUrl = (filename) => {
    return imageService.getImageUrl(filename);
    };

</script>
<style scoped>

svg#toggle-password {
    position: absolute;
    top: 42px;
    left: 196px;
    width: 19px;
}


@media (max-width: 991px) {
svg#toggle-password {
    position: absolute;
    top: 42px;
    left: 229px;
    width: 19px;
}
}

</style>

