<template>
    <div>
        <!--  BEGIN NAVBAR  -->
        <div class="header-container fixed-top">
            <header class="header navbar navbar-expand-sm">
                <ul class="navbar-item theme-brand flex-row text-center">
                    <li class="nav-item theme-logo">
                        <router-link to="#">
                            <img :src="electroImg"  class="navbar-logo" alt="logo" />
                        </router-link>
                    </li>
                    <li class="nav-item theme-text">
                        <router-link to="#" class="nav-link">TRAM ENERGIE</router-link>
                    </li>
                </ul>
                
                <div class="d-none horizontal-menu">
                        <a role="button"  class="sidebarCollapse" @click="showModal = true"> <svg
                            xmlns="http://www.w3.org/2000/svg"
                            width="24"
                            height="24"
                            viewBox="0 0 24 24"
                            fill="none"
                            stroke="currentColor"
                            stroke-width="2"
                            stroke-linecap="round"
                            stroke-linejoin="round"
                            class="feather feather-menu"
                        >
                            <line x1="3" y1="12" x2="21" y2="12"></line>
                            <line x1="3" y1="6" x2="21" y2="6"></line>
                            <line x1="3" y1="18" x2="21" y2="18"></line>
                        </svg></a>
    
      <div v-if="showModal" class="modal-overlay" @click.self="showModal = false">
        <div class="sidebar-wrapper sidebar-theme">
          <nav ref="menu" id="sidebar">
            <div class="shadow-bottom"></div>
            <perfect-scrollbar class="list-unstyled menu-categories" tag="ul" :options="{ wheelSpeed: 0.5, swipeEasing: !0, minScrollbarLength: 40, maxScrollbarLength: 300, suppressScrollX: true }">
            </perfect-scrollbar>

         <ul class="nav-submenu">
                 <li class="menu">
                    <router-link to="/" class="nav-link">Accueil</router-link>
                </li>
                <li class="menu">
                    <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#commercial" aria-controls="dashboard" aria-expanded="false">
                            <span class="mr-4">Commercial <svg
                                xmlns="http://www.w3.org/2000/svg"
                                width="24"
                                height="24"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="2"
                                stroke-linecap="round"
                                stroke-linejoin="round"
                                class="feather feather-chevron-right"
                            >
                                <polyline points="9 18 15 12 9 6"></polyline>
                            </svg></span>
                        <div>
                            
                        </div>
                    </a>
                    <ul id="commercial" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                        <li>
                             <router-link to="/user/form/add" >
                                    <i class="fas fa-file-alt"></i> Nouvelle Proposition
                            </router-link>
                        </li>
                        <li>                      
                            <router-link to="/commercial/list" @click="toggleMobileMenu">
                                <i class="fas fa-file-alt"></i>Liste
                            </router-link>
                        </li>

                        <li>
                            <router-link to="/commercial/brouillon" @click="toggleMobileMenu">
                                <i class="fas fa-edit"></i> Brouillon
                            </router-link>
                        </li>
                          <li>
                            <router-link to="/commercial/valider" @click="toggleMobileMenu" >
                                <i class="fas fa-edit"></i> Valider
                            </router-link>
                          </li>  
                          <li>
                            <router-link to="/commercial/signe" @click="toggleMobileMenu">
                                <i class="fas fa-check-circle"></i> Signé
                            </router-link>
                            </li>
                            <li>
                            <router-link to="/commercial/aplanifier" @click="toggleMobileMenu">
                                <i class="fas fa-folder-open"></i> A Planifier
                            </router-link>
                            </li>
                            <li>
                            <router-link to="/commercial/planifier" @click="toggleMobileMenu">
                                <i class="fas fa-folder-open"></i> Planifier
                            </router-link>
                            </li>
                            <li>
                            <router-link to="/commercial/installer" @click="toggleMobileMenu">
                                <i class="fas fa-folder-open"></i> Installer
                            </router-link>
                            </li>
                            <li>
                            <router-link to="/commercial/factureEncours" @click="toggleMobileMenu">
                                <i class="fas fa-folder-open"></i> Facturation en cours
                            </router-link>
                            </li>
                            <li>
                            <router-link to="/commercial/facture" @click="toggleMobileMenu">
                                <i class="fas fa-file-invoice"></i> Facturé
                            </router-link>
                            </li>
                            <li>
                            <router-link to="/commercial/annuler" @click="toggleMobileMenu">
                                <i class="fas fa-times-circle"></i> Annuler
                            </router-link>
                            </li>
                            <li>
                            <router-link to="/commercial/anomalie" @click="toggleMobileMenu">
                                <i class="fas fa-folder-open"></i>Anomalies
                            </router-link>
                            </li>
                            <li>
                            <router-link to="/user" @click="toggleMobileMenu">
                                <i class="fas fa-chart-bar"></i> Statistiques 
                            </router-link>
                            </li>
                    </ul>
                </li>
                <li class="menu">
                    <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#intervention" aria-controls="dashboard" aria-expanded="false">
                            <span class="mr-4">Intervention<svg
                                xmlns="http://www.w3.org/2000/svg"
                                width="24"
                                height="24"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="2"
                                stroke-linecap="round"
                                stroke-linejoin="round"
                                class="feather feather-chevron-right"
                            >
                                <polyline points="9 18 15 12 9 6"></polyline>
                            </svg></span>
                        <div>
                            
                        </div>
                    </a>
                    <ul id="intervention" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                         
                         <li>
                           <router-link to="/commercial/planifier/intervention" @click="toggleMobileMenu">
                                    <i class="fas fa-file-alt"></i> Nouvelle Intervention
                                </router-link>
                                </li>
                               <li>
                                <router-link to="/interview" @click="toggleMobileMenu">
                                    <i class="fas fa-list nav-icon"></i> Liste
                                </router-link>
                                </li>
                                <li>
                                <router-link to="/interview/statistique" @click="toggleMobileMenu">
                                    <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                                </router-link>
                                </li>
                    </ul>
                </li>
                <li class="menu">
                    <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#produit" aria-controls="dashboard" aria-expanded="false">
                            <span class="mr-4">Produit<svg
                                xmlns="http://www.w3.org/2000/svg"
                                width="24"
                                height="24"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="2"
                                stroke-linecap="round"
                                stroke-linejoin="round"
                                class="feather feather-chevron-right"
                            >
                                <polyline points="9 18 15 12 9 6"></polyline>
                            </svg></span>
                        <div>
                            
                        </div>
                    </a>
                    <ul id="produit" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                         
                              <li>
                                <router-link to="/produit/add" @click="toggleMobileMenu">
                                    <i class="fas fa-plus nav-icon"></i> Nouveau Produit
                                </router-link>
                                </li>
                              <li>
                                <router-link to="/produit" @click="toggleMobileMenu">
                                    <i class="fas fa-list nav-icon"></i> Liste
                                </router-link>
                                </li>
                                <li>
                                <router-link to="/produit/stock" @click="toggleMobileMenu">
                                    <i class="fas fa-warehouse nav-icon"></i> Stock
                                </router-link>
                                </li>
                                <li>
                                <router-link to="/produit/stocklotserie" @click="toggleMobileMenu">
                                    <i class="fas fa-boxes nav-icon"></i> Stock/Lot/Série
                                </router-link>
                                </li>
                                <li>

                                <router-link to="/produit/statistique" @click="toggleMobileMenu">
                                    <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                                </router-link>
                                </li>



                    </ul>
                </li>
                 <li class="menu">
                    <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#entrepot" aria-controls="dashboard" aria-expanded="false">
                            <span class="mr-4">Entrepot<svg
                                xmlns="http://www.w3.org/2000/svg"
                                width="24"
                                height="24"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="2"
                                stroke-linecap="round"
                                stroke-linejoin="round"
                                class="feather feather-chevron-right"
                            >
                                <polyline points="9 18 15 12 9 6"></polyline>
                            </svg></span>
                        <div>
                            
                        </div>
                    </a>
                    <ul id="entrepot" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                         
                                <li>
                                <router-link to="/entrepot/add" @click="toggleMobileMenu">
                                    <i class="fas fa-plus-circle nav-icon"></i> Nouvel Entrepôt
                                </router-link>
                                </li>
                                <li>
                                <router-link to="/entrepot/addproduit" @click="toggleMobileMenu">
                                    <i class="fas fa-plus-circle nav-icon"></i> Nouveau Produit </router-link>
                                </li>
                                <li>

                                <router-link to="/entrepot/mouvement" @click="toggleMobileMenu">
                                    <i class="fas fa-exchange-alt nav-icon"></i> Mouvements
                                </router-link>
                                </li>
                                <li>
                                <router-link to="/entrepot/transfert" @click="toggleMobileMenu">
                                    <i class="fas fa-exchange-alt nav-icon"></i> Transfert de stock
                                </router-link>
                                </li>
                                <li>
                                <router-link to="/entrepot/stockdate" @click="toggleMobileMenu">
                                    <i class="fas fa-calendar-alt nav-icon"></i> Stock à date
                                </router-link>
                                </li>
                             



                    </ul>
                </li>
                 <li class="menu">
                    <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#services" aria-controls="dashboard" aria-expanded="false">
                            <span class="mr-4">Services<svg
                                xmlns="http://www.w3.org/2000/svg"
                                width="24"
                                height="24"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="2"
                                stroke-linecap="round"
                                stroke-linejoin="round"
                                class="feather feather-chevron-right"
                            >
                                <polyline points="9 18 15 12 9 6"></polyline>
                            </svg></span>
                        <div>
                            
                        </div>
                    </a>
                    <ul id="services" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                                <li>
                                <router-link to="/services/list" @click="toggleMobileMenu">
                                    <i class="fas fa-list nav-icon"></i> Liste
                                </router-link>
                                </li>
                                <li>
                                <router-link to="/services/statistique" @click="toggleMobileMenu">
                                    <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                                </router-link>
                                </li>

                    </ul>
                </li>

                 <li class="menu">
                    <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#batiment" aria-controls="dashboard" aria-expanded="false">
                            <span class="mr-4">Batiment<svg
                                xmlns="http://www.w3.org/2000/svg"
                                width="24"
                                height="24"
                                viewBox="0 0 24 24"
                                fill="none"
                                stroke="currentColor"
                                stroke-width="2"
                                stroke-linecap="round"
                                stroke-linejoin="round"
                                class="feather feather-chevron-right"
                            >
                                <polyline points="9 18 15 12 9 6"></polyline>
                            </svg></span>
                        <div>
                            
                        </div>
                    </a>
                    <ul id="batiment" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                                <li>
                                <router-link to="/building/produit" @click="toggleMobileMenu">
                                    <i class="fas fa-certificate"></i> Produit
                                </router-link>
                                </li>
                                <li>

                                <router-link to="/building/maison/individuelle" @click="toggleMobileMenu">
                                    <i class="fas fa-certificate"></i> Maison
                                </router-link>
                                </li>
                                <li>
                                <router-link to="/building/appartement" @click="toggleMobileMenu">
                                    <i class="fas fa-certificate"></i> Appartement
                                </router-link>
                                </li>

                    </ul>
                </li>
         </ul>      
      

          </nav>
        </div>
  
      </div>
    
                    
                </div> 


                <ul class="navbar-item flex-row ms-md-0 ms-auto">
                    <li class="nav-item align-self-center search-animated"
                        :class="{ 'show-search': $store.state.is_show_search }">
                        
                        <svg  
                            xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                            class="feather feather-search toggle-search">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <form class="form-inline search-full form-inline search"
                            :class="{ 'input-focused': $store.state.is_show_search }">
                            <div class="search-bar">
                                <input type="text" class="form-control search-form-control ms-lg-auto"
                                    placeholder="Search..." />
                            </div>
                        </form>
                    </li>
                </ul>





               
                <div class="collapse navbar-collapse" id="">
                    <ul class="navbar-item theme-brand flex-row text-center">
                        <li class="nav-item">
                            <router-link to="/" class="nav-link">Accueil</router-link>
                        </li>


                        <li class="nav-item dropdown" v-if="currentUser === 'super admin' || currentUser === 'commercial' || currentUser === 'user'">
                            <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link">
                                Commercial
                            </router-link>
                            <div class="dropdown-menu" aria-labelledby="commercialDropdown">

                                <router-link to="/user/form/add" class="dropdown-item">
                                    <i class="fas fa-file-alt"></i> Nouvelle Proposition
                                </router-link>

                               

                                

                                <router-link to="/commercial/list" class="dropdown-item">
                                    <i class="fas fa-file-alt"></i>Liste
                                </router-link>

                                <router-link to="/commercial/brouillon" class="dropdown-item">
                                    <i class="fas fa-edit"></i> Brouillon
                                </router-link>

                                <router-link to="/commercial/valider" class="dropdown-item">
                                    <i class="fas fa-edit"></i> Valider
                                </router-link>

                                <router-link to="/commercial/signe" class="dropdown-item">
                                    <i class="fas fa-check-circle"></i> Signé
                                </router-link>

                               
                                <router-link to="/commercial/aplanifier" class="dropdown-item">
                                    <i class="fas fa-folder-open"></i> A Planifier
                                </router-link>

                                <router-link to="/commercial/planifier" class="dropdown-item">
                                    <i class="fas fa-folder-open"></i> Planifier
                                </router-link>

                                

                                <router-link to="/commercial/installer" class="dropdown-item">
                                    <i class="fas fa-folder-open"></i> Installer
                                </router-link>

                                <router-link to="/commercial/factureEncours" class="dropdown-item">
                                    <i class="fas fa-folder-open"></i> Facturation en cours
                                </router-link>

                                <router-link to="/commercial/facture" class="dropdown-item">
                                    <i class="fas fa-file-invoice"></i> Facturé
                                </router-link>
                                
                                <!-- <router-link to="/commercial/nonsigne" class="dropdown-item">
                                    <i class="fas fa-times-circle"></i> Non Signé
                                </router-link> -->

                                <router-link to="/commercial/annuler" class="dropdown-item">
                                    <i class="fas fa-times-circle"></i> Annuler
                                </router-link>
                                

                                <router-link to="/commercial/anomalie" class="dropdown-item">
                                    <i class="fas fa-folder-open"></i>Anomalies
                                </router-link>

                                <router-link to="/user" class="dropdown-item">
                                    <i class="fas fa-chart-bar"></i> Statistiques 
                                </router-link>

                            </div>
                        </li>
                        <li class="nav-item dropdown" v-if="currentUser === 'super admin' || currentUser === 'tecnichien' || currentUser === 'user' || currentUser === 'commercial'">
                            <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link">
                                Intervention
                            </router-link>
                            <div class="dropdown-menu dropdown-menu-right" aria-labelledby="interventionDropdown">
                                <router-link to="/commercial/planifier/intervention" class="dropdown-item">
                                    <i class="fas fa-file-alt"></i> Nouvelle Intervention
                                </router-link>

                                <router-link to="/interview" class="dropdown-item">
                                    <i class="fas fa-list nav-icon"></i> Liste
                                </router-link>
                                <router-link to="/interview/statistique" class="dropdown-item">
                                    <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                                </router-link>
                            </div>
                        </li>


                        <li class="nav-item dropdown" v-if="currentUser === 'super admin' || currentUser === 'commercial' || currentUser === 'user'">
                            <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link">
                                Produit
                            </router-link>
                            <div class="dropdown-menu dropdown-menu-right" aria-labelledby="produitDropdown">
                                <router-link to="/produit/add" class="dropdown-item">
                                    <i class="fas fa-plus nav-icon"></i> Nouveau Produit
                                </router-link>

                                <router-link to="/produit" class="dropdown-item">
                                    <i class="fas fa-list nav-icon"></i> Liste
                                </router-link>
                                <router-link to="/produit/stock" class="dropdown-item">
                                    <i class="fas fa-warehouse nav-icon"></i> Stock
                                </router-link>
                                <router-link to="/produit/stocklotserie" class="dropdown-item">
                                    <i class="fas fa-boxes nav-icon"></i> Stock/Lot/Série
                                </router-link>

                                <router-link to="/produit/statistique" class="dropdown-item">
                                    <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                                </router-link>
                            </div>
                        </li>


                        <li class="nav-item dropdown" v-if="currentUser === 'super admin' || currentUser === 'user'">
                            <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link">
                                Entrepôt
                            </router-link>
                            <div class="dropdown-menu dropdown-menu-right" aria-labelledby="entrepotDropdown">
                                <router-link to="/entrepot/add" class="dropdown-item">
                                    <i class="fas fa-plus-circle nav-icon"></i> Nouvel Entrepôt
                                </router-link>
                                <router-link to="/entrepot/addproduit" class="dropdown-item">
                                    <i class="fas fa-plus-circle nav-icon"></i> Nouveau Produit </router-link>

                                <router-link to="/entrepot/mouvement" class="dropdown-item">
                                    <i class="fas fa-exchange-alt nav-icon"></i> Mouvements
                                </router-link>
                                <router-link to="/entrepot/transfert" class="dropdown-item">
                                    <i class="fas fa-exchange-alt nav-icon"></i> Transfert de stock
                                </router-link>
                                <router-link to="/entrepot/stockdate" class="dropdown-item">
                                    <i class="fas fa-calendar-alt nav-icon"></i> Stock à date
                                </router-link>
                            </div>
                        </li>


                        <li class="nav-item dropdown" v-if="currentUser === 'super admin' || currentUser === 'user'">
                            <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link">
                                Services
                            </router-link>

                            <div class="dropdown-menu dropdown-menu-right" aria-labelledby="servicesDropdown">
                                <!-- <router-link to="/services/user" class="dropdown-item">
                                    <i class="fas fa-plus nav-icon"></i> Nouveau
                                </router-link> -->
                                <router-link to="/services/list" class="dropdown-item">
                                    <i class="fas fa-list nav-icon"></i> Liste
                                </router-link>
                                <router-link to="/services/statistique" class="dropdown-item">
                                    <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                                </router-link>
                            </div>
                        </li>


                        <li class="nav-item dropdown" v-if="currentUser === 'super admin' || currentUser === 'user'">
                            <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link">
                                Bâtiments
                            </router-link>
                            <div class="dropdown-menu dropdown-menu-right" aria-labelledby="batimentsDropdown">

                                <router-link to="/building/produit" class="dropdown-item">
                                    <i class="fas fa-certificate"></i> Produit
                                </router-link>

                                <router-link to="/building/maison/individuelle" class="dropdown-item">
                                    <i class="fas fa-certificate"></i> Maison
                                </router-link>

                                <router-link to="/building/appartement" class="dropdown-item">
                                    <i class="fas fa-certificate"></i> Appartement
                                </router-link>

                                <!-- <router-link to="/attestation" class="dropdown-item">
                                    <i class="fas fa-certificate"></i> Attestations
                                </router-link>
                                <router-link to="/invoice" class="dropdown-item">
                                    <i class="fas fa-file-invoice"></i> Factures
                                </router-link>
                                <router-link to="/building" class="dropdown-item">
                                    <i class="fas fa-building"></i> Bâtiments
                                </router-link> -->
                            </div>
                        </li>


                    </ul> 
                </div>
                

                <div class="navbar-item flex-row ms-md-auto">
                    <div class="dropdown nav-item user-profile-dropdown btn-group">

                        <a v-if="!sbstrname" href="javascript:;" id="ddluser" data-bs-toggle="dropdown" aria-expanded="false"
                            class="btn dropdown-toggle btn-icon-only user nav-link">
                            <img :src="perso" alt="avatar" />
                        </a>

                        <div v-if="sbstrname" id="ddluser" data-bs-toggle="dropdown" aria-expanded="false"
                          class="avatar avatar-sm  avatar-success btn dropdown-toggle btn-icon-only user nav-link">
                            <span class="avatar-title rounded-circle">{{sbstrname}}</span>
                        </div>
                        
                        <ul class="dropdown-menu dropdown-menu-right" aria-labelledby="ddluser">
                            <li role="presentation">
                                <router-link to="/services/profile" class="dropdown-item">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-user">
                                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                        <circle cx="12" cy="7" r="4"></circle>
                                    </svg>
                                    Profil
                                </router-link>
                            </li>
                            
                           
                            <li role="presentation">
                                <router-link to="#" class="dropdown-item" @click="logout">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-log-out">
                                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                                        <polyline points="16 17 21 12 16 7"></polyline>
                                        <line x1="21" y1="12" x2="9" y2="12"></line>
                                    </svg>
                                    Deconnexion
                                </router-link>
                            </li>
                        </ul>
                    </div>
                </div>
            </header>
        </div>
        
    </div>
