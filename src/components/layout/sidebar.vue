<!-- <template>
    <div>
    <aside class="main-sidebar sidebar-dark-primary elevation-4">
    <div class="sidebar">
      
      <div class="user-panel mt-3 pb-3 mb-3 d-flex">
        <div class="image">
          <img src="/public/assets/dist/img/user4-128x128.jpg" class="img-circle elevation-2" alt="User Image">
        </div>
        <div class="info">
          <a href="#" class="d-block">Rabemiafara Ismael</a>
        </div>
      </div>
      <nav class="mt-2">
        <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
          <li class="nav-item menu-open">
            <router-link to="/" class="nav-link active">
              <p>
                Dashboard
              </p>
            </router-link>
          </li>
          <li class="nav-item">
            <router-link to="/user" class="nav-link">
              <i class="nav-icon fas fa-th"></i>
              <p>
                Utilisateur
                <span class="right badge badge-danger">New</span>
              </p>
            </router-link>
          </li>
          <li class="nav-item">
            <router-link to="#" class="nav-link">
              <i class="nav-icon fas fa-copy"></i>
              <p>
                Batiment
                <i class="fas fa-angle-left right"></i>
                <span class="badge badge-info right">6</span>
              </p>
            </router-link>
            <ul class="nav nav-treeview">
              
              <li class="nav-item">
                <router-link to="/user" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Client</p>
                </router-link>
              </li>

              <li class="nav-item">
                <router-link to="/interview" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Intervation</p>
                </router-link>
              </li>

              <li class="nav-item">
                <router-link to="/attestation" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Attestation</p>
                </router-link>
              </li>

              <li class="nav-item">
                <router-link to="/invoice" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Facture</p>
                </router-link>
              </li>

              <li class="nav-item">
                <router-link to="/building" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Bâtiment</p>
                </router-link>
              </li>
            </ul>
          </li>
        </ul>
      </nav>
      
    </div>
    
    </aside>

   <aside class="control-sidebar control-sidebar-dark">
    
  </aside>


    </div>
</template> -->

<template>
  <div>
    <aside class="main-sidebar sidebar-dark-primary elevation-4 d-flex flex-column">
      <div class="sidebar">
        <div class="user-panel mt-3 pb-3 mb-3 d-flex">
          <!-- <div class="image">
            <img src="/public/assets/dist/img/user4-128x128.jpg" class="img-circle elevation-2" alt="Image d'utilisateur">
          </div> -->
          <div class="info">
            <a href="#" class="d-block">Rabemiafara Ismaël</a>
          </div>
        </div>
        <nav class="mt-2">
          <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
            <li class="nav-item menu-open">
              
              <router-link to="/" class="nav-link active">
                <i class="nav-icon fas fa-tachometer-alt"></i>
                <p>
                  Tableau de bord
                </p>
              </router-link>
            </li>
            <li class="nav-item">
              <router-link to="/user" class="nav-link">
                <i class="fas fa-store nav-icon"></i>
                <p>
                  Commercial
                  <span class="right badge badge-danger">Nouveau</span>
                </p>
              </router-link>
              <ul class="nav nav-treeview" v-show="isMobileMenuOpen">
                 <li class="nav-item">
                  <router-link to="/user/form/add" class="nav-link">
                    <i class="fas fa-user nav-icon"></i>
                    <p>Clients</p>
                  </router-link>
                </li>
              </ul>
            </li>
            <li class="nav-item">
              <router-link to="#" class="nav-link">
                <i class="nav-icon fas fa-city"></i>
                <p>
                  Bâtiments
                  <i class="fas fa-angle-left right"></i>
                  <span class="badge badge-info right">6</span>
                </p>
              </router-link>
              <ul class="nav nav-treeview" v-show="isMobileMenuOpen">
                <!-- <li class="nav-item">
                  <router-link to="/user" class="nav-link">
                    <i class="fas fa-users nav-icon"></i>
                    <p>Clients</p>
                  </router-link>
                </li> -->
                <li class="nav-item">
                  <router-link to="/interview" class="nav-link">
                    <i class="fas fa-clipboard-check nav-icon"></i>
                    <p>Interventions</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/attestation" class="nav-link">
                    <i class="ml-2 mr-2 fas fa-certificate"></i>
                    <p>Attestations</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/invoice" class="nav-link">
                    <i class="ml-2 mr-2 fas fa-file-invoice"></i>
                    
                    <p>Factures</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/building" class="nav-link">
                    <i class="ml-2 mr-2 fas fa-building"></i>
                    <p>Bâtiments</p>
                  </router-link>
                </li>
              </ul>
            </li>
          </ul>
        </nav>
      </div>
    </aside>
  </div>
</template>


<script setup>

    
</script>
<style scoped>
@media (max-width: 768px) {
  .main-sidebar {
    width: 75px; /* Adjust width as needed */
  }

  .sidebar-icon {
    display: none; /* Hide sidebar icons on mobile */
  }

  .user-panel {
    padding: 10px; /* Reduce padding for a more compact look */
  }

  .nav-link p {
    display: none; /* Hide sidebar item text on mobile (optional) */
  }
}

</style>
