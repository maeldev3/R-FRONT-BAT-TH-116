<template>
    <div>
        <div v-if="shouldShowLayout">
            <Header></Header>
            <!-- <Sidebar></Sidebar> -->
            <!-- <div class="content-wrapper">
                <div id="content" class="main-content ml-5 mr-5 mb-5" style="padding-top:70px ;padding-bottom:70px">
                        <router-view />
                </div>
            </div> -->
            <div  class="ml-3 mr-3">
                <div id="" class="" style="padding-top:70px ;padding-bottom:70px">
                    <router-view />
                </div>
            </div>
           
            
          
              <Footer></Footer>
          
        </div>
        <div v-else>
            <router-view />
        </div>
    </div>
</template>

<script setup>
import { inject, ref, onMounted, watch, computed } from "vue";

import { useRouter } from 'vue-router';
import Header from '@/components/layout/header.vue';
import Sidebar from '@/components/layout/sidebar.vue';
import Footer from '@/components/layout/footer.vue';


const router = useRouter();
const shouldShowLayout = computed(() => {
    const currentRoute = router.currentRoute.value;
    return !['/login', '/register','/forgot-password','/reset-password/token'].includes(currentRoute.path);
});
</script>
