<template>
    <div class="layout-px-spacing">
       
        <div class="row layout-spacing">
            <!-- Content -->
            <div class="col-xl-4 col-lg-6 col-md-5 col-sm-12 layout-top-spacing">
                <div class="user-profile layout-spacing">
                    <div class="panel">
                        <div class="panel-body">
                            <div class="d-flex justify-content-between">
                                <h6 class="">Profil</h6>
                                <!-- <router-link to="/services/user" class="mt-2 edit-profile">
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
                                </router-link> -->
                            </div>
                            <div class="text-center user-info">
                                <!-- <img :src="mael" width="100px" height="100px" class="" alt="avatar" /> -->
                                <div class="avatar avatar-xl avatar-success me-1">
                                    <span class="avatar-title rounded-circle">{{ sbstrname }}</span>
                                </div>
                                <p class="">{{user.name ?? user.name}} {{ user.firstname ?? user.firstname }}</p>
                            </div>
                            <div class="user-info-list">
                                <div class="">
                                    <ul class="contacts-block list-unstyled">
                                        <li v-if="user.profession" class="contacts-block__item">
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
                                            {{user.profession ?? user.profession}}
                                        </li>
                                        <!-- <li class="contacts-block__item">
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
                                        </li> -->
                                        <li v-if="user.adresse" class="contacts-block__item">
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
                                            >  {{user.adresse ?? user.adresse}}
                                        </li>
                                        <li class="contacts-block__item">
                                            <a :href="user.email"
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
                                                >{{ user.email }}</a
                                            >
                                        </li>
                                        <li v-if="user.telephone" class="contacts-block__item">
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
                                            {{user.telephone ?? user.telephone}}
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
            <div class="col-xl-8 col-lg-6 col-md-6 col-sm-12 layout-top-spacing">
                <h6 class="mb-4">Produits Vendus par l'Utilisateur</h6>
                <div v-if="produitsVendus && produitsVendus.length>0">
                <div class="row">
                    <div v-for="produit in produitsVendus" :key="produit.id" class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-body">
                            
                        <h5 class="card-title">{{ produit.produit? produit.produit.refsociete :''}}</h5>
                        <p class="card-text">{{ produit.produit ? produit.produit.numeros_series : ''}}</p>
                        <p class="card-text"><small class="text-muted">Prix: {{ produit.produit ? produit.produit.prix : '' }} €</small></p>
                        <!-- <p class="card-text"> <small class="text-muted">Quantité Vendue: {{ produit.total_quantity_sold }}</small> </p>
                        <p class="card-text"><small class="text-muted">Stock Quantité: {{ produit.stock_quantity }}</small> </p>
                        <p class="card-text"><small class="text-muted">Stock Disponible: {{ produit.available_stock }}</small> </p> -->
                        </div>
                    </div>
                    </div>
                </div>
                </div>
                <div v-else class="alert alert-info">Aucun produit vendu.</div>
            </div>   

            <!-- <div id="chartRadial" class="col-xl-12 layout-spacing">
                  <div class="statbox panel box box-shadow">
                      <div class="panel-heading">
                          <div class="row">
                              <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                                  <h4>Tâche utilisateur</h4>
                              </div>
                          </div>
                      </div>
                      <div class="panel-body">
                          <apexchart v-if="options_8" height="350" type="radialBar" :options="options_8" :series="series_8"></apexchart>
                      </div>
                  </div>
            </div> -->

            <div id="chartBar" class="col-xl-12 layout-spacing">
                <div class="statbox panel box box-shadow">
                    <div class="panel-heading">
                    <div class="row">
                        <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                        <h4>Tâche utilisateur</h4>
                        </div>
                    </div>
                    </div>
                    <div class="panel-body">
                    <apexchart v-if="options_5" height="350" type="bar" :options="options_5" :series="series_5"></apexchart>
                    </div>
                </div>
                </div>
            </div>
    </div>
</template>

<script setup>
import { computed, ref, onMounted } from 'vue';
import apexchart from 'vue3-apexcharts';
import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/elements/avatar.scss';
import { useStore } from 'vuex';
const store = useStore();
import '@/assets/sass/widgets/widgets.scss';
import { useRouter, useRoute } from 'vue-router';
import { apiClient } from "@/config/api.config";
import '@/assets/sass/scrollspyNav.scss';
import '@/assets/sass/users/user-profile.scss';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Profile ' });
import mael from '../../../public/assets/photos/profil/drag-1.jpeg';
const route = useRoute();


const produitsVendus =ref([]);
const sbstrname = ref({});
const series_8 = ref([]);
const totalIntervention = ref({});
const user = ref(JSON.parse(localStorage.getItem('user'))); 
const series_5 =ref([]);

const options_5 = computed(() => {
  const is_dark = store.state.is_dark_mode;
  return {
    chart: {
      toolbar: { show: false },
      animations: {
        enabled: true,
        easing: 'easeinout',
        speed: 800,
        animateGradually: {
          enabled: true,
          delay: 150
        },
        dynamicAnimation: {
          enabled: true,
          speed: 350
        }
      }
    },
    dataLabels: {
      enabled: true,
      style: {
        colors: ['#fff']
      }
    },
    plotOptions: {
      bar: {
        horizontal: true,
        dataLabels: {
          position: 'top'
        }
      }
    },
    colors: ['#008FFB', '#00E396', '#FEB019', '#FF4560', '#775DD0', '#3F51B5', '#4CAF50'],
    xaxis: {
      categories: ['Validée', 'Facture en cours', 'Planifiée', 'Anomalie', 'Installée', 'Brouillon', 'Total Interventions'],
      labels: {
        style: {
          colors: is_dark ? ['#f5f5f5'] : ['#333'],
          fontSize: '12px'
        }
      }
    },
    grid: {
      borderColor: is_dark ? '#191e3a' : '#e0e6ed',
    },
    tooltip: {
      theme: is_dark ? 'dark' : 'light',
    }
  };
});



const fetchProduitsVendus = async () => {
  try {
    if(user.value){
    const response = await apiClient.get(`/users/${user.value.id}/produits-vendus`);
    console.log('response.data',response.data);
    produitsVendus.value = response.data.produitsVendus;
    console.log('produitsVendus',produitsVendus.value);
    const data =response.data;
    totalIntervention.value = response.data.totalInterventions;
    series_5.value = [{ data: [
        data.completedTasks,
        data.ongoingTasks,
        data.plannedTasks,
        data.anomalyTasks,
        data.installedTasks,
        data.draftTasks,
        data.totalInterventions
        ]}];
    //series_8.value = [data.completedTasks,data.ongoingTasks,data.plannedTasks,data.anomalyTasks,data.installedTasks,data.draftTasks];
    }
    
  } catch (err) {
    
  } finally {
    
  }
};
onMounted(async()=>{
    fetchProduitsVendus();
    sbstrname.value = user.value?.name?.[0]?.toUpperCase() || user.value?.firstname?.[0]?.toUpperCase() || '';
})

//Radial
const options_8 = computed(() => {
  return {
    chart: {
        type: 'radialBar',
      },
      plotOptions: {
        radialBar: {
          dataLabels: {
            name: {
              fontSize: '22px',
            },
            value: {
              fontSize: '16px',
            },
            total: {
              show: true,
              label: 'Total',
              formatter: () => totalIntervention.value,
            },
          },
        },
      },
      labels: ['Validée', 'Facture en cours', 'Planifiée', 'Anomalie', 'Installée', 'Brouillon'],
  };
});


</script>
