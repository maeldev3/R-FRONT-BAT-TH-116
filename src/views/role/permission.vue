<template>
  <div class="card-body">
    <div v-for="permission in permissions" :key="permission.id">
    <div class="role-information">
      <div class="role-name">
        <h2>{{ permission.name }}</h2>
      </div>
      <div class="role-description">
      <p>{{ permission.guard_name }}</p>
      </div>
    </div>
  </div>
  </div>
</template>

<style scoped>
/* Style the role information container */
.role-information {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 20px;
  border: 1px solid #ddd;
  border-radius: 5px;
}

/* Style the role name */
.role-name {
  margin-bottom: 10px;
}

/* Style the role description (only displayed if available) */
.role-description {
  font-style: italic;
  color: #888;
}
</style>
<script setup>
import { computed, onMounted } from 'vue';
import { useStore } from 'vuex';
const store = useStore();

const permissions = computed(() => store.getters.allPermission);
const isLoading = computed(() => store.getters.isLoadingPermission);

onMounted(() => {
  store.dispatch('fetchPermission');
});
</script>


<style></style>