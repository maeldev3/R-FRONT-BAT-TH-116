
<template>
  <div class="dashboard">
    <h1>Tableau de Bord Administrateur Bâtiment</h1>

    <div v-if="isLoading">
      <p>Chargement en cours...</p>
    </div>

   
    <div v-else>
      <div class="card" :class="{ 'building-count': buildingCount.value > 0, 'user-count': userCount.value > 0 }">
        <h3>Nombre de Bâtiments</h3>
        <p>{{ buildingCount }}</p>
      </div>

      <div class="card" :class="{ 'building-count': buildingCount.value > 0, 'user-count': userCount.value > 0 }">
        <h3>Nombre d'Utilisateurs</h3>
        <p>{{ userCount }}</p>
      </div>
    </div>
  
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";

const isLoading = ref(false);
const userCount = ref({});
const buildingCount = ref({});

onMounted(async () => {
  isLoading.value = true;
  try {
    const temp = await apiClient.get('/counts');
    console.log('temps',temp)
    buildingCount.value = temp.data.buildingCount;
    userCount.value = temp.data.userCount;
  } catch (error) {
    console.error('Erreur lors de la récupération des counts:', error);
  } finally {
    isLoading.value = false;
  }
});
</script>

<style scoped>
.dashboard {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-around;
  margin: 20px;
}

.card {
  padding: 15px;
  border: 1px solid #ddd;
  border-radius: 5px;
  margin: 10px;
  text-align: center;
}

.card p {
  font-size: 20px;
  font-weight: bold;
  color: #333; /* Adjust color as desired */
}

/* Conditional styling for building and user counts */
.building-count {
  color: #007bff; /* Blue for building count */
}

.user-count {
  color: #28a745; /* Green for user count */
}
</style>
