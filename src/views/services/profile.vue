<template>
    <div class="layout-px-spacing">
       
        <div class="row layout-spacing">
            <!-- Content -->
            <div class="col-xl-4 col-lg-6 col-md-5 col-sm-12 layout-top-spacing">
                <div class="user-profile layout-spacing">
                    <div class="panel">
                        <div class="panel-body">
                            <div class="d-flex justify-content-between">
                                <h3 class="">Profile</h3>
                                <router-link to="/services/user" class="mt-2 edit-profile">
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
                                        class="feather feather-edit-3"
                                    >
                                        <path d="M12 20h9"></path>
                                        <path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path>
                                    </svg>
                                </router-link>
                            </div>
                            <div class="text-center user-info">
                                <!-- <img src="@/assets/images/profile-3.jpeg" alt="avatar" /> -->
                                <img :src="mael" width="100px" height="100px" class="" alt="avatar" />
                                <p class="">Rabemiafiara Ismael</p>
                            </div>
                            <div class="user-info-list">
                                <div class="">
                                    <ul class="contacts-block list-unstyled">
                                        <li class="contacts-block__item">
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
                                                class="feather feather-coffee"
                                            >
                                                <path d="M18 8h1a4 4 0 0 1 0 8h-1"></path>
                                                <path d="M2 8h16v9a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4V8z"></path>
                                                <line x1="6" y1="1" x2="6" y2="4"></line>
                                                <line x1="10" y1="1" x2="10" y2="4"></line>
                                                <line x1="14" y1="1" x2="14" y2="4"></line>
                                            </svg>
                                            Développeur Informatique
                                        </li>
                                        <li class="contacts-block__item">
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
                                                class="feather feather-calendar"
                                            >
                                                <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                                <line x1="16" y1="2" x2="16" y2="6"></line>
                                                <line x1="8" y1="2" x2="8" y2="6"></line>
                                                <line x1="3" y1="10" x2="21" y2="10"></line></svg
                                            >Juillet 05, 1995
                                        </li>
                                        <li class="contacts-block__item">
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
                                                class="feather feather-map-pin"
                                            >
                                                <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                                                <circle cx="12" cy="10" r="3"></circle></svg
                                            >Tananarivo, Madagascar
                                        </li>
                                        <li class="contacts-block__item">
                                            <a href="mailto:example@mail.com"
                                                ><svg
                                                    xmlns="http://www.w3.org/2000/svg"
                                                    width="24"
                                                    height="24"
                                                    viewBox="0 0 24 24"
                                                    fill="none"
                                                    stroke="currentColor"
                                                    stroke-width="2"
                                                    stroke-linecap="round"
                                                    stroke-linejoin="round"
                                                    class="feather feather-mail"
                                                >
                                                    <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                                                    <polyline points="22,6 12,13 2,6"></polyline></svg
                                                >maelrbm3@gmail.com</a
                                            >
                                        </li>
                                        <li class="contacts-block__item">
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
                                                class="feather feather-phone"
                                            >
                                                <path
                                                    d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"
                                                ></path>
                                            </svg>
                                            0346895851
                                        </li>
                                        <li class="contacts-block__item">
                                            <ul class="list-inline">
                                                <li class="list-inline-item">
                                                    <div class="social-icon">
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
                                                            class="feather feather-facebook"
                                                        >
                                                            <path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z"></path>
                                                        </svg>
                                                    </div>
                                                </li>
                                                <li class="list-inline-item">
                                                    <div class="social-icon">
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
                                                            class="feather feather-twitter"
                                                        >
                                                            <path
                                                                d="M23 3a10.9 10.9 0 0 1-3.14 1.53 4.48 4.48 0 0 0-7.86 3v1A10.66 10.66 0 0 1 3 4s-4 9 5 13a11.64 11.64 0 0 1-7 2c9 5 20 0 20-11.5a4.5 4.5 0 0 0-.08-.83A7.72 7.72 0 0 0 23 3z"
                                                            ></path>
                                                        </svg>
                                                    </div>
                                                </li>
                                                <li class="list-inline-item">
                                                    <div class="social-icon">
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
                                                            class="feather feather-linkedin"
                                                        >
                                                            <path d="M16 8a6 6 0 0 1 6 6v7h-4v-7a2 2 0 0 0-2-2 2 2 0 0 0-2 2v7h-4v-7a6 6 0 0 1 6-6z"></path>
                                                            <rect x="2" y="9" width="4" height="12"></rect>
                                                            <circle cx="4" cy="4" r="2"></circle>
                                                        </svg>
                                                    </div>
                                                </li>
                                            </ul>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- <div class="education layout-spacing">
                    <div class="panel">
                        <div class="panel-body">
                            <h3 class="">Education</h3>
                            <div class="timeline-alter">
                                <div class="item-timeline">
                                    <div class="t-meta-date">
                                        <p class="">04 Mar 2009</p>
                                    </div>
                                    <div class="t-dot"></div>
                                    <div class="t-text">
                                        <p>Royal Collage of Art</p>
                                        <p>Designer Illustrator</p>
                                    </div>
                                </div>
                                <div class="item-timeline">
                                    <div class="t-meta-date">
                                        <p class="">25 Apr 2014</p>
                                    </div>
                                    <div class="t-dot"></div>
                                    <div class="t-text">
                                        <p>Massachusetts Institute of Technology (MIT)</p>
                                        <p>Designer Illustrator</p>
                                    </div>
                                </div>
                                <div class="item-timeline">
                                    <div class="t-meta-date">
                                        <p class="">04 Apr 2018</p>
                                    </div>
                                    <div class="t-dot"></div>
                                    <div class="t-text">
                                        <p>School of Art Institute of Chicago (SAIC)</p>
                                        <p>Designer Illustrator</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div> -->

                <!-- <div class="work-experience layout-spacing">
                    <div class="panel">
                        <div class="panel-body">
                            <h3 class="">Work Experience</h3>

                            <div class="timeline-alter">
                                <div class="item-timeline">
                                    <div class="t-meta-date">
                                        <p class="">04 Mar 2009</p>
                                    </div>
                                    <div class="t-dot"></div>
                                    <div class="t-text">
                                        <p>Netfilx Inc.</p>
                                        <p>Designer Illustrator</p>
                                    </div>
                                </div>

                                <div class="item-timeline">
                                    <div class="t-meta-date">
                                        <p class="">25 Apr 2014</p>
                                    </div>
                                    <div class="t-dot"></div>
                                    <div class="t-text">
                                        <p>Google Inc.</p>
                                        <p>Designer Illustrator</p>
                                    </div>
                                </div>

                                <div class="item-timeline">
                                    <div class="t-meta-date">
                                        <p class="">04 Apr 2018</p>
                                    </div>
                                    <div class="t-dot"></div>
                                    <div class="t-text">
                                        <p>Design Reset Inc.</p>
                                        <p>Designer Illustrator</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div> -->
            </div>

            <div class="col-xl-8 col-lg-6 col-md-7 col-sm-12 layout-top-spacing">
                <div class="skills layout-spacing">
                    <div class="panel">
                        <div class="panel-body">
                            <h3 class="">Interventions</h3>

                            <div class="progress br-30" min="0">
                                <div role="progressbar" aria-valuemin="0" aria-valuemax="100" aria-valuenow="25" class="progress-bar bg-primary" style="width: 25%">
                                    <div class="progress-title"><span>Produit</span><span>25%</span></div>
                                </div>
                            </div>
                            <div class="progress br-30" min="0">
                                <div role="progressbar" aria-valuemin="0" aria-valuemax="100" aria-valuenow="50" class="progress-bar bg-primary" style="width: 50%">
                                    <div class="progress-title"><span>Vente</span><span>50%</span></div>
                                </div>
                            </div>
                            <div class="progress br-30" min="0">
                                <div role="progressbar" aria-valuemin="0" aria-valuemax="100" aria-valuenow="70" class="progress-bar bg-primary" style="width: 70%">
                                    <div class="progress-title"><span>Tâche</span><span>70%</span></div>
                                </div>
                            </div>
                            <div class="progress br-30" min="0">
                                <div role="progressbar" aria-valuemin="0" aria-valuemax="100" aria-valuenow="60" class="progress-bar bg-primary" style="width: 60%">
                                    <div class="progress-title"><span>Statistiques</span><span>60%</span></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

               
            </div>

            
        <!-- <div id="chartColumnStacked" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Facture client Par Mois</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_4" height="350" type="bar" :options="options_4" :series="series_4"></apexchart>
            </div>
          </div>
        </div> -->


        <!-- <div id="chartBar" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Simple Bar</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_5" height="350" type="bar" :options="options_5" :series="series_5"></apexchart>
            </div>
          </div>
        </div>  -->

 
        <div id="chartMixed" class="col-xl-12 layout-spacing">
          <div class="statbox panel box box-shadow">
            <div class="panel-heading">
              <div class="row">
                <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                  <h4>Mixed</h4>
                </div>
              </div>
            </div>
            <div class="panel-body">
              <apexchart v-if="options_6" height="350" type="line" :options="options_6" :series="series_6"></apexchart>
            </div>
          </div>
        </div>

       
    
        </div>
    </div>
