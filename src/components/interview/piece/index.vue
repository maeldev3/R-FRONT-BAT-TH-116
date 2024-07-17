<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader dual-loader mx-auto"></div>
        </div>
        <div v-else>

            <div v-if="intervention.customer && intervention.customer.documents.length > 0"
                class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12 layout-spacing mt-1">
                <div class="widget widget-top-selling-products">
                    <div class="widget-heading">
                        <h5>Pieces jointes</h5>
                    </div>

                    <div class="widget-content table-responsive">
                        <table class="table">
                            <thead>
                                <tr>
                                        <th>
                                            <div class="th-content">Nom</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Type</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Taille</div>
                                        </th>
                                        <th>
                                            <div class="th-content th-heading">Date</div>
                                        </th>
                                        <th>
                                            <div class="th-content">Action</div>
                                        </th>
                                    </tr>
                            

                            </thead>
                            <tbody>
                                <tr v-for="document in intervention.customer.documents" :key="document.id">
                                    <td>
                                        <a :href="document.url" target="_blank" rel="noopener noreferrer">
                                            <div class="td-content d-flex">

                                                <div class="align-self-center">
                                                    <p class="prd-name">{{ document.filename }}</p>
                                                    <p class="prd-category text-primary"></p>
                                                </div>
                                            </div>
                                        </a>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="pricing">{{ document.mime_type }}</span>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span class="discount-pricing">{{ document.size
                                                }}k</span></div>
                                    </td>
                                    <td>
                                        <div class="td-content">{{ document.created_at }}</div>
                                    </td>
                                    <td>
                                        <div class="td-content">
                                            <a href="javascript:void(0);" class="text-danger">
                                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                    viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                                                    class="feather feather-trash">
                                                    <polyline points="3 6 5 6 21 6"></polyline>
                                                    <path
                                                        d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                                    </path>
                                                </svg>
                                            </a>
                                        </div>
                                    </td>
                                </tr>

                                <tr v-for="image in intervention.customer.images" :key="image.id">
                                    <td>

                                        <a :href="image.url" target="_blank" rel="noopener noreferrer">
                                            <div class="td-content d-flex">
                                                <!-- <img :src="image.url" alt="product" /> -->
                                                <div class="align-self-center">
                                                    <p class="prd-name">{{ image.filename }}</p>
                                                    <p class="prd-category text-primary"></p>
                                                </div>
                                            </div>
                                        </a>
                                    </td>
                                    <td>
                                        
                                        <div class="td-content"><span class="pricing">{{ image.size }}k</span></div>
                                    </td>
                                    <td>
                                        <div class="td-content"><span
                                                class="discount-pricing">{{ image.mime_type }}</span></div>
                                    </td>
                                    <td>
                                        <div class="td-content">{{ image.updated_at }}</div>
                                    </td>
                                    <td>
                                        <div class="td-content">
                                            <a href="javascript:void(0);" class="text-danger">
                                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                    viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                                                    class="feather feather-trash">
                                                    <polyline points="3 6 5 6 21 6"></polyline>
                                                    <path
                                                        d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                                    </path>
                                                </svg>
                                            </a>
                                        </div>
                                    </td>
                                </tr>

                            </tbody>
                        </table>
                    </div>




                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { apiClient } from "@/config/api.config";
import { useRouter, useRoute } from 'vue-router';
const intervention = ref({});
const route = useRoute();
const isLoading =ref(false);
onMounted(async () => {
    console.log('route.params.id', route.params.id);
    // route.params.id = 14;
    if (route.params.id) {
        isLoading.value=true;
        const response = await apiClient.get(`/interventions/${route.params.id}`);
        intervention.value = response.data;
        isLoading.value=false;
    }
});



// const url2 = 'https://batt116v38.app/https://5xqik6mwgmwxpzjp.public.blob.vercel-storage.com/energie/photos/client/tram-energie-vMkcvtuRGe2YCNRefXCobh1nGCat8I.jpg';
// const url1 = 'http://localhost:5173/interview/information/https://5xqik6mwgmwxpzjp.public.blob.vercel-storage.com/energie/photos/client/tram-energie-vMkcvtuRGe2YCNRefXCobh1nGCat8I.jpg';

const extractSecondUrl = (fullUrl) => {
    const baseUrl = 'http://localhost:5173'; // Définir le baseURL que vous voulez enlever
    console.log('baseUrl', baseUrl);

    // Remplace le baseURL par une chaîne vide pour obtenir l'URL restante
    const extractedUrl = fullUrl.replace(baseUrl, '');
    console.log('extractedUrle', extractedUrl);

    return extractedUrl;
}




</script>

<style scoped></style>
