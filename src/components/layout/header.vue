<!-- <template>
  <nav class="main-header navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">

      
      <div class="navbar-brand d-flex align-items-center">
        <div class="user-panel d-flex align-items-center mr-5">
          <div class="image">
            <img :src="electroImg" class="img-circle elevation-2" alt="User Image" />
          </div>
          <div class="info ml-2">
            <a href="#" class="d-block">Tram Energie</a>
          </div>
        </div>
      </div>
      
      
      <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      
      
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav mr-auto">
          <li class="nav-item">
            <router-link to="/" class="nav-link">Accueil</router-link>
          </li>
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" id="commercialDropdown" role="button" data-toggle="dropdown">
              Commercial
            </a>
            <div class="dropdown-menu" aria-labelledby="commercialDropdown">
                <router-link to="/user/form/add" class="dropdown-item">
              <i class="fas fa-file-alt"></i> Nouvelle Proposition
            </router-link>
            <router-link to="/commercial/brouillon" class="dropdown-item">
              <i class="fas fa-edit"></i> Brouillons
            </router-link>
            <router-link to="/commercial/ouvert" class="dropdown-item">
              <i class="fas fa-folder-open"></i> En cours
            </router-link>
            <router-link to="/commercial/signe" class="dropdown-item">
              <i class="fas fa-check-circle"></i> Signé
            </router-link>
            <router-link to="/commercial/nonsigne" class="dropdown-item">
              <i class="fas fa-times-circle"></i> Non Signé
            </router-link>
            <router-link to="/commercial/facture" class="dropdown-item">
              <i class="fas fa-file-invoice"></i> Facturé
            </router-link>
            <router-link to="/user" class="dropdown-item">
              <i class="fas fa-chart-bar"></i> Statistiques
            </router-link>

            </div>
          </li>
          <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="interventionDropdown" data-toggle="dropdown"
                    aria-haspopup="true" aria-expanded="false">
                   
                    Intervention
                </a>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="interventionDropdown">
                    <router-link to="/interview/form" class="dropdown-item">
                        <i class="fas fa-plus nav-icon"></i> Nouvelle Intervention
                    </router-link>
                    <router-link to="/interview" class="dropdown-item">
                        <i class="fas fa-list nav-icon"></i> Liste
                    </router-link>
                    <router-link to="/interview/statistique" class="dropdown-item">
                        <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                    </router-link>
                </div>
            </li>


            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="produitDropdown" data-toggle="dropdown"
                    aria-haspopup="true" aria-expanded="false">
                    
                    Produit
                </a>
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


            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="entrepotDropdown" data-toggle="dropdown"
                    aria-haspopup="true" aria-expanded="false">

                    Entrepôt
                </a>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="entrepotDropdown">
                    <router-link to="/entrepot/add" class="dropdown-item">
                        <i class="fas fa-plus-circle nav-icon"></i> Nouvel Entrepôt
                    </router-link>
                    <router-link to="/entrepot/addproduit" class="dropdown-item">
                        <i class="fas fa-plus-circle nav-icon"></i> Nouveau Produit                    </router-link>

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


            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="servicesDropdown" data-toggle="dropdown"
                    aria-haspopup="true" aria-expanded="false">
                    Services
                </a>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="servicesDropdown">
                    <router-link to="/services/user" class="dropdown-item">
                        <i class="fas fa-plus nav-icon"></i> Nouveau
                    </router-link>
                    <router-link to="/services/list" class="dropdown-item">
                        <i class="fas fa-list nav-icon"></i> Liste
                    </router-link>
                    <router-link to="/services/statistique" class="dropdown-item">
                        <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                    </router-link>
                </div>
            </li>


            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="batimentsDropdown" data-toggle="dropdown"
                    aria-haspopup="true" aria-expanded="false">
                    
                    Bâtiments
                </a>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="batimentsDropdown">
                    <router-link to="/attestation" class="dropdown-item">
                        <i class="fas fa-certificate"></i> Attestations
                    </router-link>
                    <router-link to="/invoice" class="dropdown-item">
                        <i class="fas fa-file-invoice"></i> Factures
                    </router-link>
                    <router-link to="/building" class="dropdown-item">
                        <i class="fas fa-building"></i> Bâtiments
                    </router-link>
                </div>
            </li>

         
      
        </ul>

      
        <ul class="navbar-nav ml-auto">
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">
              <i class="fas fa-user"></i>
              <span v-if="currentUser">{{ currentUser.name || currentUser.email }}</span>
            </a>
            <div class="dropdown-menu dropdown-menu-right" aria-labelledby="userDropdown">
              <a class="dropdown-item" @click="logout">
                <i class="fas fa-sign-out-alt"></i> Déconnexion
              </a>
            </div>
          </li>
        </ul>
      </div>
      
    </div>
  </nav>
