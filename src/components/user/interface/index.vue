<template>
  <div class="user-settings">
    <div class="header">
      <h2>User Settings</h2>
    </div>
    <div class="settings-group">
      <h3>Language</h3>
      <select v-model="language">
        <option value="fr">Français</option>
        <option value="en">English</option>
        <!-- Add more languages here -->
      </select>
    </div>
    <div class="settings-group">
      <h3>Homepage</h3>
      <input type="text" v-model="homepage" placeholder="Default Homepage" />
    </div>
    <div class="settings-group">
      <h3>Theme</h3>
      <label>
        <input type="radio" v-model="theme" value="eldy" /> Eldy
      </label>
      <label>
        <input type="radio" v-model="theme" value="md" /> MD
      </label>
    </div>
    <button @click="saveSettings">Save Settings</button>
  </div>
</template>

<script>
export default {
  data() {
    return {
      language: 'fr',
      homepage: '',
      theme: 'eldy',
    };
  },
  methods: {
    saveSettings() {
      // Save logic here
      console.log('Settings saved:', this.language, this.homepage, this.theme);
    },
  },
};
</script>

<style scoped>
.user-settings {
  padding: 20px;
  background-color: #fff;
  border-radius: 5px;
}
.header {
  margin-bottom: 20px;
}
.settings-group {
  margin-bottom: 15px;
}
button {
  background-color: #6200ea;
  color: white;
  padding: 10px 15px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
}
button:hover {
  background-color: #3700b3;
}
</style>
