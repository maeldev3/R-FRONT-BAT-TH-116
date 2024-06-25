<template>
    <div>
        <h1>Mouvements de Stock</h1>
        <table>
            <thead>
                <tr>
                    <th>Produit ID</th>
                    <th>Quantité</th>
                    <th>Type</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                <tr v-for="mouvement in mouvements" :key="mouvement.id">
                    <td>{{ mouvement.produit_id }}</td>
                    <td>{{ mouvement.quantite }}</td>
                    <td>{{ mouvement.type }}</td>
                    <td>{{ mouvement.created_at }}</td>
                </tr>
            </tbody>
        </table>
    </div>
</template>

<script setup>
import { ref, onMounted, watch, computed } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import { useMeta } from '@/composables/use-meta';
    useMeta({ title: 'Mouvement' });
const mouvements = ref([]);

const fetchMouvements = async () => {
    const entrepotId = 1; // Remplacez par l'ID de l'entrepôt concerné
    try {
        const response = apiClient.get(`/entrepots/${entrepotId}/mouvements`);
        mouvements.value = response.data;
    } catch (error) {
        console.error('Erreur lors de la récupération des mouvements:', error);
    }
}
onMounted(() => {
    fetchMouvements();
})
</script>

<style scoped>
/* Ajoutez ici vos styles */
</style>