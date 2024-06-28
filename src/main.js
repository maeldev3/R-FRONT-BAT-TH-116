

// import '@/assets/plugins/fontawesome-free/css/all.min.css'
// import './assets/plugins/tempusdominus-bootstrap-4/css/tempusdominus-bootstrap-4.min.css'
// import './assets/plugins/icheck-bootstrap/icheck-bootstrap.min.css'
// import '@/assets/dist/css/adminlte.min.css'

// MyComponent.vue
// import '/public/assets/plugins/fontawesome-free/css/all.min.css';
// import '/public/assets/plugins/tempusdominus-bootstrap-4/css/tempusdominus-bootstrap-4.min.css';
// import '/public/assets/plugins/icheck-bootstrap/icheck-bootstrap.min.css';

// import '/public/assets/css/adminlte.min.css';




// import './assets/plugins/jqvmap/jqvmap.min.css'
// import './assets/plugins/overlayScrollbars/css/OverlayScrollbars.min.css'
// import './assets/plugins/daterangepicker/daterangepicker.css'
// import './assets/plugins/summernote/summernote-bs4.min.css'



// import moment from 'moment';
import { createApp } from 'vue'
import App from './App.vue'
import router from './router';
import store from './store';



import Swal from 'sweetalert2';
window.Swal = Swal;

// import OverdueNotification from './components/OverdueNotification.vue';

// const app = createApp({});

// app.component('overdue-notification', OverdueNotification);


// import Echo from 'laravel-echo';
// import Pusher from 'pusher-js';

// window.Pusher = Pusher;

// window.Echo = new Echo({
//     broadcaster: 'pusher',
//     key: process.env.MIX_PUSHER_APP_KEY,
//     cluster: process.env.MIX_PUSHER_APP_CLUSTER,
//     forceTLS: true
// });

import '@/assets/sass/components/custom-modal.scss';


import { ClientTable } from 'v-tables-3';
import vue3JsonExcel from 'vue3-json-excel';

import { createHead } from '@vueuse/head';
const head = createHead();

import vue3LoadingShimmer from "vue3-loading-shimmer";

import * as bootstrap from 'bootstrap';
window.bootstrap = bootstrap;



createApp(App)
.use(router)
.use(store)
.use(head)
.use(ClientTable)

// .use(vue3LoadingShimmer)
.use(vue3JsonExcel)
.mount('#app')

