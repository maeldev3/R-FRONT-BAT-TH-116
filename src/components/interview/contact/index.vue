<template>
    <div>
       <div class="card mb-3">
      <div class="row g-0">
        <div class="col-md-4">
         <!-- <img src="https://via.placeholder.com/150" class="img-fluid rounded-start" alt="User Image"> -->
          <div v-if="user?.images && user?.images.length > 0">
                        <img :src="user?.images[0].url" alt="" width="250" />
          </div>
          <div v-else>
              <img :src="avatar" width="280" class="img-fluid rounded-start" alt="User Image" />
          </div>

        </div>
        <div class="col-md-8">
          <div class="card-body">
            <h5 class="card-title">Détails de l'utilisateur</h5>
            <ul class="list-group list-group-flush">
              <li class="list-group-item"><strong>Référence:</strong> {{ user.ref }}</li>
              <li class="list-group-item"><strong>Nom:</strong> {{ user.name }}</li>
              <li class="list-group-item"><strong>Prénom:</strong> {{ user.firstname }}</li>
              <li class="list-group-item"><strong>Profession:</strong> {{ user.profession }}</li>
              <li class="list-group-item"><strong>Adresse:</strong> {{ user.address }}</li>
              <li class="list-group-item"><strong>Téléphone:</strong> {{ user.phone }}</li>
              <li class="list-group-item"><strong>Type de Logement:</strong> {{ user.type_logement }}</li>
              <li class="list-group-item"><strong>Lieu d'Habilitations:</strong> {{ user.lieu_habilitations }}</li>
              <li class="list-group-item"><strong>Nature des Travaux:</strong> {{ user.nature_travaux }}</li>
              <li class="list-group-item"><strong>Superficie:</strong> {{ user.superficie }}</li>
              <li class="list-group-item"><strong>Zone Climatique:</strong> {{ user.zone_climatique }}</li>
              <li class="list-group-item"><strong>Contact:</strong> {{ user.contact }}</li>
              <li class="list-group-item"><strong>Date et Heure d'Intervention:</strong> {{ user.date_heure_intervention }}</li>
              <li class="list-group-item"><strong>Type d'Agent:</strong> {{ user.type_agent }}</li>
              <li class="list-group-item"><strong>Email:</strong> {{ user.email }}</li>
              <li class="list-group-item"><strong>Statut:</strong> {{ user.status }}</li>
              <li class="list-group-item"><strong>Revenus Fiscaux:</strong> {{ user.revenus_fiscal }}</li>
              <li class="list-group-item"><strong>Numéro Fiscal:</strong> {{ user.numeros_fiscal }}</li>
              <li class="list-group-item"><strong>Nombre de Personnes:</strong> {{ user.nombre_persone }}</li>
              <li class="list-group-item"><strong>Numéro TVA:</strong> {{ user.numeros_tva }}</li>
              <li class="list-group-item"><strong>Numéro de Contrat EDF:</strong> {{ user.numeros_contrat_edf }}</li>
              <li class="list-group-item"><strong>Numéro de Contrat EDL:</strong> {{ user.numeros_contrat_edl }}</li>
              <li class="list-group-item"><strong>Observations:</strong> {{ user.observation }}</li>
              <li class="list-group-item"><strong>Bénéficiaire:</strong> {{ user.beneficiaire }}</li>
              <li class="list-group-item"><strong>Montant:</strong> {{ user.amount }}</li>
              <li class="list-group-item"><strong>Cumac:</strong> {{ user.cumac }}</li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  
    </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import avatar from '../../../../public/assets/photos/profil/file-preview.png';
import { apiClient } from "@/config/api.config";
import { useRouter, useRoute } from 'vue-router';
const intervention = ref({});
const route = useRoute();
const isLoading =ref(false);
import perso from '../../../../public/assets/photos/profil/profile-32.jpeg';
const user = ref({});

onMounted(async () => {
    console.log('route.params.id', route.params.id);
    // route.params.id = 14;
    if (route.params.id) {
        isLoading.value=true;
        const response = await apiClient.get(`/interventions/${route.params.id}`);
        intervention.value = response.data;
        console.log('response.data',response.data);
        user.value =response.data.customer;
        isLoading.value=false;
    }
});


</script>

<style  scoped></style>