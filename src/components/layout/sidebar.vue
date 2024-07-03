<!-- <template>
  <div>
    <aside class="main-sidebar sidebar-dark-primary elevation-4 d-flex flex-column">
      <div class="sidebar">
        <div class="user-panel mt-3 pb-3 mb-3 d-flex">
        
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
              <router-link to="#" class="nav-link">
                <i class="fas fa-store nav-icon"></i>
                <p>
                  Commercial
                  <i class="fas fa-angle-left right"></i>
                  <span class="right badge badge-danger">Nouveau</span>
                </p>
              </router-link>

              <ul class="nav nav-treeview" v-show="isMobileMenuOpen">
                <li class="nav-item">
                  <router-link to="/user/form/add" class="nav-link">
                    <i class="fas fa-file-alt mr-1 ml-3"></i>
                    <p>Nouvelle Proposition</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/commercial/brouillon" class="nav-link">
                    <i class="fas fa-edit mr-1 ml-3"></i>
                    <p>Brouillons</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/commercial/ouvert" class="nav-link"> <i class="fas fa-folder-open mr-1 ml-3"></i>
                    <p>En cours</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/commercial/brouillon" class="nav-link"> <i class="fas fa-check-circle mr-1 ml-3"></i>
                    <p>Signé</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/commercial/nonsigne" class="nav-link"> <i class="fas fa-times-circle mr-1 ml-3"></i>
                    <p>Non Signé</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/commercial/facture" class="nav-link"> <i class="fas fa-file-invoice mr-1 ml-3"></i>
                    <p>Facturé</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/user" class="nav-link"> <i class="fas fa-chart-bar mr-1 ml-3"></i>
                    <p>Statistiques</p>
                  </router-link>
                </li>
              </ul>

            </li>

            <li class="nav-item">
              <router-link to="#"  class="nav-link">
                <i class="fas fa-clipboard-check  nav-icon"></i>
                <p>Interventions <i class="fas fa-angle-left right"></i><span class="right badge badge-info"></span></p>
              </router-link>
              <ul class="nav nav-treeview" v-show="isMobileMenuOpen">

                <li class="nav-item">
                  <router-link to="/interview/form" class="nav-link">
                    <i class="fas fa-plus nav-icon mr-1 ml-3"></i>
                    <p>Nouvelle Intervention</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/interview" class="nav-link">
                    <i class="fas fa-list nav-icon mr-1 ml-3"></i>
                    <p>Liste</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/interview/statistique" class="nav-link">
                    <i class="fas fa-chart-bar nav-icon mr-1 ml-3"></i>
                    <p>Statistiques</p>
                  </router-link>
                </li>
              </ul>
            </li>
            
            <li class="nav-item"> 
              <router-link to="#"  class="nav-link">
                <i class="fas fa-box nav-icon"></i>
                <p>Produit <i class="fas fa-angle-left right"></i><span class="right badge badge-primary"></span></p>
              </router-link>
              <ul class="nav nav-treeview" v-show="isMobileMenuOpen">
                <li class="nav-item">
                  <router-link to="/produit" class="nav-link">
                    <i class="fas fa-list nav-icon mr-1 ml-3"></i>
                    <p>Liste</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/produit/stock" class="nav-link">
                    <i class="fas fa-warehouse nav-icon mr-1 ml-3"></i>
                    <p>Stock</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/produit/stocklotserie" class="nav-link">
                    <i class="fas fa-boxes nav-icon mr-1 ml-3"></i>
                    <p>Stock/Lot/Série</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/produit/attributvariable" class="nav-link">
                    <i class="fas fa-cog nav-icon mr-1 ml-3"></i>
                    <p>Attribut de variable</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/produit/statistique" class="nav-link">
                    <i class="fas fa-chart-bar nav-icon mr-1 ml-3"></i>
                    <p>Statistiques</p>
                  </router-link>
                </li>
              </ul>
            </li>

            <li class="nav-item">
              <router-link to="#"  class="nav-link">
                <i class="fas fa-warehouse nav-icon"></i>
                <p>Entrepôt <i class="fas fa-angle-left right"></i> <span class="right badge badge-info"></span></p>
              </router-link>
              <ul class="nav nav-treeview" v-show="isMobileMenuOpen">

                <li class="nav-item">
                  <router-link to="/entrepot/add" class="nav-link">
                    <i class="fas fa-plus-circle nav-icon mr-1 ml-3"></i>
                    <p>Nouvel Entrepôt</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/entrepot/mouvement" class="nav-link">
                    <i class="fas fa-exchange-alt nav-icon mr-1 ml-3"></i>
                    <p>Mouvements</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/entrepot/transfert" class="nav-link">
                    <i class="fas fa-exchange-alt nav-icon mr-1 ml-3"></i>
                    <p>Transfert de stock</p>
                  </router-link>
                </li>

                <li class="nav-item">
                  <router-link to="/entrepot/stockdate" class="nav-link">
                    <i class="fas fa-calendar-alt nav-icon mr-1 ml-3"></i>
                    <p>Stock à date</p>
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

                
                <li class="nav-item">
                  <router-link to="/attestation" class="nav-link">
                    <i class="ml-2 mr-2 fas fa-certificate mr-1 ml-3"></i>
                    <p>Attestations</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/invoice" class="nav-link">
                    <i class="ml-2 mr-2 fas fa-file-invoice mr-1 ml-3"></i>
                    <p>Factures</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/building" class="nav-link">
                    <i class="ml-2 mr-2 fas fa-building mr-1 ml-3"></i>
                    <p>Bâtiments</p>
                  </router-link>
                </li>
              </ul>
            </li>

            <li class="nav-item">
              <router-link to="#"  class="nav-link">
                <i class="fas fa-handshake nav-icon"></i>
                <p>Services <i class="fas fa-angle-left right"></i><span class="right badge badge-info"></span></p>
              </router-link>
              <ul class="nav nav-treeview" v-show="isMobileMenuOpen">
                <li class="nav-item">
                  <router-link to="/user/form/add" class="nav-link">
                    <i class="fas fa-plus nav-icon mr-1 ml-3"></i>
                    <p>Nouveau</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/user/form/add" class="nav-link">
                    <i class="fas fa-list nav-icon mr-1 ml-3"></i>
                    <p>Liste</p>
                  </router-link>
                </li>
                <li class="nav-item">
                  <router-link to="/user/form/add" class="nav-link">
                    <i class="fas fa-chart-bar nav-icon mr-1 ml-3"></i>
                    <p>Statistiques</p>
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


