<template>
  <div class="dashboard">
    <h1>Tableau de Bord Administrateur Batiment</h1>
    <div class="card">
      <h3>Nombre de Bâtiments</h3>
      <p>{{ buildingCount }}</p>
    </div>
    <div class="card">
      <h3>Nombre d'Utilisateurs</h3>
      <p>{{ userCount }}</p>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';

const buildingCount = ref(0);
const userCount = ref(0);

// Replace with logic to fetch data (e.g., API call)
function fetchData() {
  // Simulate data retrieval
  buildingCount.value = 10;
  userCount.value = 25;
}

fetchData();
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

.building-count {
  color: #007bff; /* Blue for building count */
}

.user-count {
  color: #28a745; /* Green for user count */
}

</style>
