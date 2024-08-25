<template>
  <div class="user-detail">
    <!-- User Header Section -->
    <div class="user-header">
      <img :src="perso" alt="User Avatar" class="user-avatar" />
      <div class="user-info">
        <h2>{{ user.name || 'Nom non disponible' }}</h2>
        <p class="email">
          <i class="fas fa-envelope"></i> {{ user.email || 'Email non disponible' }}
        </p>
        <p class="status" :class="user.active ? 'active' : 'inactive'">
          {{ user.active ? 'Actif' : 'Inactif' }}
        </p>
      </div>
    </div>

    <!-- User Details Section -->
    <div class="user-body">
      <table class="user-details-table">
        <tbody>
          <tr>
            <th>Identifiant</th>
            <td>{{ user.identifier || 'Identifiant non disponible' }}</td>
          </tr>
          <tr>
            <th>Type</th>
            <td>{{ user.type || 'Type non disponible' }}</td>
          </tr>
          <tr>
            <th>Salarié</th>
            <td><input type="checkbox" v-model="user.isEmployee" disabled /></td>
          </tr>
          <tr>
            <th>Responsable hiérarchique</th>
            <td>{{ user.supervisor || 'Responsable non disponible' }}</td>
          </tr>
          <tr>
            <th>Poste/fonction</th>
            <td>{{ user.position || 'Poste non disponible' }}</td>
          </tr>
          <tr>
            <th>Heures de travail (par semaine)</th>
            <td>{{ user.workHoursPerWeek || 'Heures non disponibles' }}</td>
          </tr>
          <tr>
            <th>Date d'embauche</th>
            <td>{{ user.hireDate || 'Date d\'embauche non disponible' }}</td>
          </tr>
          <tr>
            <th>Date de naissance</th>
            <td>{{ user.birthDate || 'Date de naissance non disponible' }}</td>
          </tr>
          <tr>
            <th>Lien tiers / contact</th>
            <td>{{ user.thirdPartyContact || 'Contact non disponible' }}</td>
          </tr>
          <tr>
            <th>Signature</th>
            <td><textarea v-model="user.signature" placeholder="Signature non disponible"></textarea></td>
          </tr>
          <tr>
            <th>Dernière connexion</th>
            <td>{{ user.lastLogin || 'Date de dernière connexion non disponible' }}</td>
          </tr>
        </tbody>
      </table>
    </div>

    <div class="user-actions">
      <button @click="sendEmail" class="btn email-btn">Envoyer Email</button>
      <button @click="editUser" class="btn edit-btn">Modifier</button>
      <button @click="resetPassword(user.email)" class="btn reset-btn">Régénérer mot de passe</button>
      <button @click="deactivateUser(user.id)" v-if="user.is_active" class="btn deactivate-btn">Désactiver</button>
      <button @click="activateUser(user.id)" v-if="!user.is_active" class="btn btn-success">Activer</button>

      <button @click="deleteUser" class="btn delete-btn">Supprimer</button>
    </div>
  </div>
</template>

<script setup>
import { onMounted, ref } from 'vue';
import { apiClient } from "@/config/api.config";
import { useRoute } from 'vue-router';
import { generatePassword, confirmstatus, showMessage,is_Active } from '@/services/swal';
import perso from '../../../../public/assets/photos/profil/drag-1.jpeg';


const route = useRoute();
const isLoading = ref(false);

const user = ref({
  avatar: "",
  name: '',
  is_active: false,
  firstname: '',
  profession: '',
  address: '',
  phone: '',
  type_logement: '',
  lieu_habilitations: '',
  nature_travaux: '',
  superficie: '',
  zone_climatique: '',
  date_heure_intervation: '',
  type_agent: '',
  email: '',
  password: '',
  passwordConfirmation: '',
  file: null,
  contact: ''
});

const sendEmail = () => {
  alert("Envoyer Email");
};

const editUser = () => {
  alert("Modifier l'utilisateur");
};

const resetPassword = async (email) => {
    const confirmed = await generatePassword('generer mot de passe');
    if (confirmed) {
      try {
        await apiClient.post('/users/generate-password', { email:email });
      } catch (error) {
        console.error('Erreur lors de la régénération du mot de passe:', error);
      }
    }
};

const activateUser = async (userId) => {

   const confirmed = await is_Active('Activer');
    if (confirmed) {
        try {
        await apiClient.patch(`/users/${userId}/activate`);
            user.value.is_active = true;
        } catch (error) {
            console.error('Erreur lors de l\'activation de l\'utilisateur', error);
        }
        showMessage(`Compte a été activé avec succès`, 'success');
    }


  
};

const deactivateUser = async (userId) => {
     const confirmed = await is_Active('Desactiver');
    if (confirmed) {
        try {
            await apiClient.patch(`/users/${userId}/deactivate`);
            user.value.is_active = false;
        } catch (error) {
            console.error('Erreur lors de la désactivation de l\'utilisateur', error);
        }
        showMessage(`Compte a été desactivé avec succès`, 'success');
    }


};

const deleteUser = () => {
  alert("Supprimer l'utilisateur");
};

const fetchClientData = async () => {
  console.log('route.params.id',route.params.id);
  try {
    isLoading.value = true;
    const response = await apiClient.get(`/users/${route.params.id}`);
    Object.assign(user.value, response.data);
    console.log('user.value',user.value);
    isLoading.value = false;
  } catch (error) {
    console.error('Erreur lors de la récupération des données utilisateur:', error);
    isLoading.value = false;
  }
};

onMounted(() => {
  fetchClientData();
});
</script>

<style scoped>
.user-detail {
  font-family: Arial, sans-serif;
  padding: 20px;
  max-width: 900px;
  margin: 0 auto;
  background-color: #f9f9f9;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.user-header {
  display: flex;
  align-items: center;
  border-bottom: 1px solid #ddd;
  padding-bottom: 20px;
}

.user-avatar {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  margin-right: 20px;
}

.user-info {
  flex: 1;
}

.user-info h2 {
  margin: 0;
  font-size: 24px;
}

.user-info .email {
  font-size: 14px;
  color: #666;
  margin-top: 5px;
}

.user-info .status {
  font-size: 14px;
  padding: 5px 10px;
  border-radius: 4px;
  color: #fff;
  margin-top: 5px;
}

.user-info .status.active {
  background-color: #4caf50;
}

.user-info .status.inactive {
  background-color: #f44336;
}

.user-body {
  margin-top: 20px;
}

.user-details-table {
  width: 100%;
  border-collapse: collapse;
}

.user-details-table th,
.user-details-table td {
  padding: 12px;
  text-align: left;
  border-bottom: 1px solid #ddd;
}

.user-details-table th {
  width: 30%;
  background-color: #f2f2f2;
}

.user-details-table td textarea {
  width: 100%;
  height: 80px;
  resize: vertical;
}

.user-actions {
  display: flex;
  justify-content: space-between;
  margin-top: 20px;
}

.user-actions .btn {
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  color: #fff;
  cursor: pointer;
  font-size: 14px;
}

.email-btn {
  background-color: #2196f3;
}

.edit-btn {
  background-color: #ff9800;
}

.reset-btn {
  background-color: #9c27b0;
}

.deactivate-btn {
  background-color: #f44336;
}

.delete-btn {
  background-color: #607d8b;
}
</style>