</script> -->


<template>
  <!--  BEGIN SIDEBAR  -->
  <div class="sidebar-wrapper sidebar-theme">
      <nav ref="menu" id="sidebar">
          <div class="shadow-bottom"></div>

          <perfect-scrollbar class="list-unstyled menu-categories" tag="ul" :options="{ wheelSpeed: 0.5, swipeEasing: !0, minScrollbarLength: 40, maxScrollbarLength: 300, suppressScrollX: true }">

<!--

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#app-service" aria-controls="app-service" aria-expanded="false">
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
                          <span>Service</span>
                      </div>
                      <div>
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
                      </div>
                  </a>
                  <ul id="app-service" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <a class="dropdown-toggle" href="#service" data-bs-parent="#service" data-bs-toggle="collapse" role="button" aria-expanded="false">
                              Service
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

                          <ul id="service" class="collapse list-unstyled sub-submenu">
                              <li>
                                  <router-link to="/service/list" @click="toggleMobileMenu">Liste</router-link>
                              </li>
                              <li>
                                  <router-link to="/service/add" @click="toggleMobileMenu">Ajouter</router-link>
                              </li>
                          </ul>
                      </li>
                      <li>
                          <a class="dropdown-toggle" href="#partnaire-service" data-bs-parent="#partnaire-service" data-bs-toggle="collapse" role="button" aria-expanded="false">
                              Partenaires Services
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

                          <ul id="partnaire-service" class="collapse list-unstyled sub-submenu">
                              <li>
                                  <router-link to="/partenaire/service/list" @click="toggleMobileMenu">Liste</router-link>
                              </li>
                              <li>
                                  <router-link to="/partenaire/service/add" @click="toggleMobileMenu">Ajouter</router-link>
                              </li>

                          </ul>
                      </li>

                      <li>
                          <a class="dropdown-toggle" href="#typeservice" data-bs-parent="#partnaire-service" data-bs-toggle="collapse" role="button" aria-expanded="false">
                              Type  Services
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

                          <ul id="typeservice" class="collapse list-unstyled sub-submenu">
                              <li>
                                  <router-link to="/typeservice/list" @click="toggleMobileMenu">Liste</router-link>
                              </li>
                              <li>
                                  <router-link to="/typeservice/add" @click="toggleMobileMenu">Ajouter</router-link>
                              </li>

                          </ul>
                      </li>

                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#voyageur" aria-controls="voyageur" aria-expanded="false">
                      <div class="">
                          <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-navigation" data-v-c66cbe98=""><polygon points="3 11 22 2 13 21 11 13 3 11"></polygon></svg>
                          <span>Voyageur</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="voyageur" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/voyageur/list" @click="toggleMobileMenu">Liste</router-link>
                      </li>
                      <li>
                          <router-link to="/voyageur/add" @click="toggleMobileMenu">Ajouter</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#mode-payment" aria-controls="mode-payment" aria-expanded="false">
                      <div class="">
                      <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-credit-card" data-v-c66cbe98=""><rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect><line x1="1" y1="10" x2="23" y2="10"></line></svg>
                          <span>Mode de paiement</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="mode-payment" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/modepayment/list" @click="toggleMobileMenu">Liste</router-link>
                      </li>
                      <li>
                          <router-link to="/modepayment/add" @click="toggleMobileMenu">Ajouter</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#memberclub" aria-controls="memberclub" aria-expanded="false">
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
                              class="feather feather-memberclub"
                          >
                              <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                              <circle cx="9" cy="7" r="4"></circle>
                              <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                              <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                          </svg>
                          <span>Membre Club</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="memberclub" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/memberclub/list" @click="toggleMobileMenu">Liste</router-link>
                      </li>
                      <li>
                          <router-link to="/memberclub/add" @click="toggleMobileMenu">Ajouter</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#siege" aria-controls="memberclub" aria-expanded="false">
                      <div class="">
                          <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-minus-square" data-v-c66cbe98=""><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect><line x1="8" y1="12" x2="16" y2="12"></line></svg>
                          <span>Siege</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="siege" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/siege/list" @click="toggleMobileMenu">Liste</router-link>
                      </li>
                      <li>
                          <router-link to="/siege/add" @click="toggleMobileMenu">Ajouter</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#plane" aria-controls="memberclub" aria-expanded="false">
                      <div class="">
                          <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-send __web-inspector-hide-shortcut__" data-v-c66cbe98=""><line x1="22" y1="2" x2="11" y2="13"></line><polygon points="22 2 15 22 11 13 2 9 22 2"></polygon></svg>
                          <span>Avion</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="plane" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/plane/list" @click="toggleMobileMenu">Liste</router-link>
                      </li>
                      <li>
                          <router-link to="/plane/add" @click="toggleMobileMenu">Ajouter</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#flight-program" aria-controls="flight-program" aria-expanded="false">
                      <div class="">
                          <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-pocket" data-v-c66cbe98=""><path d="M4 3h16a2 2 0 0 1 2 2v6a10 10 0 0 1-10 10A10 10 0 0 1 2 11V5a2 2 0 0 1 2-2z"></path><polyline points="8 10 12 14 16 10"></polyline></svg>
                          <span>Vol programmé et Type de Vol</span>
                      </div>
                      <div>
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
                      </div>
                  </a>
                  <ul id="flight-program" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <a class="dropdown-toggle" href="#vol" data-bs-parent="#vol" data-bs-toggle="collapse" role="button" aria-expanded="false">
                              Type de Vol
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

                          <ul id="vol" class="collapse list-unstyled sub-submenu">
                              <li>
                                  <router-link to="/vol/list" @click="toggleMobileMenu">Liste</router-link>
                              </li>
                              <li>
                                  <router-link to="/vol/add" @click="toggleMobileMenu">Ajouter</router-link>
                              </li>
                          </ul>
                      </li>
                      <li>
                          <a class="dropdown-toggle" href="#vol-program" data-bs-parent="#vol-program" data-bs-toggle="collapse" role="button" aria-expanded="false">
                              Vol programmé
                          </a>

                          <ul id="vol-program" class="collapse list-unstyled sub-submenu">
                              <li>
                                  <router-link to="/volprogramme/list" @click="toggleMobileMenu">Liste</router-link>
                              </li>
                              <li>
                                  <router-link to="/volprogramme/add" @click="toggleMobileMenu">Ajouter</router-link>
                              </li>

                          </ul>
                      </li>

                  </ul>
              </li>

               <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#reservation" aria-controls="memberclub" aria-expanded="false">
                      <div class="">
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-grid" data-v-c66cbe98=""><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                          <span>Reservation</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="reservation" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/reservation/list" @click="toggleMobileMenu">Liste</router-link>
                      </li>
                      <li>
                          <router-link to="/reservation/add" @click="toggleMobileMenu">Ajouter</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#user" aria-controls="memberclub" aria-expanded="false">
                      <div class="">
                      <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-user" data-v-c66cbe98=""><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                          <span>Utilisateur</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="user" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/user/list" @click="toggleMobileMenu">Liste</router-link>
                      </li>
                      <li>
                          <router-link to="/user/add" @click="toggleMobileMenu">Ajouter</router-link>
                      </li>
                  </ul>
              </li>

               <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#aeroport" aria-controls="memberclub" aria-expanded="false">
                      <div class="">
                      <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-user" data-v-c66cbe98=""><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                          <span>Aeroport</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="aeroport" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/airport" @click="toggleMobileMenu">Liste</router-link>
                      </li>
                      <li>
                          <router-link to="/airport/add" @click="toggleMobileMenu">Ajouter</router-link>
                      </li>
                  </ul>
              </li>



