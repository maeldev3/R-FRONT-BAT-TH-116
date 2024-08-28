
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



import { ClientTable } from 'v-tables-3';
import vue3JsonExcel from 'vue3-json-excel';
import { createHead } from '@vueuse/head';
// import { quillEditor,Quill } from 'vue3-quill'

// import customQuillModule from 'customQuillModule'

// import 'quill/dist/quill.snow.css' 
// import Quill from 'quill/dist/quill.js'


// Quill.register('modules/customQuillModule', customQuillModule)

const head = createHead();
import vue3LoadingShimmer from "vue3-loading-shimmer";

import * as bootstrap from 'bootstrap';
window.bootstrap = bootstrap;
// import i18n from './i18n';

import '@/assets/sass/components/custom-modal.scss';

// import { registerScrollSpy } from 'vue3-scroll-spy/dist/index';
// registerScrollSpy(app, { offset: 118 });

// import appSetting from './app-setting';
// window.$appSetting = appSetting;
// window.$appSetting.init();



// import VueSignaturePad from 'vue-signature-pad';
import Vue3Signature from "vue3-signature"


createApp(App)
.use(router)
.use(store)
.use(head)
.use(ClientTable)
.use(vue3JsonExcel)
.use(Vue3Signature)

.mount('#app')