</template>

<script setup>
import { computed, ref, onMounted } from 'vue';
import apexchart from 'vue3-apexcharts';
import { useStore } from 'vuex';
const store = useStore();

    import '@/assets/sass/scrollspyNav.scss';
    import '@/assets/sass/users/user-profile.scss';

    import { useMeta } from '@/composables/use-meta';
    useMeta({ title: 'Profile ' });
    import mael from '../../../public/assets/photos/profil/mael.jpg';


    
//Simple Line
const series_1 = ref([{ name: 'Desktops', data: [10, 41, 35, 51, 49, 62, 69, 91, 148] }]);

//Simple Area
const series_2 = ref([
  { name: 'series1', data: [31, 40, 28, 51, 42, 109, 100] },
  { name: 'series2', data: [11, 32, 45, 32, 34, 52, 41] },
]);

//Simple Column
/* const series_3 = ref([
     { name: 'Net Profit', data: [44, 55, 57, 56, 61, 58, 63, 60, 66] },
     { name: 'Revenue', data: [76, 85, 101, 98, 87, 105, 91, 114, 94] },
 ]);
*/
//Simple Column Stacked
const series_4 = [
  { name: 'PRODUCT A', data: [44, 55, 41, 67, 22, 43] },
  { name: 'PRODUCT B', data: [13, 23, 20, 8, 13, 27] },
  { name: 'PRODUCT C', data: [11, 17, 15, 15, 21, 14] },
  { name: 'PRODUCT D', data: [21, 7, 25, 13, 22, 8] },
];