</template>

<style scoped>
.navbar-brand {
  display: flex;
  align-items: center;
}

.nav-link {
  transition: color 0.3s ease, background-color 0.3s ease;
}

.nav-link:hover {
  color: #007bff !important;
  background-color: #f8f9fa !important;
}

.dropdown-item {
  transition: color 0.3s ease, background-color 0.3s ease;
}

.dropdown-item:hover {
  color: #007bff !important;
  background-color: #f8f9fa !important;
}

.user-panel .image img {
  width: 40px;
  height: 40px;
  object-fit: cover;
}

.user-panel .info a {
  color: #333;
  font-weight: bold;
  transition: color 0.3s ease;
}

.user-panel .info a:hover {
  color: #007bff;
}

/* Show dropdown menu on hover */
.nav-item.dropdown:hover .dropdown-menu {
  display: block;
  opacity: 1;
  visibility: visible;
}

.dropdown-menu {
  display: none;
  opacity: 0;
  visibility: hidden;
  transition: opacity 0.3s ease, visibility 0.3s ease;
}
</style>


<script setup>
import { ref, computed } from 'vue';
import { useRouter } from 'vue-router';
import { useStore } from 'vuex';
import electroImg from '../../../public/assets/photos/profil/electro.png'; 



const store = useStore();

const token = ref(localStorage.getItem('auth_token')); 
const router = useRouter();

const currentUser = computed(() => store.getters['auth/currentUser']); 

