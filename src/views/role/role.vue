<template>
  <div class="card-body">
    <div v-for="role in roles" :key="role.id">
    <div class="role-information">
      <div class="role-name">
        <h2>{{ role.name }}</h2>
      </div>
      <div class="role-description">
        <p>{{ role.guard_name }}</p>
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

const roles = computed(() => store.getters.allRoles);

const isLoading = computed(() => store.getters.isLoading);

onMounted(() => {
  store.dispatch('fetchRoles');
});
</script>


<style></style>