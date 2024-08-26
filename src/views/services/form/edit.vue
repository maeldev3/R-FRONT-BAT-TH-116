<template>
  <div class="user-edit-container">
    <div class="header">
      <h2>Modifier Information utilisateur</h2>
    </div>

    <form @submit.prevent="updateUser" class="form-container">
      <!-- Avatar Upload -->
      <div class="form-group avatar-group">
        <label for="avatar">Photos de profile</label>
        <div class="avatar-upload">
          <input type="file" @change="handleFileUpload" class="file-input" />
          <img v-if="user.avatar" :src="user.avatar" alt="User Avatar" class="avatar-preview" />
          <span v-else class="avatar-placeholder">Telecharger Photos</span>
        </div>
      </div>

   <!-- Name and Firstname -->
      <div class="form-group">
        <label for="name">Nom</label>
        <input v-model="user.name" type="text" id="name" class="input" placeholder="Name" />
      </div>

      <div class="form-group">
        <label for="firstname">Prénom</label>
        <input v-model="user.firstname" type="text" id="firstname" class="input" placeholder="Firstname" />
      </div>

      <!-- Profession -->
      <div class="form-group">
        <label for="profession">Profession</label>
        <input v-model="user.profession" type="text" id="profession" class="input" placeholder="Profession" />
      </div>

      <!-- Address and Phone -->
      <div class="form-group">
        <label for="address">Adresse</label>
        <input v-model="user.address" type="text" id="address" class="input" placeholder="Address" />
      </div>

      <div class="form-group">
        <label for="phone">Téléphone</label>
        <input v-model="user.phone" type="tel" id="phone" class="input" placeholder="Phone" />
      </div>

        

      <!-- Submit Button -->
      <button type="submit" class="submit-button">Modifier</button>
    </form>
  </div>
</template>

<script setup>
import { onMounted, ref } from 'vue';
import { apiClient } from "@/config/api.config";
import { useRoute } from 'vue-router';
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

// Handle file upload and preview
const handleFileUpload = (event) => {
  const file = event.target.files[0];
  if (file) {
    user.value.avatar = URL.createObjectURL(file);
  }
};

// Handle form submission
const updateUser = () => {
  console.log("Updated User Info:", user.value);
  // Implement API call or further logic here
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
.user-edit-container {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  background-color: #f9f9f9;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.header {
  text-align: center;
  margin-bottom: 20px;
}

.form-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.form-group {
  display: flex;
  flex-direction: column;
}

.label {
  font-weight: bold;
  margin-bottom: 5px;
}

.input {
  padding: 10px;
  border-radius: 6px;
  border: 1px solid #ddd;
}

.avatar-group {
  display: flex;
  flex-direction: column;
  align-items: center; /* Center the avatar horizontally */
  gap: 10px;
}

.avatar-upload {
  position: relative;
  width: 150px;
  height: 150px;
  border-radius: 50%;
  overflow: hidden;
  border: 2px dashed #ccc;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
}

.avatar-preview {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.avatar-placeholder {
  font-size: 14px;
  color: #888;
}

.file-input {
  opacity: 0;
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  cursor: pointer;
}

.submit-button {
  padding: 12px;
  background-color: #2196f3;
  color: white;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-size: 16px;
  text-align: center;
  margin-top: 20px;
}

.submit-button:hover {
  background-color: #1976d2;
}
</style>