const logout = async () => {
  localStorage.removeItem('auth_token'); 
  router.push('/login');
};
</script> -->
<!-- 
<template>
    <div>
         <div class="header-container fixed-top"> 
            <header class="header navbar navbar-expand-sm">
                <ul class="navbar-item theme-brand flex-row text-center">
                    <li class="nav-item theme-logo">
                        <router-link to="#">
                            <img :src="electroImg" class="navbar-logo" alt="logo" />
                        </router-link>
                    </li>
                    <li class="nav-item theme-text">
                        <router-link to="#" class="nav-link"> Tram Energie </router-link>
                    </li>
                </ul>
                <div class="d-none horizontal-menu">
                    <a href="javascript:void(0);" class="sidebarCollapse" data-placement="bottom"
                        @click="$store.commit('toggleSideBar', !$store.state.is_show_sidebar)">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                            class="feather feather-menu">
                            <line x1="3" y1="12" x2="21" y2="12"></line>
                            <line x1="3" y1="6" x2="21" y2="6"></line>
                            <line x1="3" y1="18" x2="21" y2="18"></line>
                        </svg>
                    </a>
                </div>
                <ul class="navbar-item flex-row ms-md-0 ms-auto">
                    <li class="nav-item align-self-center search-animated">
                        <svg @click="$store.commit('toggleSearch', !$store.state.is_show_search)"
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
                <div class="navbar-item flex-row ms-md-auto">
                    <div class="d-flex align-items-center">
                        <ul class="navbar-item theme-brand flex-row text-center">
                            <li class="nav-item">
                                <router-link to="/" class="nav-link">Accueil</router-link>
                            </li>
                            <li class="nav-item dropdown">
                                <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link" >
                                    Commercial
                            </router-link>
                                <div class="dropdown-menu" aria-labelledby="commercialDropdown">
                                    <router-link to="/user/form/add" class="dropdown-item">
                                        <i class="fas fa-file-alt"></i> Nouvelle Proposition
                                    </router-link>
                                    <router-link to="/commercial/brouillon" class="dropdown-item">
                                        <i class="fas fa-edit"></i> Brouillons
                                    </router-link>
                                    <router-link to="/commercial/en_attente" class="dropdown-item">
                                        <i class="fas fa-folder-open"></i> En attente
                                    </router-link>

                                    <router-link to="/commercial/planifier" class="dropdown-item">
                                        <i class="fas fa-folder-open"></i> Planifier
                                    </router-link>

                                    <router-link to="/commercial/installer" class="dropdown-item">
                                        <i class="fas fa-folder-open"></i> Installer
                                    </router-link>

                                    <router-link to="/commercial/factureEncours" class="dropdown-item">
                                        <i class="fas fa-folder-open"></i> Facture en cours
                                    </router-link>

                                    <router-link to="/commercial/signe" class="dropdown-item">
                                        <i class="fas fa-check-circle"></i> Signé
                                    </router-link>
                                    <router-link to="/commercial/nonsigne" class="dropdown-item">
                                        <i class="fas fa-times-circle"></i> Non Signé
                                    </router-link>
                                    <router-link to="/commercial/facture" class="dropdown-item">
                                        <i class="fas fa-file-invoice"></i> Facturé
                                    </router-link>

                                    <router-link to="/commercial/anomalie" class="dropdown-item">
                                        <i class="fas fa-folder-open"></i>Anomalie
                                    </router-link>

                                    <router-link to="/user" class="dropdown-item">
                                        <i class="fas fa-chart-bar"></i> Statistiques
                                    </router-link>

                                </div>
                            </li>
                            <li class="nav-item dropdown">
                                <router-link  to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link" >
                                    Intervention
                            </router-link>
                                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="interventionDropdown">
                                    <router-link to="/interview/form" class="dropdown-item">
                                        <i class="fas fa-plus nav-icon"></i> Nouvelle Intervention
                                    </router-link>
                                    <router-link to="/interview" class="dropdown-item">
                                        <i class="fas fa-list nav-icon"></i> Liste
                                    </router-link>
                                    <router-link to="/interview/statistique" class="dropdown-item">
                                        <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                                    </router-link>
                                </div>
                            </li>


                            <li class="nav-item dropdown">
                                <router-link  to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link" >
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


                            <li class="nav-item dropdown">
                                <router-link  to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link" >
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


                            <li class="nav-item dropdown">
                                <router-link  to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link" >
                                Services
                            </router-link>

                                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="servicesDropdown">
                                    <router-link to="/services/user" class="dropdown-item">
                                        <i class="fas fa-plus nav-icon"></i> Nouveau
                                    </router-link>
                                    <router-link to="/services/list" class="dropdown-item">
                                        <i class="fas fa-list nav-icon"></i> Liste
                                    </router-link>
                                    <router-link to="/services/statistique" class="dropdown-item">
                                        <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                                    </router-link>
                                </div>
                            </li>


                            <li class="nav-item dropdown">
                                <router-link  to="#" data-bs-toggle="dropdown" aria-expanded="false"
                                class="dropdown-toggle nav-link" >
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

                                    <router-link to="/attestation" class="dropdown-item">
                                        <i class="fas fa-certificate"></i> Attestations
                                    </router-link>
                                    <router-link to="/invoice" class="dropdown-item">
                                        <i class="fas fa-file-invoice"></i> Factures
                                    </router-link>
                                    <router-link to="/building" class="dropdown-item">
                                        <i class="fas fa-building"></i> Bâtiments
                                    </router-link> 
                                </div>
                            </li>


                        </ul>
                    </div>

                    <div class="dropdown nav-item user-profile-dropdown btn-group">
                        <a href="javascript:;" id="ddluser" data-bs-toggle="dropdown" aria-expanded="false"
                            class="btn dropdown-toggle btn-icon-only user nav-link">
                            <img :src="perso" alt="avatar" />
                        </a>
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
        <div class="sub-header-container">
            <header class="header navbar navbar-expand-sm">
                <a href="javascript:void(0);" class="sidebarCollapse" data-placement="bottom" @click="$store.commit('toggleSideBar', !$store.state.is_show_sidebar)">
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
                        class="feather feather-menu"
                    >
                        <line x1="3" y1="12" x2="21" y2="12"></line>
                        <line x1="3" y1="6" x2="21" y2="6"></line>
                        <line x1="3" y1="18" x2="21" y2="18"></line>
                    </svg>
                </a>
                <div id="breadcrumb" class="vue-portal-target"></div>
            </header>
        </div> 
        <div class="topbar-nav header navbar" role="banner">
            <nav class="topbar">
                <ul class="list-unstyled menu-categories" id="topAccordion">
                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle autodroprown">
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
                                    class="feather feather-home"
                                >
                                    <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                    <polyline points="9 22 9 12 15 12 15 22"></polyline>
                                </svg>
                                <span>dashboard</span>
                            </div>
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
                                class="feather feather-chevron-down"
                            >
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li>
                                <router-link to="/">sales </router-link>
                            </li>
                            <li>
                                <router-link to="/index2">analytics</router-link>
                            </li>
                        </ul>
                    </li>

                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle">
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
                                    class="feather feather-cpu"
                                >
                                    <rect x="4" y="4" width="16" height="16" rx="2" ry="2"></rect>
                                    <rect x="9" y="9" width="6" height="6"></rect>
                                    <line x1="9" y1="1" x2="9" y2="4"></line>
                                    <line x1="15" y1="1" x2="15" y2="4"></line>
                                    <line x1="9" y1="20" x2="9" y2="23"></line>
                                    <line x1="15" y1="20" x2="15" y2="23"></line>
                                    <line x1="20" y1="9" x2="23" y2="9"></line>
                                    <line x1="20" y1="14" x2="23" y2="14"></line>
                                    <line x1="1" y1="9" x2="4" y2="9"></line>
                                    <line x1="1" y1="14" x2="4" y2="14"></line>
                                </svg>
                                <span>apps</span>
                            </div>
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
                                class="feather feather-chevron-down"
                            >
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li><router-link to="/apps/chat">Chat</router-link></li>
                            <li><router-link to="/apps/mailbox">Mailbox</router-link></li>
                            <li><router-link to="/apps/todo-list">Todo List</router-link></li>
                            <li><router-link to="/apps/notes">Notes</router-link></li>
                            <li><router-link to="/apps/scrumboard">Scrumboard</router-link></li>
                            <li><router-link to="/apps/contacts">Contacts</router-link></li>

                            <li class="sub-sub-submenu-list">
                                <a href="javascript:;">
                                    Invoice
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
                                        class="feather feather-chevron-right"
                                    >
                                        <polyline points="9 18 15 12 9 6"></polyline>
                                    </svg>
                                </a>
                                <ul class="collapse list-unstyled sub-submenu">
                                    <li><router-link to="/apps/invoice/list">List</router-link></li>
                                    <li><router-link to="/apps/invoice/preview">Preview</router-link></li>
                                    <li><router-link to="/apps/invoice/add">Add</router-link></li>
                                    <li><router-link to="/apps/invoice/edit">Edit</router-link></li>
                                </ul>
                            </li>
                            <li><router-link to="/apps/calendar">Calendar</router-link></li>
                        </ul>
                    </li>
                </ul>
            </nav>
        </div>
    </div>
