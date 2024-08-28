import { createRouter, createWebHistory } from "vue-router";
import store from "../store";
const routes = [
  //dashboard
  {
    path: "/",
    name: "Home",
    component: () =>
    import(/* webpackChunkName: "index2" */ "../views/index.vue"),
    // meta: { requiresPermission: 'manage books' }
  },
  {
    path: "/dashboard",
    name: "dashboard",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/index.vue"),
      // meta: { requiresPermission: 'manage books' }
  },
  {
    path: "/login",
    name: "login",
    meta: { public: true } ,
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/auth/login.vue"),
  },
  {
     path: '/reset-password/token',
    name: 'ResetPassword',
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/auth/reset-password.vue"),
  },
  {
    path: "/forgot-password",
    name: "forgot-password",
    meta: { public: true } ,
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/auth/forgot-password.vue"),
  },
  {
    path: "/register",
    name: "register",
    meta: { public: true } ,
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/auth/register.vue"),
  },

  {
    path: "/user",
    name: "user",
    meta: {
      layout: "app",
    },
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/user/index.vue"),
  },

  {
    path: "/role",
    name: "role",
    meta: {
      layout: "app",
    },
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/role/role.vue"),
  },

  {
    path: "/permission",
    name: "permission",
    meta: {
      layout: "app",
    },
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/role/permission.vue"),
  },

  {
    path: "/book",
    name: "BookList",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/book/booklist.vue"),
  },
  {
    path: "/book/:id",
    name: "BookDetail",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/book/bookdetail.vue"),
    props: true,
  },

  {
    path: "/borrows",
    name: "BorrowList",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/book/borrow/borrowList.vue"),
  },
  {
    path: "/borrow/:id",
    name: "BorrowDetail",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/book/borrow/borrowDetail.vue"),
    props: true,
  },

  {
    path: "/overdue",
    name: "overdue",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/book/overdue/overdue.vue"),
  },
  {
    path: "/overdue/:id",
    name: "OverdueDetail",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/book/overdue/overdue.vue"),
    props: true,
  },
  {
    path: "/attestation",
    name: "attestation",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/attestation/attestation.vue"),
  },
  {
    path: "/attestation/add/:id",
    name: "attestation_add",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/attestation/form/add.vue"),
  },
  {
    path: "/attestation/update/id",
    name: "attestation_update",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/attestation/form/update.vue"),
  },

  {
    path: "/attestation/detail/:id",
    name: "attestation_detail",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/attestation/detail/index.vue"),
  },

  
  {
    path: '/attestation/edit/:id',
    name: 'EditAttestation',
    component: () =>
    import(/* webpackChunkName: "index2" */ "../views/attestation/form/update.vue"),
  },
  
  {
    path: "/user/form/add",
    name: "add_user",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/user/form/add.vue"),
  },

  {
    path: '/user/form/edit/:id',
    name: 'EditUser',
    component: () => import('@/components/client/EditUserForm.vue'),
  },
  {
    path: '/client/detail/:id',
    name: 'client_detail',
    component: () => import('@/views/user/detail/index.vue'),
  },
  

  
  {
    path: "/building",
    name: "building",
    component: () =>
      import("../views/batiment/batiment.vue"),
  },

  
  {
    path: "/building/add",
    name: "add_building",
    component: () =>
      import( "../views/batiment/form/add.vue"),
  },

  
  {
    path: "/building/:id",
    name: "detail_building",
    component: () =>
      import("../views/batiment/detail/index.vue"),
  },

  
  {
    path: "/building/produit",
    name: "build_produit",
    component: () =>
      import("../views/batiment/produit/list.vue"),
  },
  
  
  {
    path: "/building/appartement",
    name: "build_apartement",
    component: () =>
      import("../views/batiment/client/appartement.vue"),
  },
  
  {
    path: "/building/maison/individuelle",
    name: "build_maison_individuelle",
    component: () =>
      import("../views/batiment/client/maison_individuelle.vue"),
  },

  {
    path: '/interview/form/edit/:id',
    name: 'EditInterview',
    component: () => import('@/components/interview/InterventionEdit.vue'),
  },

  {
    path: '/interview/information/:id',
    name: 'information_interventions',
    component: () => import('@/views/interview/information.vue'),
  },
  {
    path: '/interview/form/:id',
    name: 'Formterview',
    component: () => import('@/components/interview/FormIntervention.vue'),
  },

  {
    path: '/interview/detail/:id',
    name: 'AddInterview',
    component: () => import('@/components/interview/InterventionDetail.vue'),
  },
  
  {
    path: '/interview',
    name: 'ListInterview',
    component: () => import('@/views/interview/InterventionList.vue'),
  },

  {
    path: '/interview/statistique',
    name: 'StatistiqueInterview',
    component: () => import('@/views/interview/Statistique.vue'),
  },
  
  
  
  {
    path: '/invoice',
    name: 'Invoice',
    component: () => import('@/views/facture/invoice.vue'),
  },
  {
    path: '/signature',
    name: 'signature',
    component: () => import('@/components/signature/SignatureComponent.vue'),
  },
  {
    path: '/signaturepdf',
    name: 'signature_pdf',
    component: () => import('@/components/signature/signaturepdf.vue'),
  },
  {
    path: '/signature/attestation/:id',
    name: 'signature_attestation',
    component: () => import('@/views/attestation/signature/signature.vue'),
  },

  {
    path: '/commercial/brouillon',
    name: 'commercial_brouillon',
    component: () => import('@/views/commercial/brouillon.vue'),
  },
  {
    path: '/commercial/planifier/intervention',
    name: 'commercial_planifier_intervention',
    component: () => import('@/views/commercial/create.vue'),
  },
  {
    path: '/commercial/list',
    name: 'commercial_list',
    component: () => import('@/views/commercial/list.vue'),
  },

  {
    path: '/commercial/signe',
    name: 'commercial_signe',
    component: () => import('@/views/commercial/signe.vue'),
  },
  {
    path: '/commercial/facture',
    name: 'commercial_facture',
    component: () => import('@/views/commercial/facture.vue'),
  },
  {
    path: '/commercial/nonsigne',
    name: 'commercial_nonsigne',
    component: () => import('@/views/commercial/nonsigne.vue'),
  },
  {
    path: '/commercial/en_attente',
    name: 'commercial_en_attente',
    component: () => import('@/views/commercial/en_attente.vue'),
  },
  {
    path: '/commercial/installer',
    name: 'commercial_installer',
    component: () => import('@/views/commercial/installer.vue'),
  },
  {
    path: '/commercial/planifier',
    name: 'commercial_planifier',
    component: () => import('@/views/commercial/planifier.vue'),
  },
  {
    path: '/commercial/aplanifier',
    name: 'commercial_aplanifier',
    component: () => import('@/views/commercial/aplanifier.vue'),
  },
  {
    path: '/commercial/annuler',
    name: 'commercial_annuler',
    component: () => import('@/views/commercial/annuler.vue'),
  },
  {
    path: '/commercial/valider',
    name: 'commercial_valider',
    component: () => import('@/views/commercial/valider.vue'),
  },
  {
    path: '/commercial/factureEncours',
    name: 'commercial_facture_encours',
    component: () => import('@/views/commercial/facture_en_cours.vue'),
  },
  {
    path: '/commercial/anomalie',
    name: 'commercial_anomalie',
    component: () => import('@/views/commercial/anomalie.vue'),
  },



  {
    path: '/produit',
    name: 'produit_list',
    component: () => import('@/views/produit/list.vue'),
  },
  
  {
    path: '/produit/statistique',
    name: 'produit_statistique',
    component: () => import('@/views/produit/statistique.vue'),
  },
  {
    path: '/produit/stock',
    name: 'produit_stock',
    component: () => import('@/views/produit/stock.vue'),
  },
  {
    path: '/produit/stocklotserie',
    name: 'produit_stock_lot_serie',
    component: () => import('@/views/produit/stock_lot_serie.vue'),
  },
  
  {
    path: '/produit/add',
    name: 'produit_add',
    component: () => import('@/views/produit/form/add.vue'),
  },


  {
    path: '/entrepot/add',
    name: 'entrepot_add',
    component: () => import('@/views/entrepot/form/add.vue'),
  },

  {
    path: '/entrepot/mouvement',
    name: 'entrepot_mouvement',
    component: () => import('@/views/entrepot/mouvement.vue'),
  },

  {
    path: '/entrepot/stockdate',
    name: 'entrepot_stock_date',
    component: () => import('@/views/entrepot/stock_date.vue'),
  },
  {
    path: '/entrepot/transfert',
    name: 'entrepot_transfert',
    component: () => import('@/views/entrepot/transfert.vue'),
  },

  {
    path: '/entrepot/addproduit',
    name: 'entrepot_add_produit',
    component: () => import('@/views/entrepot/form/addproduit.vue'),
  },

  {
    path: '/services/user',
    name: 'services_user',
    component: () => import('@/views/services/form/add.vue'),
  },

  {
    path: '/services/list',
    name: 'services_list',
    component: () => import('@/views/services/liste.vue'),
  },
  {
    path: '/services/statistique',
    name: 'services_add',
    component: () => import('@/views/services/statistique.vue'),
  },

  {
    path: '/services/profile',
    name: 'services_profile',
    component: () => import('@/views/services/profile.vue'),
  },
  {
    path: '/services/detail/:id',
    name: 'services_detail',
    component: () => import('@/views/services/detail/index.vue'),
  },
  
  {
    path: '/services/update/:id',
    name: 'services_update',
    component: () => import('@/views/services/form/edit.vue'),
  },
];

const router = new createRouter({
  mode: 'history',
  history: createWebHistory(import.meta.env.BASE_URL),
  routes,
});

router.beforeEach(async (to, from, next) => {

  const token = localStorage.getItem('auth_token');

  const isPublicRoute = to.matched.some(record => record.meta.public);

  // Handle protected routes
  if (to.meta.requiresPermission) {
    if (token && store.getters.hasPermission(to.meta.requiresPermission)) {
      next();
    } else {
      next('/login');
    }
  } else {
    // Allow access to public routes or if the user has a valid token
    if (isPublicRoute || token) {
      next();
    } else {
      next('/login');
    }
  }

});

export default router;
