
<template>
  <div>
    <nav class="main-header navbar navbar-expand navbar-white navbar-light">
      <ul class="navbar-nav">
        <li class="nav-item d-none d-sm-inline-block">
          <router-link to="/user" class="nav-link">Commercial</router-link>
        </li>
        <li class="nav-item d-none d-sm-inline-block">
          <router-link to="/interview" class="nav-link">Intervention</router-link>
        </li>
        <li class="nav-item d-none d-md-inline-block">
          <router-link to="/attestation" class="nav-link">Attestation sur l'honneur</router-link>
        </li>
        <li class="nav-item d-md-none dropdown mobile-menu-item">
            <a data-v-b6b49adf="" class="nav-link dropdown-toggle" href="#" id="mobileDropdown" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
            <i data-v-b6b49adf="" class="fas fa-chevron-down"></i>
          </a>
          <div class="dropdown-menu dropdown-menu-center" aria-labelledby="mobileDropdown">
            <router-link to="/user" class="dropdown-item">Commercial</router-link>
            <router-link to="/interview" class="dropdown-item">Intervention</router-link>
            <router-link to="/attestation" class="dropdown-item">Attestation sur l'honneur</router-link>
            <router-link to="/invoice" class="dropdown-item">Facture</router-link>
            <router-link to="/building" class="dropdown-item">Bâtiment</router-link>
          </div>
        </li>
        <li class="nav-item d-none d-md-inline-block">
          <router-link to="/invoice" class="nav-link">Facture</router-link>
        </li>
        <li class="nav-item d-none d-md-inline-block">
          <router-link to="/building" class="nav-link">Bâtiment</router-link>
        </li>
      </ul>

      <ul class="navbar-nav ml-auto">
        
        <li class="nav-item dropdown">
          <a class="nav-link" data-toggle="dropdown" href="#">
            <i class="far fa-bell"></i>
            <span class="badge badge-info navbar-badge">1</span>
          </a>
          <div class="dropdown-menu dropdown-menu-lg dropdown-menu-right">
            <span class="dropdown-item dropdown-header">1 Notifications</span>
            <div class="dropdown-divider"></div>
            <a href="#" class="dropdown-item">
              <i class="fas fa-envelope mr-2"></i> 4 Nouvelle Bâtiment
              <span class="float-right text-muted text-sm">3 mins</span>
            </a>
          </div>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="userDropdown" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
            <i class="fas fa-user"></i>
            <span v-if="currentUser">{{ currentUser.name || currentUser.email }}</span>
          </a>
          <div class="dropdown-menu dropdown-menu-right" aria-labelledby="userDropdown">
            <a class="dropdown-item" @click="logout">
              <i class="fas fa-sign-out-alt"></i> Déconnexion
            </a>
          </div>
        </li>
        <li class="nav-item">
          <a class="nav-link" data-widget="pushmenu" href="#" role="button"><i class="fas fa-bars"></i></a>
        </li>
      </ul>
    </nav>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue';
import { useRouter } from 'vue-router';
import { useStore } from 'vuex';

const store = useStore();

const token = ref(localStorage.getItem('auth_token')); // Initial token from localStorage
const router = useRouter();

const currentUser = computed(() => store.getters['auth/currentUser']); // Use Vuex getter

const logout = async () => {
  localStorage.removeItem('auth_token'); // Clear token on logout
  router.push('/login');
};
</script>

<style scoped>

.nav-link.dropdown-toggle {
  position: relative; /* Enable positioning for the indicator */
}

.nav-link.dropdown-toggle:after {
  content: ""; /* Empty content to create an element */
  position: absolute;
  top: 50%; /* Center the indicator vertically */
  right: 10px; /* Position the indicator to the right */
  transform: translateY(-50%); /* Align with the text */
  border-width: 0 3px 3px 0; /* Create a triangle shape */
  border-style: solid;
  border-color: #ccc; /* Adjust color as needed */
}

.nav-link.dropdown-toggle.show:after {
  /* Style the indicator when the dropdown is open */
  transform: translateY(-50%) rotate(180deg); /* Rotate the triangle down */
}


.navbar-nav {
  flex-direction: row;
}

.navbar-nav .nav-item {
  margin-left: 0.5rem;
}

.nav-item .dropdown-menu {
  min-width: 10rem;
}

@media (max-width: 768px) {
  
  .navbar-nav.ml-auto {
    flex-direction: row;
  }

  .navbar-nav.ml-auto .nav-item {
    margin-left: 0;
  }


  .dropdown-menu-center {
    left: 248% !important;
    transform: translateX(-50%) !important;
  }
  .dropdown-item {
    max-width: 200px; /* Adjust as needed */
    white-space: nowrap; /* Prevent wrapping initially */
    overflow: hidden; /* Hide excess content */
    text-overflow: ellipsis; /* Add ellipsis (...) for overflow */
  }

  .dropdown-menu.dropdown-menu-right {
    font-size: 0.8rem; /* Adjust font size for mobile */
    padding: 0.5rem 1rem; /* Reduce padding for compactness */
  }

  .dropdown-menu.dropdown-menu-right .dropdown-item .fas.fa-sign-out-alt {
    font-size: 0.7rem; /* Adjust icon size (optional) */
  }

 
}

.bars_pushmenu {
  order: -1; /* Move the push menu icon to the start on mobile */
}



</style>
