<template>
    <div>
    <aside class="main-sidebar sidebar-dark-primary elevation-4">
    <!-- Brand Logo -->
    <!-- <a href="index3.html" class="brand-link">
      <img src="../../assets/dist/img/AdminLTELogo.png" alt="AdminLTE Logo" class="brand-image img-circle elevation-3" style="opacity: .8">
      <span class="brand-text font-weight-light">AdminLTE 3</span>
    </a> -->

    <!-- Sidebar -->
    <div class="sidebar">
      <!-- Sidebar user panel (optional) -->
      <div class="user-panel mt-3 pb-3 mb-3 d-flex">
        <div class="image">
          <!-- <img src="/public/assets/dist/img/user4-128x128.jpg" class="img-circle elevation-2" alt="User Image"> -->
        </div>
        <div class="info">
          <a href="#" class="d-block">Rabemiafara Ismael</a>
        </div>
      </div>

      <!-- SidebarSearch Form -->
      <!-- <div class="form-inline">
        <div class="input-group" data-widget="sidebar-search">
          <input class="form-control form-control-sidebar" type="search" placeholder="Search" aria-label="Search">
          <div class="input-group-append">
            <button class="btn btn-sidebar">
              <i class="fas fa-search fa-fw"></i>
            </button>
          </div>
        </div>
      </div> -->

      <!-- Sidebar Menu -->
      <nav class="mt-2">
        <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
          <!-- Add icons to the links using the .nav-icon class
               with font-awesome or any other icon font library -->
          <li class="nav-item menu-open">
            <router-link to="/" class="nav-link active">
              <!-- <i class="nav-icon fas fa-tachometer-alt"></i> -->
              <p>
                Dashboard
                <!-- <i class="right fas fa-angle-left"></i> -->
              </p>
            </router-link>
            <!-- <ul class="nav nav-treeview">
              <li class="nav-item">
                <a href="./index.html" class="nav-link active">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Infomation</p>
                </a>

              </li> 
              
            </ul>
            -->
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

          <!-- <li class="nav-item">
            <router-link to="#"  class="nav-link">
              <i class="nav-icon fas fa-copy"></i>
              <p>
                Role
                <i class="fas fa-angle-left right"></i>
                
              </p>
            </router-link>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/role" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Rôle</p>
                </router-link>
              </li>

              <li class="nav-item">
                <router-link to="/permission" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Permission</p>
                </router-link>
              </li>
           
            </ul>
          </li> -->

          <!-- <li class="nav-item">
            <router-link to="#" class="nav-link">
              <i class="nav-icon fas fa-copy"></i>
              <p>
                Livre
                <i class="fas fa-angle-left right"></i>
                <span class="badge badge-info right">6</span>
              </p>
            </router-link>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/book" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Liste Livre</p>
                </router-link>
              </li>

              <li class="nav-item">
                <router-link to="/borrows" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>Emprunter</p>
                </router-link>
              </li>
            </ul>
          </li> -->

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
     

              

              <!-- <li class="nav-item">
                <router-link to="/" class="nav-link">
                  <i class="far fa-circle nav-icon"></i>
                  <p>En general</p>
                </router-link>
              </li> -->
            </ul>
          </li>
        </ul>
      </nav>
      
    </div>
    
    </aside>

   <aside class="control-sidebar control-sidebar-dark">
    
  </aside>


    </div>
</template>

<script setup>
    
</script>
