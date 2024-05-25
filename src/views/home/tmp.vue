<template>
    <div class="dashboard">
      <h1>Tableau de Bord Administrateur Bâtiment</h1>
      <div class="card">
        <h3>Nombre de Bâtiments</h3>
        <p>{{ buildingCount }}</p>
      </div>
      <div class="card">
        <h3>Nombre d'Utilisateurs</h3>
        <p>{{ userCount }}</p>
      </div>
      <div class="chart-container">
        <canvas id="myChart" width="400" height="200"></canvas> </div>
    </div>
  </template>
  
  <script setup>
  import { ref, onMounted } from 'vue';
  import { Chart as ChartJS } from 'chart.js'; // Assuming you choose Chart.js
  
  const buildingCount = ref(0);
  const userCount = ref(0);
  
  // Replace with your data fetching logic (e.g., API call)
  function fetchData() {
    buildingCount.value = 10;
    userCount.value = 25;
    // Fetch data for charts and update chartData ref
    // ... (your data fetching code here)
  }
  
  const chartData = ref({
    // Example chart data structure for Chart.js (modify as needed)
    labels: ['Buildings', 'Users'],
    datasets: [{
      label: 'Data',
      data: [buildingCount.value, userCount.value],
      backgroundColor: [
        'rgba(255, 99, 132, 0.2)', // Blue for buildings
        'rgba(54, 162, 235, 0.2)', // Green for users
      ],
      borderColor: [
        'rgba(255, 99, 132, 1)',
        'rgba(54, 162, 235, 1)',
      ],
      borderWidth: 1,
    }],
  });
  
  onMounted(() => {
    fetchData();
  
    const ctx = document.getElementById('myChart').getContext('2d');
    new ChartJS(ctx, {
      type: 'bar', // Change chart type as needed (e.g., 'pie', 'line')
      data: chartData.value,
      options: {
        scales: {
          yAxes: [{
            ticks: {
              beginAtZero: true,
            },
          }],
        },
      },
    });
  });
  </script>
  
  <style scoped>
    /* ... (same styles as before) */
    .chart-container {
      width: 50%; /* Adjust chart container width as needed */
      margin: 0 auto; /* Center the chart horizontally */
    }
  </style>
  