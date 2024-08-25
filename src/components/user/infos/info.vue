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
        <p class="status" :class="user.is_active ? 'active' : 'inactive'">
          {{ user.is_active ? 'Actif' : 'Inactif' }}
        </p>
      </div>
    </div>

    <!-- User Details Section -->
    <div class="user-body">
      <table class="user-details-table">
        <tbody>
          <tr>
            <th>Nom</th>
            <td>{{ user.name || 'Nom non disponible' }}</td>
          </tr>
          <tr>
            <th>Prénom</th>
            <td>{{ user.firstname || 'Prénom non disponible' }}</td>
          </tr>
          <tr>
            <th>Profession</th>
            <td>{{ user.profession || 'Profession non disponible' }}</td>
          </tr>
          <tr>
            <th>Adresse</th>
            <td>{{ user.address || 'Adresse non disponible' }}</td>
          </tr>
          <tr>
            <th>Téléphone</th>
            <td>{{ user.phone || 'Téléphone non disponible' }}</td>
          </tr>
          <tr>
            <th>Type de logement</th>
            <td>{{ user.type_logement || 'Type de logement non disponible' }}</td>
          </tr>
          <tr>
            <th>Lieu d’habilitations</th>
            <td>{{ user.lieu_habilitations || 'Lieu d’habilitations non disponible' }}</td>
          </tr>
          <tr>
            <th>Nature des travaux</th>
            <td>{{ user.nature_travaux || 'Nature des travaux non disponible' }}</td>
          </tr>
          <tr>
            <th>Superficie</th>
            <td>{{ user.superficie || 'Superficie non disponible' }}</td>
          </tr>
          <tr>
            <th>Zone climatique</th>
            <td>{{ user.zone_climatique || 'Zone climatique non disponible' }}</td>
          </tr>
          <tr>
            <th>Date/Heure d’intervention</th>
            <td>{{ user.date_heure_intervation || 'Date/Heure d’intervention non disponible' }}</td>
          </tr>
          <tr>
            <th>Type d’agent</th>
            <td>{{ user.type_agent || 'Type d’agent non disponible' }}</td>
          </tr>
          <tr>
            <th>Contact</th>
            <td>{{ user.contact || 'Contact non disponible' }}</td>
          </tr>
          <tr>
            <th>Signature</th>
            <td><textarea v-model="user.signature" placeholder="Signature non disponible"></textarea></td>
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
  flex-wrap: wrap;
  justify-content: space-between;
  gap: 10px;
  margin-top: 20px;
}

.user-actions .btn {
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  color: #fff;
  cursor: pointer;
  font-size: 14px;
  flex: 1;
  margin-bottom: 10px;
  text-align: center;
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

/* Responsive Styles */
@media (max-width: 768px) {
  .user-header {
    flex-direction: column;
    align-items: center;
    text-align: center;
  }

  .user-avatar {
    margin-right: 0;
    margin-bottom: 15px;
  }

  .user-info h2 {
    font-size: 20px;
  }

  .user-info .email, .user-info .status {
    font-size: 12px;
  }

  .user-actions {
    flex-direction: column;
    gap: 15px;
  }

  .user-details-table th,
  .user-details-table td {
    padding: 10px;
    font-size: 14px;
  }
}

@media (max-width: 480px) {
  .user-header {
    padding-bottom: 15px;
  }

  .user-avatar {
    width: 60px;
    height: 60px;
  }

  .user-info h2 {
    font-size: 18px;
  }

  .user-info .email, .user-info .status {
    font-size: 12px;
  }

  .user-details-table th,
  .user-details-table td {
    font-size: 12px;
    padding: 8px;
  }

  .user-actions .btn {
    font-size: 12px;
    padding: 8px 16px;
  }
}
</style>
