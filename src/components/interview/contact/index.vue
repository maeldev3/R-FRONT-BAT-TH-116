<template>
    <div>
        <div class="fq-article-section">
            <div class="row">
                <div class="col-lg-3 col-md-6 mb-lg-0 mb-4">
                    <div class="card">
                        <img :src="perso" alt="faq-video-tutorials" class="card-img-top" />
                        <div class="card-body">
                            <div class="fq-rating">
                                <svg v-for="i in 5" :key="i" xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                    viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                    stroke-linecap="round" stroke-linejoin="round" class="feather feather-star checked">
                                    <polygon
                                        points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2">
                                    </polygon>
                                </svg>
                            </div>
                            <h5 class="card-title">Developpeur</h5>
                            <p class="card-text">Acheter produit numeros serie : 83930</p>
                            <p class="meta-text">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round" class="feather feather-calendar">
                                    <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                    <line x1="16" y1="2" x2="16" y2="6"></line>
                                    <line x1="8" y1="2" x2="8" y2="6"></line>
                                    <line x1="3" y1="10" x2="21" y2="10"></line>
                                </svg>
                                May 6, 2020
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
import perso from '../../../../public/assets/photos/profil/profile-32.jpeg';
</script>

<style  scoped></style>