</template>

<script setup>
import { onMounted, ref,computed } from 'vue';
import { useRouter } from 'vue-router';
import { useStore } from 'vuex';
const store = useStore();
import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/elements/avatar.scss';
import electroImg from '../../../public/assets/photos/profil/tram-energie.jpg';
import perso from '../../../public/assets/photos/profil/drag-1.jpeg';
import { encryptData, decryptData } from '@/services/encryptionService';



const token = ref(localStorage.getItem('auth_token')); 
const user = ref(JSON.parse(localStorage.getItem('user'))); 
const router = useRouter();
// const currentUser = computed(() => store.getters['auth/currentUser']); 
const currentUser = ref('');
const sbstrname = ref({});
const showModal =ref(false);


onMounted(() => {
    initPopup();
    console.log('user',user.value);
    sbstrname.value = user.value?.name?.[0]?.toUpperCase() || user.value?.firstname?.[0]?.toUpperCase() || '';
    // console.log(sbstrname.value);
    // const currentUser = getUserFromStorage();
    // console.log('currentUser',currentUser);
    currentUser.value = user.value ? user.value.role.name :'';
    console.log('currentUser',currentUser.value);
     const selector = document.querySelector('#sidebar a[href="' + window.location.pathname + '"]');
        if (selector) {
            const ul = selector.closest('ul.collapse');
            if (ul) {
                let ele = ul.closest('li.menu').querySelectorAll('.dropdown-toggle');
                if (ele) {
                    ele = ele[0];
                    setTimeout(() => {
                        ele.click();
                    });
                }
            } else {
                selector.click();
            }
        }
});

 const toggleMobileMenu = () => {
 showModal.value=false;
        if (window.innerWidth < 991) {
            store.commit('toggleSideBar', !store.state.is_show_sidebar);
        }
};


