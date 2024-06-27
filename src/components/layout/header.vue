<template>
  <nav class="main-header navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">

      <!-- Navbar Brand -->
      <div class="navbar-brand d-flex align-items-center">
        <div class="user-panel d-flex align-items-center mr-5">
          <div class="image">
            <!-- <img src="https://via.placeholder.com/150" class="img-circle elevation-2" alt="User Image"> -->
            <!-- <img src="@/assets/dist/img/logo-electro.png" class="img-circle elevation-2" alt="User Image"> -->
            <img :src="electroImg" class="img-circle elevation-2" alt="User Image" />

          </div>
          <div class="info ml-2">
            <a href="#" class="d-block">Tram Energie</a>
          </div>
        </div>
      </div>
      
      <!-- Navbar Toggler -->
      <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      
      <!-- Navbar Links -->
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

            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="servicesDropdown" data-toggle="dropdown"
                    aria-haspopup="true" aria-expanded="false">
                    Services
                </a>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="servicesDropdown">
                    <router-link to="/user/form/add" class="dropdown-item">
                        <i class="fas fa-plus nav-icon"></i> Nouveau
                    </router-link>
                    <router-link to="/user/form/add" class="dropdown-item">
                        <i class="fas fa-list nav-icon"></i> Liste
                    </router-link>
                    <router-link to="/user/form/add" class="dropdown-item">
                        <i class="fas fa-chart-bar nav-icon"></i> Statistiques
                    </router-link>
                </div>
            </li>
      
        </ul>

        <!-- Right-aligned Menu -->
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



<!-- <style scoped>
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
</style> -->

<script setup>
import { ref, computed } from 'vue';
import { useRouter } from 'vue-router';
import { useStore } from 'vuex';
import electroImg from '../../../public/assets/photos/profil/electro.png'; // Adjust the path if necessary



const store = useStore();

const token = ref(localStorage.getItem('auth_token')); // Initial token from localStorage
const router = useRouter();

const currentUser = computed(() => store.getters['auth/currentUser']); // Use Vuex getter

const logout = async () => {
  localStorage.removeItem('auth_token'); // Clear token on logout
  router.push('/login');
};
</script>
