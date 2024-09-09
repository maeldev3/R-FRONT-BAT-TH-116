
<template>
  <div class="permissions-table">
    <div class="permissions-section" v-for="role in role_with_permissions" :key="role.title">
      <div class="d-flex justify-content-between align-items-center section-header" @click="toggleSection(role)">
        <div class="d-flex align-items-center">
          <i class="me-2"></i>
          <h5 class="mb-0">{{ role.name }}</h5>
        </div>
        <button class="btn btn-sm" :class="{ 'btn-primary': role.expanded }">
          <i :class="role.expanded ? 'bi bi-folder-minus' : 'bi bi-folder-plus'"></i>
        </button>
      </div>
      <div  class="section-content">
        <div class="row">
          <div v-for="(permission, index) in role.permissions" :key="permission.id" class="col-6">
            <div class="permission-item">
              <div class="d-flex justify-content-between align-items-center">
                <span>{{ permission.name }}</span>
                <div class="form-check form-switch">
                <input
                      :checked="permission.hasPermission"
                    @change="updatePermission(role, permission, $event)"
                    class="form-check-input"
                    type="checkbox"
                    role="switch"
                    :id="'permission-' + permission.id"
                  />
                  </div>
              </div>
              <div v-if="(index + 1) % 2 === 0" class="w-100"></div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useRouter, useRoute } from 'vue-router';
import { apiClient } from '@/config/api.config';
import Multiselect from '@suadelabs/vue3-multiselect';
import '@suadelabs/vue3-multiselect/dist/vue3-multiselect.css';
const route = useRoute();

  const options3 = ref(['Locataire', 'Proprietaire']);
    const form=ref({
        role_id:''
    });
    const role_with_permissions=ref([]);
    onMounted(async()=>{

    const responseRole = await apiClient.get(`/permissions/filtreModel/${route.params.id}`);
    console.log('responseRole',responseRole)
    const response = await apiClient.get(`/permissions/${route.params.id}`);
    console.log('test role all',response)
    // role_with_permissions.value = responseRole.data;
    
    role_with_permissions.value = response.data;
    // console.log('role_with_permissions',role_with_permissions.value);
    })

    const  updatePermission = async (role,permission,event)=> {
      try {
        const isEnabled = event.target.checked;
        await apiClient.post('/permissions/update', {
          role_id: role.id, // Assure-toi que roleId est passé dans section
          permission_id: permission.id,
          enabled: isEnabled,
          model_id:route.params.id
        });
        // console.log('Permission updated successfully');
      } catch (error) {
        console.error('Erreur lors de la mise à jour de la permission :', error);
      }
    }

    

  


</script>



<style scoped>
.permissions-table {
  margin: 20px;
}

.permissions-section {
  margin-bottom: 20px;
}

.section-header {
  cursor: pointer;
  padding: 10px;
  border-bottom: 1px solid #dee2e6;
}

.section-content {
  padding: 10px;
  border: 1px solid #dee2e6;
  border-top: none;
}

.permission-item {
  padding: 10px;
  border-bottom: 1px solid #dee2e6;
}

.permission-item:last-child {
  border-bottom: none;
}

.permission-item .d-flex {
  align-items: center;
}

.permission-item input[type="checkbox"] {
  margin-left: auto;
}

.btn-primary {
  background-color: #007bff;
  border-color: #007bff;
}

.btn-sm {
  padding: 0.25rem 0.5rem;
  font-size: 0.875rem;
  border-radius: 0.2rem;
}

.bi {
  font-size: 1.25rem;
}

</style>