<template>
    <div>
        <div class="col-lg-12 col-12 layout-spacing">
            <div class="statbox panel box box-shadow">
                <div class="panel-body border-top-tab tabs">
                    <ul class="nav nav-tabs mb-3 mt-3" id="borderTop" role="tablist">
                        <li class="nav-item">
                            <a class="nav-link active" id="border-top-home-tab" data-bs-toggle="tab"
                                href="#border-top-home" role="tab" aria-controls="border-top-home" aria-selected="true">

                                Intervention</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" id="border-top-profile-tab" data-bs-toggle="tab"
                                href="#border-top-profile" role="tab" aria-controls="border-top-profile"
                                aria-selected="false">

                                Contact</a>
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
                    </ul>
                    <div class="tab-content" id="borderTopContent">
                        <div class="tab-pane fade show active" id="border-top-home" role="tabpanel"
                            aria-labelledby="border-top-home-tab">
                            <home/>
                        </div>

                        <div class="tab-pane fade" id="border-top-profile" role="tabpanel"
                            aria-labelledby="border-top-profile-tab">
                            <contact></contact>
                        </div>

                        <div class="tab-pane fade" id="border-top-contact" role="tabpanel"
                            aria-labelledby="border-top-contact-tab">
                            <note></note>
                        </div>

                        <div class="tab-pane fade" id="border-top-setting" role="tabpanel"
                            aria-labelledby="border-top-setting-tab">
                            <piece></piece>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Détail Information client intervention' });
import contact from '@/components/interview/contact/index.vue';
import note from '@/components/interview/note/index.vue';
import piece from '@/components/interview/piece/index.vue';
import home from '@/components/interview/acceuil/index.vue';
const isLoading = ref(false);
</script>