-->


              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#dashboard" aria-controls="dashboard" aria-expanded="false">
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
                          <span>{{ $t('dashboard') }}</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="dashboard" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/" @click="toggleMobileMenu">
                              {{ $t('sales') }}
                          </router-link>
                      </li>
                      <li>
                          <router-link to="/index2" @click="toggleMobileMenu">
                              {{ $t('analytics') }}
                          </router-link>
                      </li>
                  </ul>
              </li>


              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#apps" aria-controls="apps" aria-expanded="false">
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
                          <span>{{ $t('apps') }}</span>
                      </div>
                      <div>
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
                      </div>
                  </a>
                  <ul id="apps" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/apps/chat" @click="toggleMobileMenu">Chat</router-link>
                      </li>
                      <li>
                          <router-link to="/apps/mailbox" @click="toggleMobileMenu">Mailbox</router-link>
                      </li>
                      <li>
                          <router-link to="/apps/todo-list" @click="toggleMobileMenu">Todo List</router-link>
                      </li>
                      <li>
                          <router-link to="/apps/notes" @click="toggleMobileMenu">Notes</router-link>
                      </li>
                      <li>
                          <router-link to="/apps/scrumboard" @click="toggleMobileMenu">Scrumboard</router-link>
                      </li>
                      <li>
                          <router-link to="/apps/contacts" @click="toggleMobileMenu">Contacts</router-link>
                      </li>
                      <li>
                          <a class="dropdown-toggle" href="#appInvoice" data-bs-parent="#apps" data-bs-toggle="collapse" role="button" aria-expanded="false">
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

                          <ul id="appInvoice" class="collapse list-unstyled sub-submenu">
                              <li>
                                  <router-link to="/apps/invoice/list" @click="toggleMobileMenu">List</router-link>
                              </li>
                              <li>
                                  <router-link to="/apps/invoice/preview" @click="toggleMobileMenu">Preview</router-link>
                              </li>
                              <li>
                                  <router-link to="/apps/invoice/add" @click="toggleMobileMenu">Add</router-link>
                              </li>
                              <li>
                                  <router-link to="/apps/invoice/edit" @click="toggleMobileMenu">Edit</router-link>
                              </li>
                          </ul>
                      </li>
                      <li>
                          <router-link to="/apps/calendar" @click="toggleMobileMenu">Calendar</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#components" aria-controls="components" aria-expanded="false">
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
                              class="feather feather-box"
                          >
                              <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
                              <polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline>
                              <line x1="12" y1="22.08" x2="12" y2="12"></line>
                          </svg>
                          <span>{{ $t('components') }}</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="components" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/components/tabs" @click="toggleMobileMenu">Tabs</router-link>
                      </li>
                      <li>
                          <router-link to="/components/accordions" @click="toggleMobileMenu">Accordions</router-link>
                      </li>
                      <li>
                          <router-link to="/components/modals" @click="toggleMobileMenu">Modals</router-link>
                      </li>
                      <li>
                          <router-link to="/components/cards" @click="toggleMobileMenu">Cards</router-link>
                      </li>
                      <li>
                          <router-link to="/components/carousel" @click="toggleMobileMenu">Carousel</router-link>
                      </li>
                      <li>
                          <router-link to="/components/countdown" @click="toggleMobileMenu">Countdown</router-link>
                      </li>
                      <li>
                          <router-link to="/components/counter" @click="toggleMobileMenu">Counter</router-link>
                      </li>
                      <li>
                          <router-link to="/components/sweetalert" @click="toggleMobileMenu">Sweet Alerts</router-link>
                      </li>
                      <li>
                          <router-link to="/components/timeline" @click="toggleMobileMenu">Timeline</router-link>
                      </li>
                      <li>
                          <router-link to="/components/notifications" @click="toggleMobileMenu">Notifications</router-link>
                      </li>
                      <li>
                          <router-link to="/components/media-object" @click="toggleMobileMenu">Media Object</router-link>
                      </li>
                      <li>
                          <router-link to="/components/list-group" @click="toggleMobileMenu">List Group</router-link>
                      </li>
                      <li>
                          <router-link to="/components/pricing-table" @click="toggleMobileMenu">Pricing Tables</router-link>
                      </li>
                      <li>
                          <router-link to="/components/lightbox" @click="toggleMobileMenu">Lightbox </router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#elements" aria-controls="elements" aria-expanded="false">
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
                              class="feather feather-zap"
                          >
                              <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"></polygon>
                          </svg>
                          <span>{{ $t('elements') }}</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="elements" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/elements/alerts" @click="toggleMobileMenu">Alerts</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/avatar" @click="toggleMobileMenu">Avatar</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/badges" @click="toggleMobileMenu">Badges</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/breadcrumbs" @click="toggleMobileMenu">Breadcrumbs</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/buttons" @click="toggleMobileMenu">Buttons</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/buttons-group" @click="toggleMobileMenu">Button Groups</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/color-library" @click="toggleMobileMenu">Color Library</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/dropdown" @click="toggleMobileMenu">Dropdown</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/infobox" @click="toggleMobileMenu">Infobox</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/jumbotron" @click="toggleMobileMenu">Jumbotron</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/loader" @click="toggleMobileMenu">Loader</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/pagination" @click="toggleMobileMenu">Pagination</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/popovers" @click="toggleMobileMenu">Popovers</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/progress-bar" @click="toggleMobileMenu">Progress Bar</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/search" @click="toggleMobileMenu">Search</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/tooltips" @click="toggleMobileMenu">Tooltips</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/treeview" @click="toggleMobileMenu">Treeview</router-link>
                      </li>
                      <li>
                          <router-link to="/elements/typography" @click="toggleMobileMenu">Typography</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <router-link to="/font-icons" class="dropdown-toggle" @click="toggleMobileMenu">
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
                              class="feather feather-target"
                          >
                              <circle cx="12" cy="12" r="10"></circle>
                              <circle cx="12" cy="12" r="6"></circle>
                              <circle cx="12" cy="12" r="2"></circle>
                          </svg>
                          <span>{{ $t('font_icons') }}</span>
                      </div>
                  </router-link>
              </li>

              <li class="menu">
                  <router-link to="/widgets" class="dropdown-toggle" @click="toggleMobileMenu">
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
                              class="feather feather-airplay"
                          >
                              <path d="M5 17H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2h-1"></path>
                              <polygon points="12 15 17 21 7 21 12 15"></polygon>
                          </svg>
                          <span>{{ $t('widgets') }}</span>
                      </div>
                  </router-link>
              </li>



              <li class="menu">
                  <router-link to="/tables" class="dropdown-toggle" @click="toggleMobileMenu">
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
                              class="feather feather-layout"
                          >
                              <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                              <line x1="3" y1="9" x2="21" y2="9"></line>
                              <line x1="9" y1="21" x2="9" y2="9"></line>
                          </svg>
                          <span>tables</span>
                      </div>
                  </router-link>
              </li>


              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#datatables" aria-controls="datatables" aria-expanded="false">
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
                              class="feather feather-layers"
                          >
                              <polygon points="12 2 2 7 12 12 22 7 12 2"></polygon>
                              <polyline points="2 17 12 22 22 17"></polyline>
                              <polyline points="2 12 12 17 22 12"></polyline>
                          </svg>
                          <span>datatables</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="datatables" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/tables/basic" @click="toggleMobileMenu">Basic</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/striped" @click="toggleMobileMenu">Striped Table</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/order-sorting" @click="toggleMobileMenu">Order Sorting</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/multi-column" @click="toggleMobileMenu">Multi Column</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/multiple-tables" @click="toggleMobileMenu">Multiple Tables</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/alt-pagination" @click="toggleMobileMenu">Alt. Pagination</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/custom" @click="toggleMobileMenu">Custom</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/range-search" @click="toggleMobileMenu">Range Search</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/export" @click="toggleMobileMenu">Export</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/live-dom-ordering" @click="toggleMobileMenu">Live DOM ordering</router-link>
                      </li>
                      <li>
                          <router-link to="/tables/miscellaneous" @click="toggleMobileMenu">Miscellaneous</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#forms" aria-controls="forms" aria-expanded="false">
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
                              class="feather feather-clipboard"
                          >
                              <path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"></path>
                              <rect x="8" y="2" width="8" height="4" rx="1" ry="1"></rect>
                          </svg>
                          <span>{{ $t('forms') }}</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="forms" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/forms/basic" @click="toggleMobileMenu">Basic</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/input-group" @click="toggleMobileMenu">Input Group</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/layouts" @click="toggleMobileMenu">Layouts</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/validation" @click="toggleMobileMenu">Validation</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/input-mask" @click="toggleMobileMenu">Input Mask</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/select2" @click="toggleMobileMenu">Select2</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/touchspin" @click="toggleMobileMenu">TouchSpin</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/checkbox-radio" @click="toggleMobileMenu">Checkbox &amp; Radio</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/switches" @click="toggleMobileMenu">Switches</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/wizards" @click="toggleMobileMenu">Wizards</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/file-upload" @click="toggleMobileMenu">File Upload</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/quill-editor" @click="toggleMobileMenu">Quill Editor</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/markdown-editor" @click="toggleMobileMenu">Markdown Editor</router-link>
                      </li>
                      <li>
                          <router-link to="/forms/date-picker" @click="toggleMobileMenu">Date &amp; Range Picker </router-link>
                      </li>
                      <li>
                          <router-link to="/forms/clipboard" @click="toggleMobileMenu">Clipboard</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#users" aria-controls="users" aria-expanded="false">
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
                              class="feather feather-users"
                          >
                              <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                              <circle cx="9" cy="7" r="4"></circle>
                              <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                              <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                          </svg>
                          <span>{{ $t('users') }}</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="users" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/users/profile" @click="toggleMobileMenu">Profile</router-link>
                      </li>
                      <li>
                          <router-link to="/users/account-setting" @click="toggleMobileMenu">Account Settings</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#pages" aria-controls="pages" aria-expanded="false">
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
                              class="feather feather-file"
                          >
                              <path d="M13 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V9z"></path>
                              <polyline points="13 2 13 9 20 9"></polyline>
                          </svg>
                          <span>{{ $t('pages') }}</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="pages" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li>
                          <router-link to="/pages/helpdesk" @click="toggleMobileMenu">Helpdesk</router-link>
                      </li>
                      <li>
                          <router-link to="/pages/contact-us" @click="toggleMobileMenu">Contact Form</router-link>
                      </li>
                      <li>
                          <router-link to="/pages/faq" @click="toggleMobileMenu">FAQ</router-link>
                      </li>
                      <li>
                          <router-link to="/pages/faq2" @click="toggleMobileMenu">FAQ 2</router-link>
                      </li>
                      <li>
                          <router-link to="/pages/privacy-policy" @click="toggleMobileMenu">Privacy Policy</router-link>
                      </li>
                      <li @click="toggleMobileMenu"><a target="_blank" href="/pages/coming-soon">Coming Soon</a></li>

                      <li>
                          <a class="dropdown-toggle" href="#pages-error" data-bs-parent="#pages" data-bs-toggle="collapse" role="button" aria-expanded="false">
                              Error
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

                          <ul id="pages-error" class="collapse list-unstyled sub-submenu">
                              <li @click="toggleMobileMenu"><a target="_blank" href="/pages/error404">404</a></li>
                              <li @click="toggleMobileMenu"><a target="_blank" href="/pages/error500">500</a></li>
                              <li @click="toggleMobileMenu"><a target="_blank" href="/pages/error503">503</a></li>
                              <li @click="toggleMobileMenu"><a target="_blank" href="/pages/maintenence">Maintanence</a></li>
                          </ul>
                      </li>

                      <li>
                          <router-link to="/pages/blank-page" @click="toggleMobileMenu">Blank Page</router-link>
                      </li>
                      <li>
                          <router-link to="/pages/sample" @click="toggleMobileMenu">Sample Page</router-link>
                      </li>
                  </ul>
              </li>

              <li class="menu">
                  <a class="dropdown-toggle" data-bs-toggle="collapse" data-bs-target="#authentication" aria-controls="authentication" aria-expanded="false">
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
                              class="feather feather-lock"
                          >
                              <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                              <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                          </svg>
                          <span>{{ $t('authentication') }}</span>
                      </div>
                      <div>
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
                      </div>
                  </a>

                  <ul id="authentication" class="collapse submenu list-unstyled" data-bs-parent="#sidebar">
                      <li @click="toggleMobileMenu"><a target="_blank" href="/auth/login-boxed">Login Boxed</a></li>
                      <li @click="toggleMobileMenu"><a target="_blank" href="/auth/register-boxed">Register Boxed</a></li>
                      <li @click="toggleMobileMenu"><a target="_blank" href="/auth/lockscreen-boxed">Unlock Boxed</a></li>
                      <li @click="toggleMobileMenu"><a target="_blank" href="/auth/pass-recovery-boxed">Recover ID Boxed</a></li>
                      <li @click="toggleMobileMenu"><a target="_blank" href="/auth/login">Login Cover</a></li>
                      <li @click="toggleMobileMenu"><a target="_blank" href="/auth/register">Register Cover</a></li>
                      <li @click="toggleMobileMenu"><a target="_blank" href="/auth/lockscreen">Unlock Cover</a></li>
                      <li @click="toggleMobileMenu"><a target="_blank" href="/auth/pass-recovery">Recover ID Cover</a></li>
                  </ul>
              </li>

              <li class="menu">
                  <router-link to="/dragndrop" class="dropdown-toggle" @click="toggleMobileMenu">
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
                              class="feather feather-move"
                          >
                              <polyline points="5 9 2 12 5 15"></polyline>
                              <polyline points="9 5 12 2 15 5"></polyline>
                              <polyline points="15 19 12 22 9 19"></polyline>
                              <polyline points="19 9 22 12 19 15"></polyline>
                              <line x1="2" y1="12" x2="22" y2="12"></line>
                              <line x1="12" y1="2" x2="12" y2="22"></line>
                          </svg>
                          <span>{{ $t('drag_and_drop') }}</span>
                      </div>
                  </router-link>
              </li>

              <li class="menu">
                  <router-link to="/charts/apex-chart" class="dropdown-toggle" @click="toggleMobileMenu">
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
                              class="feather feather-pie-chart"
                          >
                              <path d="M21.21 15.89A10 10 0 1 1 8 2.83"></path>
                              <path d="M22 12A10 10 0 0 0 12 2v10z"></path>
                          </svg>
                          <span>{{ $t('charts') }}</span>
                      </div>
                  </router-link>
              </li>

              <li class="menu" @click="toggleMobileMenu">
                  <a target="_blank" href="https://cork-vue.sbthemes.com" aria-expanded="false" class="dropdown-toggle">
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
                              class="feather feather-book"
                          >
                              <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                              <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                          </svg>
                          <span>{{ $t('documentation') }}</span>
                      </div>
                  </a>
              </li>


          </perfect-scrollbar>
      </nav>
  </div>
  <!--  END SIDEBAR  -->
</template>

<script setup>
  import { onMounted, ref } from 'vue';
  import { useStore } from 'vuex';
  const store = useStore();

  const menu_collapse = ref('dashboard');

  onMounted(() => {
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
      if (window.innerWidth < 991) {
          store.commit('toggleSideBar', !store.state.is_show_sidebar);
      }
  };
</script>