</template>

<script setup>
import { onMounted, ref,computed } from 'vue';
import { useRouter } from 'vue-router';
import { useStore } from 'vuex';
const store = useStore();
import electroImg from '../../../public/assets/photos/profil/tram-energie.jpg';
import perso from '../../../public/assets/photos/profil/drag-1.jpeg';


const token = ref(localStorage.getItem('auth_token')); 
const user = ref(JSON.parse(localStorage.getItem('user'))); 
const router = useRouter();

const currentUser = computed(() => store.getters['auth/currentUser']); 

const logout = async () => {
  localStorage.removeItem('auth_token'); 
  router.push('/login');
};

onMounted(() => {
    // console.log('user header',user.value);

    //   selectedLang.value = window.$appSetting.toggleLanguage();
    //   toggleMode();
});

const toggleMode = (mode) => {
    //   window.$appSetting.toggleMode(mode);
};

const changeLanguage = (item) => {
    //   selectedLang.value = item;
    //   window.$appSetting.toggleLanguage(item);

    //   i18n.locale.value = item.code;
};
</script> -->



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
                    <a href="javascript:void(0);" class="sidebarCollapse" data-placement="bottom" 
                    @click="$store.commit('toggleSideBar', !$store.state.is_show_sidebar)">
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
                            class="feather feather-menu"
                        >
                            <line x1="3" y1="12" x2="21" y2="12"></line>
                            <line x1="3" y1="6" x2="21" y2="6"></line>
                            <line x1="3" y1="18" x2="21" y2="18"></line>
                        </svg>
                    </a>
                </div> 

                

                <ul class="navbar-item flex-row ms-md-0 ms-auto">
                    <li class="nav-item align-self-center search-animated"
                        :class="{ 'show-search': $store.state.is_show_search }">
                        <svg @click="$store.commit('toggleSearch', !$store.state.is_show_search)"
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
               
                <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-item theme-brand flex-row text-center">
                    <li class="nav-item">
                        <router-link to="/" class="nav-link">Accueil</router-link>
                    </li>
                    <li class="nav-item dropdown">
                        <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                            class="dropdown-toggle nav-link">
                            Commercial
                        </router-link>
                        <div class="dropdown-menu" aria-labelledby="commercialDropdown">
                            <router-link to="/user/form/add" class="dropdown-item">
                                <i class="fas fa-file-alt"></i> Nouvelle Proposition
                            </router-link>
                            <router-link to="/commercial/brouillon" class="dropdown-item">
                                <i class="fas fa-edit"></i> Brouillons
                            </router-link>
                            <router-link to="/commercial/en_attente" class="dropdown-item">
                                <i class="fas fa-folder-open"></i> En attente
                            </router-link>

                            <router-link to="/commercial/planifier" class="dropdown-item">
                                <i class="fas fa-folder-open"></i> Planifier
                            </router-link>

                            <router-link to="/commercial/installer" class="dropdown-item">
                                <i class="fas fa-folder-open"></i> Installer
                            </router-link>

                            <router-link to="/commercial/factureEncours" class="dropdown-item">
                                <i class="fas fa-folder-open"></i> Facture en cours
                            </router-link>

                            <router-link to="/commercial/signe" class="dropdown-item">
                                <i class="fas fa-check-circle"></i> Signé
                            </router-link>
                            <router-link to="/commercial/nonsigne" class="dropdown-item">
                                <i class="fas fa-times-circle"></i> Non Signé
                            </router-link>
                            <router-link to="/commercial/facture" class="dropdown-item">
                                <i class="fas fa-file-invoice"></i> Facturé
                            </router-link>

                            <router-link to="/commercial/anomalie" class="dropdown-item">
                                <i class="fas fa-folder-open"></i>Anomalie
                            </router-link>

                            <router-link to="/user" class="dropdown-item">
                                <i class="fas fa-chart-bar"></i> Statistiques
                            </router-link>

                        </div>
                    </li>
                    <li class="nav-item dropdown">
                        <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                            class="dropdown-toggle nav-link">
                            Intervention
                        </router-link>
                        <div class="dropdown-menu dropdown-menu-right" aria-labelledby="interventionDropdown">
                            <router-link to="/interview/form" class="dropdown-item">
                                <i class="fas fa-plus nav-icon"></i> Nouvelle Intervention
                            </router-link>
                            <router-link to="/interview" class="dropdown-item">
                                <i class="fas fa-list nav-icon"></i> Liste
                            </router-link>
                            <router-link to="/interview/statistique" class="dropdown-item">
                                <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                            </router-link>
                        </div>
                    </li>


                    <li class="nav-item dropdown">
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


                    <li class="nav-item dropdown">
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


                    <li class="nav-item dropdown">
                        <router-link to="#" data-bs-toggle="dropdown" aria-expanded="false"
                            class="dropdown-toggle nav-link">
                            Services
                        </router-link>

                        <div class="dropdown-menu dropdown-menu-right" aria-labelledby="servicesDropdown">
                            <router-link to="/services/user" class="dropdown-item">
                                <i class="fas fa-plus nav-icon"></i> Nouveau
                            </router-link>
                            <router-link to="/services/list" class="dropdown-item">
                                <i class="fas fa-list nav-icon"></i> Liste
                            </router-link>
                            <router-link to="/services/statistique" class="dropdown-item">
                                <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                            </router-link>
                        </div>
                    </li>


                    <li class="nav-item dropdown">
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

                            <router-link to="/attestation" class="dropdown-item">
                                <i class="fas fa-certificate"></i> Attestations
                            </router-link>
                            <router-link to="/invoice" class="dropdown-item">
                                <i class="fas fa-file-invoice"></i> Factures
                            </router-link>
                            <router-link to="/building" class="dropdown-item">
                                <i class="fas fa-building"></i> Bâtiments
                            </router-link>
                        </div>
                    </li>


                </ul> 
                </div>
                

                <div class="navbar-item flex-row ms-md-auto">
                    <div class="dropdown nav-item user-profile-dropdown btn-group">

                        <!-- <a href="javascript:;" id="ddluser" data-bs-toggle="dropdown" aria-expanded="false"
                            class="btn dropdown-toggle btn-icon-only user nav-link">
                            <img :src="perso" alt="avatar" />
                        </a> -->

                        <div  id="ddluser" data-bs-toggle="dropdown" aria-expanded="false"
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
                                    Profile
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
                                    Sign Out
                                </router-link>
                            </li>
                        </ul>
                    </div>
                </div>
            </header>
        </div>
        <!--  END NAVBAR  -->
        <!--  BEGIN NAVBAR  -->
        <!-- <div class="sub-header-container">
            <header class="header navbar navbar-expand-sm">
                <a href="javascript:void(0);" class="sidebarCollapse" data-placement="bottom"
                    @click="$store.commit('toggleSideBar', !$store.state.is_show_sidebar)">
                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                        class="feather feather-menu">
                        <line x1="3" y1="12" x2="21" y2="12"></line>
                        <line x1="3" y1="6" x2="21" y2="6"></line>
                        <line x1="3" y1="18" x2="21" y2="18"></line>
                    </svg>
                </a>

                
                <div id="breadcrumb" class="vue-portal-target"></div>
            </header>
        </div> -->
        <!--  END NAVBAR  -->
        <!--  BEGIN TOPBAR  -->
        <!-- <div class="topbar-nav header navbar" role="banner">
            <nav class="topbar">
                <ul class="list-unstyled menu-categories" id="topAccordion">
                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle autodroprown">
                            <div class="">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-home">
                                    <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                                    <polyline points="9 22 9 12 15 12 15 22"></polyline>
                                </svg>
                                <span>{{ $t('dashboard') }}</span>
                            </div>
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="feather feather-chevron-down">
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li>
                                <router-link to="/"> {{ $t('sales') }} </router-link>
                            </li>
                            <li>
                                <router-link to="/index2">{{ $t('analytics') }}</router-link>
                            </li>
                        </ul>
                    </li>

                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle">
                            <div class="">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-cpu">
                                    <rect x="4" y="4" width="16" height="16" rx="2" ry="2"></rect>
                                    <rect x="9" y="9" width="6" height="6"></rect>
                                    <line x1="9" y1="1" x2="9" y2="4"></line>
                                    <line x1="15" y1="1" x2="15" y2="4"></line>
                                    <line x1="9" y1="20" x2="9" y2="23"></line>
                                    <line x1="15" y1="20" x2="15" y2="23"></line>
                                    <line x1="20" y1="9" x2="23" y2="9"></line>
                                    <line x1="20" y1="14" x2="23" y2="14"></line>
                                    <line x1="1" y1="9" x2="4" y2="9"></line>
                                    <line x1="1" y1="14" x2="4" y2="14"></line>
                                </svg>
                                <span>{{ $t('apps') }}</span>
                            </div>
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="feather feather-chevron-down">
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li><router-link to="/apps/chat">Chat</router-link></li>
                            <li><router-link to="/apps/mailbox">Mailbox</router-link></li>
                            <li><router-link to="/apps/todo-list">Todo List</router-link></li>
                            <li><router-link to="/apps/notes">Notes</router-link></li>
                            <li><router-link to="/apps/scrumboard">Scrumboard</router-link></li>
                            <li><router-link to="/apps/contacts">Contacts</router-link></li>

                            <li class="sub-sub-submenu-list">
                                <a href="javascript:;">
                                    Invoice
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-chevron-right">
                                        <polyline points="9 18 15 12 9 6"></polyline>
                                    </svg>
                                </a>
                                <ul class="collapse list-unstyled sub-submenu">
                                    <li><router-link to="/apps/invoice/list">List</router-link></li>
                                    <li><router-link to="/apps/invoice/preview">Preview</router-link></li>
                                    <li><router-link to="/apps/invoice/add">Add</router-link></li>
                                    <li><router-link to="/apps/invoice/edit">Edit</router-link></li>
                                </ul>
                            </li>
                            <li><router-link to="/apps/calendar">Calendar</router-link></li>
                        </ul>
                    </li>

                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle">
                            <div class="">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-box">
                                    <path
                                        d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z">
                                    </path>
                                    <polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline>
                                    <line x1="12" y1="22.08" x2="12" y2="12"></line>
                                </svg>
                                <span>{{ $t('components') }}</span>
                            </div>
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="feather feather-chevron-down">
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li><router-link to="/components/tabs">Tabs</router-link></li>
                            <li><router-link to="/components/accordions">Accordions</router-link></li>
                            <li><router-link to="/components/modals">Modals</router-link></li>
                            <li><router-link to="/components/cards">Cards</router-link></li>
                            <li><router-link to="/components/carousel">Carousel</router-link></li>
                            <li><router-link to="/components/countdown">Countdown</router-link></li>
                            <li><router-link to="/components/counter">Counter</router-link></li>
                            <li><router-link to="/components/sweetalert">Sweet Alerts</router-link></li>
                            <li><router-link to="/components/timeline">Timeline</router-link></li>
                            <li><router-link to="/components/notifications">Notifications</router-link></li>
                            <li><router-link to="/components/media-object">Media Object</router-link></li>
                            <li><router-link to="/components/list-group">List Group</router-link></li>
                            <li><router-link to="/components/pricing-table">Pricing Tables</router-link></li>
                            <li><router-link to="/components/lightbox"> Lightbox </router-link></li>
                        </ul>
                    </li>

                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle">
                            <div class="">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-zap">
                                    <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"></polygon>
                                </svg>
                                <span>{{ $t('ui_kit') }}</span>
                            </div>
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="feather feather-chevron-down">
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li><router-link to="/elements/alerts">Alerts</router-link></li>
                            <li><router-link to="/elements/avatar">Avatar</router-link></li>
                            <li><router-link to="/elements/badges">Badges</router-link></li>
                            <li><router-link to="/elements/breadcrumbs">Breadcrumbs</router-link></li>
                            <li><router-link to="/elements/buttons">Buttons</router-link></li>
                            <li><router-link to="/elements/buttons-group">Button Groups</router-link></li>
                            <li><router-link to="/elements/color-library">Color Library</router-link></li>
                            <li><router-link to="/elements/dropdown">Dropdown</router-link></li>
                            <li><router-link to="/elements/infobox">Infobox</router-link></li>
                            <li><router-link to="/elements/jumbotron">Jumbotron</router-link></li>
                            <li><router-link to="/elements/loader">Loader</router-link></li>
                            <li><router-link to="/elements/pagination">Pagination</router-link></li>
                            <li><router-link to="/elements/popovers">Popovers</router-link></li>
                            <li><router-link to="/elements/progress-bar">Progress Bar</router-link></li>
                            <li><router-link to="/elements/search">Search</router-link></li>
                            <li><router-link to="/elements/tooltips">Tooltips</router-link></li>
                            <li><router-link to="/elements/treeview">Treeview</router-link></li>
                            <li><router-link to="/elements/typography">Typography</router-link></li>
                        </ul>
                    </li>

                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle">
                            <div class="">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-layout">
                                    <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                    <line x1="3" y1="9" x2="21" y2="9"></line>
                                    <line x1="9" y1="21" x2="9" y2="9"></line>
                                </svg>
                                <span>{{ $t('tables') }}</span>
                            </div>
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="feather feather-chevron-down">
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li><router-link to="/tables/basic">Basic</router-link></li>
                            <li class="sub-sub-submenu-list">
                                <a href="javascript:;" class="dropdown-toggle">
                                    DataTables
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-chevron-right">
                                        <polyline points="9 18 15 12 9 6"></polyline>
                                    </svg>
                                </a>
                                <ul class="collapse list-unstyled sub-submenu">
                                    <li><router-link to="/tables/basic">Basic</router-link></li>
                                    <li><router-link to="/tables/striped">Striped Table</router-link></li>
                                    <li><router-link to="/tables/order-sorting">Order Sorting</router-link></li>
                                    <li><router-link to="/tables/multi-column">Multi Column</router-link></li>
                                    <li><router-link to="/tables/multiple-tables">Multiple Tables</router-link></li>
                                    <li><router-link to="/tables/alt-pagination">Alt. Pagination</router-link></li>
                                    <li><router-link to="/tables/custom">Custom</router-link></li>
                                    <li><router-link to="/tables/range-search">Range Search</router-link></li>
                                    <li><router-link to="/tables/export">Export</router-link></li>
                                    <li><router-link to="/tables/live-dom-ordering">Live DOM ordering</router-link></li>
                                    <li><router-link to="/tables/miscellaneous">Miscellaneous</router-link></li>
                                </ul>
                            </li>
                        </ul>
                    </li>

                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle">
                            <div class="">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-clipboard">
                                    <path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2">
                                    </path>
                                    <rect x="8" y="2" width="8" height="4" rx="1" ry="1"></rect>
                                </svg>
                                <span>{{ $t('forms') }}</span>
                            </div>
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="feather feather-chevron-down">
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li><router-link to="/forms/basic">Basic</router-link></li>
                            <li><router-link to="/forms/input-group">Input Group</router-link></li>
                            <li><router-link to="/forms/layouts">Layouts</router-link></li>
                            <li><router-link to="/forms/validation">Validation</router-link></li>
                            <li><router-link to="/forms/input-mask">Input Mask</router-link></li>
                            <li><router-link to="/forms/select2">Select2</router-link></li>
                            <li><router-link to="/forms/touchspin">TouchSpin</router-link></li>
                            <li><router-link to="/forms/checkbox-radio">Checkbox &amp; Radio</router-link></li>
                            <li><router-link to="/forms/switches">Switches</router-link></li>
                            <li><router-link to="/forms/wizards">Wizards</router-link></li>
                            <li><router-link to="/forms/file-upload">File Upload</router-link></li>
                            <li><router-link to="/forms/quill-editor">Quill Editor</router-link></li>
                            <li><router-link to="/forms/markdown-editor">Markdown Editor</router-link></li>
                            <li><router-link to="/forms/date-picker">Date &amp; Range Picker </router-link></li>
                            <li><router-link to="/forms/clipboard">Clipboard</router-link></li>
                        </ul>
                    </li>

                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle">
                            <div class="">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-file">
                                    <path d="M13 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V9z"></path>
                                    <polyline points="13 2 13 9 20 9"></polyline>
                                </svg>
                                <span>{{ $t('pages') }}</span>
                            </div>
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="feather feather-chevron-down">
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li><router-link to="/pages/helpdesk">Helpdesk</router-link></li>
                            <li><router-link to="/pages/contact-us">Contact Form</router-link></li>
                            <li><router-link to="/pages/faq">FAQ</router-link></li>
                            <li><router-link to="/pages/faq2">FAQ 2</router-link></li>
                            <li><router-link to="/pages/privacy-policy">Privacy Policy</router-link></li>
                            <li><a target="_blank" href="/pages/coming-soon">Coming Soon</a></li>
                            <li><router-link to="/pages/blank-page">Blank Page</router-link></li>
                            <li><router-link to="/pages/sample">Sample Page</router-link></li>

                            <li><router-link to="/users/profile">Profile</router-link></li>
                            <li><router-link to="/users/account-setting">Account Settings</router-link></li>
                            <li class="sub-sub-submenu-list">
                                <a href="javascript:;" class="dropdown-toggle">
                                    Error
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-chevron-right">
                                        <polyline points="9 18 15 12 9 6"></polyline>
                                    </svg>
                                </a>
                                <ul class="collapse list-unstyled sub-submenu">
                                    <li><a target="_blank" href="/pages/error404">404</a></li>
                                    <li><a target="_blank" href="/pages/error500">500</a></li>
                                    <li><a target="_blank" href="/pages/error503">503</a></li>
                                    <li><a target="_blank" href="/pages/maintenence">Maintanence</a></li>
                                </ul>
                            </li>
                            <li class="sub-sub-submenu-list">
                                <a href="javascript:;" class="dropdown-toggle">
                                    Login
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-chevron-right">
                                        <polyline points="9 18 15 12 9 6"></polyline>
                                    </svg>
                                </a>
                                <ul class="collapse list-unstyled sub-submenu">
                                    <li><a target="_blank" href="/auth/login">Login Cover</a></li>
                                    <li><a target="_blank" href="/auth/login-boxed">Login Boxed</a></li>
                                </ul>
                            </li>
                            <li class="sub-sub-submenu-list">
                                <a href="javascript:;" class="dropdown-toggle">
                                    Register
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-chevron-right">
                                        <polyline points="9 18 15 12 9 6"></polyline>
                                    </svg>
                                </a>
                                <ul class="collapse list-unstyled sub-submenu">
                                    <li><a target="_blank" href="/auth/register">Register Cover</a></li>
                                    <li><a target="_blank" href="/auth/register-boxed">Register Boxed</a></li>
                                </ul>
                            </li>

                            <li class="sub-sub-submenu-list">
                                <a href="javascript:;" class="dropdown-toggle">
                                    Password Recovery
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-chevron-right">
                                        <polyline points="9 18 15 12 9 6"></polyline>
                                    </svg>
                                </a>
                                <ul class="collapse list-unstyled sub-submenu">
                                    <li><a target="_blank" href="/auth/pass-recovery">Recover ID Cover</a></li>
                                    <li><a target="_blank" href="/auth/pass-recovery-boxed">Recover ID Boxed</a></li>
                                </ul>
                            </li>

                            <li class="sub-sub-submenu-list">
                                <a href="javascript:;" class="dropdown-toggle">
                                    Lockscreen
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-chevron-right">
                                        <polyline points="9 18 15 12 9 6"></polyline>
                                    </svg>
                                </a>
                                <ul class="collapse list-unstyled sub-submenu">
                                    <li><a target="_blank" href="/auth/lockscreen">Unlock Cover</a></li>
                                    <li><a target="_blank" href="/auth/lockscreen-boxed">Unlock Boxed</a></li>
                                </ul>
                            </li>
                        </ul>
                    </li>

                    <li class="menu single-menu">
                        <a href="javascript:;" class="dropdown-toggle">
                            <div class="">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-plus-circle">
                                    <circle cx="12" cy="12" r="10"></circle>
                                    <line x1="12" y1="8" x2="12" y2="16"></line>
                                    <line x1="8" y1="12" x2="16" y2="12"></line>
                                </svg>
                                <span>{{ $t('more') }}</span>
                            </div>
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                stroke-linejoin="round" class="feather feather-chevron-down">
                                <polyline points="6 9 12 15 18 9"></polyline>
                            </svg>
                        </a>
                        <ul class="collapse submenu list-unstyled">
                            <li><router-link to="/dragndrop">Drag and Drop</router-link></li>
                            <li><router-link to="/widgets">Widgets</router-link></li>
                            <li><router-link to="/charts/apex-chart">Charts</router-link></li>
                            <li><router-link to="/font-icons">Font Icons</router-link></li>
                            <li>
                                <a target="_blank" href="https://cork-vue.sbthemes.com"> Documentation </a>
                            </li>
                        </ul>
                    </li>
                </ul>
            </nav>
        </div> -->
        <!--  END TOPBAR  -->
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
// import { useI18n } from 'vue-i18n';
const token = ref(localStorage.getItem('auth_token')); 
const user = ref(JSON.parse(localStorage.getItem('user'))); 
const router = useRouter();
const currentUser = computed(() => store.getters['auth/currentUser']); 
const sbstrname = ref({});



// const selectedLang = ref(null);
// const countryList = ref(store.state.countryList);

// const i18n = useI18n();

onMounted(() => {
    console.log('user',user.value);
    sbstrname.value  = user.value.name[0] + user.value.firstname[0];
    console.log(sbstrname.value);

    // selectedLang.value = window.$appSetting.toggleLanguage();
    toggleMode();
});

const toggleMode = (mode) => {
    // window.$appSetting.toggleMode(mode);
};

const changeLanguage = (item) => {
    // selectedLang.value = item;
    // window.$appSetting.toggleLanguage(item);

    // i18n.locale.value = item.code;
};


const logout = async () => {
  localStorage.removeItem('auth_token'); 
  router.push('/login');
};

</script>
