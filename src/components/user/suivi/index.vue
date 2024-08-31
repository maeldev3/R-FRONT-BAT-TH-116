<template>
    <div>
             <div class="col-md-4">
          <div class="form-group">
            <label for="superficie">Ajoter Rôle<span class="text-danger">*</span></label>
           <!-- <input required type="number" id="superficie" v-model="formData.superficie" class="form-control"> -->
            <multiselect v-model="form.role_id" :options="options3" :searchable="true" placeholder="Choisir..." selected-label="" select-label="" deselect-label=""></multiselect>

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
  const options3 = ref(['Locataire', 'Proprietaire']);
    const form=ref({
        role_id:''
    });
    const role_with_permissions=ref([]);
    onMounted(async()=>{
    //    await apiClient.get('/roles').subsribe(response=>{
    //         console.log('response',response);
    //     })
    const response = await apiClient.get('/permissions');
    role_with_permissions.value=response.data;
    console.log('role_with_permissions',role_with_permissions.value);

    //  const permissions = await apiClient.get('/roles/withpermission');
    // console.log('permissions',permissions);

    })

</script>

<style  scoped>

</style>