//Simple Bar
const series_5 = ref([{ data: [400, 430, 448, 470, 540, 580, 690, 1100, 1200, 1380] }]);

//Mixed
const series_6 = ref([
  { name: 'Website Blog', type: 'column', data: [440, 505, 414, 671, 227, 413, 201, 352, 752, 320, 257, 160] },
  { name: 'Social Media', type: 'line', data: [23, 42, 35, 27, 43, 22, 17, 31, 22, 22, 12, 16] },
]);

//Donut
const series_7 = ref([44, 55, 41, 17]);

//Radial
const series_8 = ref([44, 55, 67, 83]);

//Simple Line
const options_1 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false }, zoom: { enabled: false } },
    dataLabels: { enabled: false },
    stroke: { curve: 'straight' },
    title: { text: 'Product Trends by Month', align: 'left', style: { fontWeight: 'normal' } },
    grid: { row: { colors: [is_dark ? '#3b3f5c' : '#f1f2f3', 'transparent'], opacity: 0.5 }, borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    xaxis: { categories: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep'] },
    tooltip: { theme: is_dark ? 'dark' : 'light' },
  };
});

//Simple Area
const options_2 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false } },
    dataLabels: { enabled: false },
    stroke: { curve: 'smooth' },
    xaxis: {
      type: 'datetime',
      categories: ['2018-09-19T00:00:00', '2018-09-19T01:30:00', '2018-09-19T02:30:00', '2018-09-19T03:30:00', '2018-09-19T04:30:00', '2018-09-19T05:30:00', '2018-09-19T06:30:00'],
    },
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    tooltip: { theme: is_dark ? 'dark' : 'light', x: { format: 'dd/MM/yy HH:mm' } },
  };
});

