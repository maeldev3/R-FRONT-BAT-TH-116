<template>
    <div>
        <div v-if="isLoading" class="d-flex justify-content-center">
            <div class="loader dual-loader mx-auto"></div>
        </div>
        <div v-else class="container mt-5">
      <div class="card">
        <div class="card-header">
          <h3>Client Détails</h3>
        </div>
        <div class="card-body">
          <div class="row">
            <div class="col-md-6">
              <p><strong>Réference:</strong> {{ customers.ref }}</p>
              <p><strong>Nom:</strong> {{ customers.name }}</p>
              <p><strong>Prénom:</strong> {{ customers.firstname }}</p>
              <p><strong>Profession:</strong> {{ customers.profession }}</p>
              <p><strong>Adresse:</strong> {{ customers.address }}</p>
              <p><strong>Téléphone:</strong> {{ customers.phone }}</p>
              <p><strong>Type de logement :</strong> {{ customers.type_logement }}</p>
              <p><strong>Habilitation :</strong> {{ customers.lieu_habilitations }}</p>
            </div>
            <div class="col-md-6">
              <p><strong>Nature des travaux :</strong> {{ customers.nature_travaux }}</p>
              <p><strong>Taille du chauffe-eau :</strong> {{ customers.superficie }}</p>
              <p><strong>Zone climatique:</strong> {{ customers.zone_climatique }}</p>
              <p><strong>Contact:</strong> {{ customers.contact }}</p>
              <p><strong>Date:</strong> {{ customers.date_heure_intervation }}</p>
              <p><strong>Type agent:</strong> {{ customers.type_agent }}</p>
              <p><strong>E-mail:</strong> {{ customers.email }}</p>
              <p><strong>Statut:</strong> {{ customers.status }}</p>
              <!-- <p><strong>Amount:</strong> {{ customers.amount }}</p> -->
              <!-- <p><strong>Cumac:</strong> {{ customers.cumac }}</p> -->
            </div>
          </div>
        </div>
      </div>
    </div>
    </div>
</template>

<script setup>
  import { ref, onMounted } from 'vue';
  import { useRouter, useRoute } from 'vue-router';
  import { apiClient } from '@/config/api.config';
  import { useMeta } from '@/composables/use-meta';
  useMeta({ title: 'Détail Client' });
  const router = useRouter();
  const route = useRoute();
  const isLoading = ref(false);

  const customers = ref({});
  const fetchClientData = async () => {
    try {
      isLoading.value = true;
      const response = await apiClient.get(`/customer/${route.params.id}`);
      customers.value = response.data;
    //   Object.assign(formData.value, response.data);
      isLoading.value = false;
    } catch (error) {
      console.error('Error fetching user data:', error);
      isLoading.value = false;
    }
  };
  
  onMounted(() => {
    fetchClientData();
});

</script>

<style lang="scss" scoped>

</style>