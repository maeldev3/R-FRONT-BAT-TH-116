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
                    <!-- <a href="javascript:void(0);" class="sidebarCollapse" data-placement="bottom" 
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
                    </a> -->

                    <a href="javascript:void(0);" role="button" class="sidebarCollapse navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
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


               
                <div class="collapse navbar-collapse" id="navbarNav">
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
onMounted(() => {
    console.log('user',user.value);
    sbstrname.value = user.value?.name?.[0]?.toUpperCase() || user.value?.firstname?.[0]?.toUpperCase() || '';
    // console.log(sbstrname.value);
    // const currentUser = getUserFromStorage();
    // console.log('currentUser',currentUser);
    currentUser.value = user.value ? user.value.role.name :'';
    console.log('currentUser',currentUser.value);


});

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


// const user = getUserFromStorage();
// if (user) {
//   store.commit('setUser', user);
// }

</script>
<style scoped>


</style>