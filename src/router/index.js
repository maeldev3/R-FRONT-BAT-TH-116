import { createRouter, createWebHistory } from "vue-router";
import store from "../store";
const routes = [
  //dashboard
  {
    path: "/",
    name: "Home",
    component: () =>
    import(/* webpackChunkName: "index2" */ "../views/home/index.vue"),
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
    path: "/attestation/add",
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
    path: "/attestation/detail/id",
    name: "attestation_detail",
    component: () =>
      import(/* webpackChunkName: "index2" */ "../views/attestation/detail/index.vue"),
  },

];

const router = new createRouter({
  // mode: 'history',
  history: createWebHistory(),
  // history: createWebHistory(process.env.BASE_URL),
  routes,
});

router.beforeEach(async (to, from, next) => {

  const token = localStorage.getItem('auth_token');

  // Check if the route is public
  const isPublicRoute = to.matched.some(record => record.meta.public);

  // If the user has a token, fetch user information if not already fetched
  // if (token) {
  //   if (!store.state.user) {
  //     await store.dispatch('fetchUser');
  //   }
  // }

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