//Simple Column
// const options_3 = computed(() => {
//     const is_dark = store.state.is_dark_mode;
//     return {
//         chart: { toolbar: { show: false } },
//         dataLabels: { enabled: false },
//         stroke: { show: true, width: 2, colors: ['transparent'] },
//         plotOptions: { bar: { horizontal: false, columnWidth: '55%', borderRadius: 8 } },
//         xaxis: { categories: ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct'] },
//         yaxis: { title: { text: '$ (thousands)', style: { fontWeight: 'normal' } } },
//         grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
//         fill: { opacity: 1 },
//         tooltip: {
//             theme: is_dark ? 'dark' : 'light',
//             y: {
//                 formatter: function (val) {
//                     return '$ ' + val + ' thousands';
//                 },
//             },
//         },
//     };
// });

//Simple Column Stacked
const options_4 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { stacked: true, toolbar: { show: false } },
    responsive: [{ breakpoint: 480, options: { legend: { position: 'bottom', offsetX: -10, offsetY: 5 } } }],
    plotOptions: { bar: { horizontal: false } },
    xaxis: { type: 'datetime', categories: ['01/01/2011 GMT', '01/02/2011 GMT', '01/03/2011 GMT', '01/04/2011 GMT', '01/05/2011 GMT', '01/06/2011 GMT'] },
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    fill: { opacity: 1 },
    legend: { position: 'right', offsetY: 40 },
    tooltip: { theme: is_dark ? 'dark' : 'light' },
  };
});

//Simple Bar
const options_5 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false } },
    dataLabels: { enabled: false },
    plotOptions: { bar: { horizontal: true } },
    xaxis: { categories: ['South Korea', 'Canada', 'United Kingdom', 'Netherlands', 'Italy', 'France', 'Japan', 'United States', 'China', 'Germany'] },
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    tooltip: { theme: is_dark ? 'dark' : 'light' },
  };
});

//Mixed
const options_6 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false } },
    dataLabels: { enabled: false },
    stroke: { width: [0, 4] },
    title: { text: 'Traffic Sources', align: 'left', style: { fontWeight: 'normal' } },
    labels: [
      '01 Jan 2001',
      '02 Jan 2001',
      '03 Jan 2001',
      '04 Jan 2001',
      '05 Jan 2001',
      '06 Jan 2001',
      '07 Jan 2001',
      '08 Jan 2001',
      '09 Jan 2001',
      '10 Jan 2001',
      '11 Jan 2001',
      '12 Jan 2001',
    ],
    xaxis: { type: 'datetime' },
    yaxis: [
      { title: { text: 'Website Blog' }, style: { fontWeight: 'normal' } },
      { opposite: true, title: { text: 'Social Media' } },
    ],
    grid: { borderColor: is_dark ? '#191e3a' : '#e0e6ed' },
    tooltip: { theme: is_dark ? 'dark' : 'light' },
  };
});

//Donut
const options_7 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: { toolbar: { show: false } },
    stroke: { colors: is_dark ? '#191e3a' : 'transparent' },
    responsive: [{ breakpoint: 480, options: { chart: { width: 200 }, legend: { position: 'bottom' } } }],
  };
});

//Radial
const options_8 = computed(() => {
  return {
    chart: { toolbar: { show: false } },
    plotOptions: {
      radialBar: {
        dataLabels: {
          total: {
            show: true,
            fontSize: '24px',
            fontWeight: 'normal',
            label: 'Total',
            formatter: function () {
              return 249;
            },
          },
        },
      },
    },
    labels: ['Apples', 'Oranges', 'Bananas', 'Berries'],
  };
});
</script>