const initPopup = () => {
    //showModal.value = new window.bootstrap.Modal(document.getElementById('subMenuModal'));
};

const toggleMode = (mode) => {
  
};

const changeLanguage = (item) => {
  
};


const logout = async () => {
  localStorage.removeItem('auth_token'); 
  localStorage.removeItem('user');
  router.push('/login');
  
};


const getUserFromStorage = () => {
  const encryptedUser = localStorage.getItem('user');
  console.log('encryptedUser',encryptedUser);
  if (encryptedUser) {
    try {
      return decryptData(encryptedUser);
    } catch (err) {
      console.error('Decryption failed:', err);
      return null;
    }
  }
  return null;
};


</script>

<style scoped>

.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.7);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;

}



.nav-submenu {
  padding: 0;
  margin: 0;
  list-style: none;
  background-color: #0e1726;
}

.menu {
  position: relative;

}

.menu .dropdown-toggle {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 100%;
  padding: 10px 15px;
  text-decoration: none;
  color: white; /* Set text color to white */
  font-weight: bold;
  background-color: #0e1726; /* Match background color of side menu */
  border: none; /* Remove border */
  border-bottom: 1px solid rgba(255, 255, 255, 0.1); /* Add subtle divider */
}

.menu .dropdown-toggle:hover {
  background-color: #15202e; /* Slightly darker hover color */
}

.menu .dropdown-toggle svg {
  transition: transform 0.3s ease;
  fill: white; /* Change arrow color to white */
}

.menu .dropdown-toggle svg.rotated {
  transform: rotate(90deg);
}

.submenu {
  padding: 0;
  margin: 0;
  list-style: none;
  background-color: #0e1726;
  border: none;
}

.submenu li {
  padding: 10px 15px;
}

.submenu li a {
  text-decoration: none;
  color: white; /* Set text color to white */
  display: block;
}

.submenu li a:hover {
  background-color: #15202e; 
}

.submenu {
  transform: translateY(-20px);
  opacity: 0;
  transition: transform 0.3s ease-in-out, opacity 0.3s ease-in-out;
}

.submenu.show {
  transform: translateY(0);
  opacity: 1;
}

@media (max-width: 991px) {
    #sidebar {
        height: 100vh !important;
        padding: 10px 0 10px 10px;
        backface-visibility: hidden;
        -webkit-backface-visibility: hidden;
        -webkit-transform: translate3d(0, 0, 0);
        background: #f1f2f3;
        background-color: #0e1726;
    }
}

</style>