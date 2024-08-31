<template>
   <div>
        <div class="col-lg-12 col-12 layout-spacing">
            <div class="statbox panel box box-shadow">
                <div class="panel-body border-top-tab tabs">
                    <ul class="nav nav-tabs mb-3 mt-3" id="borderTop" role="tablist">
                        <li class="nav-item">
                            <a class="nav-link active" id="border-top-home-tab" data-bs-toggle="tab"
                                href="#border-top-home" role="tab" aria-controls="border-top-home" aria-selected="true">
                                Utilisateur</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" id="border-top-profile-tab" data-bs-toggle="tab"
                                href="#border-top-profile" role="tab" aria-controls="border-top-profile"
                                aria-selected="false">

                                Permissions</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" id="border-top-contact-tab" data-bs-toggle="tab"
                                href="#border-top-contact" role="tab" aria-controls="border-top-contact"
                                aria-selected="false">


                                Note</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" id="border-top-setting-tab" data-bs-toggle="tab"
                                href="#border-top-setting" role="tab" aria-controls="border-top-setting"
                                aria-selected="false">
                                Fichiers jointes</a>
                        </li>

                        <!-- <li class="nav-item">
                            <a class="nav-link" id="border-top-setting-tab" data-bs-toggle="tab"
                                href="#interface-user" role="tab" aria-controls="border-top-setting"
                                aria-selected="false">
                                Interface Utilisateur</a>
                        </li> -->

                        <!-- <li class="nav-item">
                            <a class="nav-link" id="border-top-setting-tab" data-bs-toggle="tab"
                                href="#suivi-user" role="tab" aria-controls="border-top-setting"
                                aria-selected="false">
                                Rôle</a>
                        </li> -->

                    </ul>
                    <div class="tab-content" id="borderTopContent">
                        <div class="tab-pane fade show active" id="border-top-home" role="tabpanel"
                            aria-labelledby="border-top-home-tab">
                            <componentUser/>
                        </div>

                        <div class="tab-pane fade" id="border-top-profile" role="tabpanel"
                            aria-labelledby="border-top-profile-tab">
                            <permission/>
                        </div>

                        <div class="tab-pane fade" id="border-top-contact" role="tabpanel"
                            aria-labelledby="border-top-contact-tab">
                            <noteUser/>
                        </div>

                        <div class="tab-pane fade" id="border-top-setting" role="tabpanel"
                            aria-labelledby="border-top-setting-tab">
                            <pieceUser/>
                        </div>
                        <!-- <div class="tab-pane fade" id="interface-user" role="tabpanel"
                            aria-labelledby="border-top-setting-tab">
                            <interfaceUser/>
                        </div> -->
                        <!-- <div class="tab-pane fade" id="suivi-user" role="tabpanel"
                            aria-labelledby="border-top-setting-tab">
                            <suiviUser/>
                        </div> -->
                    </div>

                </div>
            </div>
        </div>
    </div>

</template>

<script setup>
import { computed, ref, onMounted } from 'vue';
import componentUser from '@/components/user/infos/info.vue';
import permission from '@/components/user/permission/index.vue';
import noteUser from '@/components/user/note/index.vue';
import pieceUser from '@/components/user/piece/index.vue';
import interfaceUser from '@/components/user/interface/index.vue';
import suiviUser from '@/components/user/suivi/index.vue';


import '@/assets/sass/scrollspyNav.scss';
import { useStore } from 'vuex';
const store = useStore();
import { useRouter, useRoute } from 'vue-router';
import { apiClient } from "@/config/api.config";
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Information Utilisateur' });
const route = useRoute();

onMounted(async()=>{
  
})



</script>
