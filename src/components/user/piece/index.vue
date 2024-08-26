<template>
  <div class="add-category-container">
    <div class="header">
      <button @click="goBack" class="back-button">
        <!-- Add back icon -->
        <i class="fas fa-arrow-left"></i>
      </button>
      <h2>Piece Jointe</h2>
    </div>

    <!-- Form Section -->
    <form @submit.prevent="submitForm" class="form-container">
      <!-- Name Input -->
      <div class="form-group">
        <label for="name">Nom</label>
        <input
          v-model="form.name"
          type="text"
          id="name"
          placeholder="Add category name"
          class="input"
        />
      </div>

      <!-- Image Upload -->
      <div class="form-group upload-container">
        <label>Telecharge Photos</label>
        <div
          class="upload-box"
          @dragover.prevent
          @drop.prevent="handleImageDrop"
        >
          <input
            type="file"
            @change="handleImageUpload"
            class="file-input"
            accept="image/*"
          />
          <div class="upload-placeholder">
            <i class="fas fa-upload"></i>
            <p>Faites glisser votre image ici</p>
          </div>
        </div>
      </div>

      <!-- Type Selection -->
      <div class="form-group type-selector">
        <label>Type</label>
        <div class="toggle-buttons">
          <button
            :class="{ active: form.type === 'income' }"
            @click="setType('income')"
          >
            Peice
          </button>
          <button
            :class="{ active: form.type === 'expense' }"
            @click="setType('expense')"
          >
            Document
          </button>
        </div>
      </div>

      <!-- Submit Button -->
      <button type="submit" class="submit-button">Submit</button>
    </form>

    <!-- Footer Navigation (Optional, based on your design) -->
    <div class="footer-nav">
      <i class="fas fa-home"></i>
      <i class="fas fa-plus"></i>
      <i class="fas fa-user"></i>
    </div>
  </div>
</template>

<script setup>
import { reactive } from "vue";

const form = reactive({
  name: "",
  image: null,
  type: "income",
});

// Handle image upload
const handleImageUpload = (event) => {
  const file = event.target.files[0];
  if (file) {
    form.image = URL.createObjectURL(file);
  }
};

// Handle drag-and-drop image upload
const handleImageDrop = (event) => {
  const file = event.dataTransfer.files[0];
  if (file) {
    form.image = URL.createObjectURL(file);
  }
};

// Handle type selection
const setType = (type) => {
  form.type = type;
};

// Handle form submission
const submitForm = () => {
  console.log("Form data:", form);
  // Implement your form submission logic
};

// Handle navigation back
const goBack = () => {
  // Implement your back navigation logic
};
</script>

<style scoped>
.add-category-container {
  padding: 20px;
  max-width: 500px;
  margin: 0 auto;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.header {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
}

.header h2 {
  margin: 0 auto;
  font-size: 20px;
  font-weight: bold;
}

.back-button {
  background: none;
  border: none;
  cursor: pointer;
  font-size: 18px;
}

.form-container {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.input {
  padding: 12px;
  border-radius: 8px;
  border: 1px solid #ccc;
  font-size: 16px;
}

.upload-container {
  position: relative;
}

.upload-box {
  border: 2px dashed #ccc;
  border-radius: 12px;
  padding: 40px;
  text-align: center;
  cursor: pointer;
  position: relative;
}

.upload-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #666;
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

.type-selector {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.toggle-buttons {
  display: flex;
  justify-content: space-between;
  border-radius: 8px;
  overflow: hidden;
  background-color: #f0f0f0;
}

.toggle-buttons button {
  flex: 1;
  padding: 10px;
  font-size: 16px;
  border: none;
  background: none;
  cursor: pointer;
  color: #333;
}

.toggle-buttons button.active {
  background-color: #2196f3;
  color: white;
}

.submit-button {
  padding: 12px;
  border-radius: 8px;
  border: none;
  background-color: #2196f3;
  color: white;
  font-size: 16px;
  cursor: pointer;
  text-align: center;
}

.footer-nav {
  margin-top: 20px;
  display: flex;
  justify-content: space-around;
  font-size: 22px;
  color: #888;
}
</style>
