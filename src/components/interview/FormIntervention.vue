<template>
  <div class="">
    <h1>Intervention</h1>

    <div v-if="isLoading" class="d-flex justify-content-center">
      <div class="loader mx-auto"></div>
    </div>
    <div v-else>
      <form @submit.prevent="handleSubmit" class="task-form">

        <div class="form-row">
            <div class="form-group col-md-4">
              <label for="date">Date début :</label>
              <input type="date" id="date" class="form-control" v-model="form.date_debut" required>
            </div>
            <div class="form-group col-md-4">
              <label for="date">Date fin :</label>
              <input type="date" id="date" class="form-control" v-model="form.date_fin" required>
            </div>

            <div class="form-group col-md-4">
              <label for="name">Quantité main d'oeuvre : <span class="text-danger">*</span></label>
              <input type="number" required min="1" id="name" class="form-control" v-model="form.qtt_main_doeuvre">
            </div>

            
          </div>

   

        <div class="form-row">
          <div class="form-group col-md-4">
            <label for="assignedUser">Technicien Assigné :<span class="text-danger">*</span></label>
            <select id="assignedUser" class="form-control form-select" v-model="form.user_id" required>
              <option v-for="user in users" :key="user.id" :value="user.id">{{ user.name }}</option>
            </select>
          </div>
          <div class="form-group col-md-4">
            <label for="client">Client : <span class="text-danger">*</span></label>
            <select id="client" class="form-control form-select" v-model="form.customer_id" required>
              <option v-for="customer in customers" :key="customer.id" :value="customer.id">{{ customer.name }}</option>
            </select>
          </div>
          <div class="form-group col-md-4">
            <label for="client">Produit : <span class="text-danger">*</span></label>
           <multiselect v-model="form.produits" :options="produits" :multiple="true" :taggable="true" :searchable="true" placeholder="Choisir..." selected-label="" select-label="" deselect-label="" @tag="addTag"></multiselect>
         </div>
          
        </div>


        <div class="form-row">
            <div class="form-group col-md-4">
              <label for="vehicle">Motif :</label>
              <input type="text" id="vehicle" class="form-control" v-model="form.motif">
            </div>
            <div class="form-group col-md-4">
            <label for="vehicle">Quantité Total :</label>
            <input type="number" min="1" id="vehicle" class="form-control" v-model="form.qtt_total">
          </div>
          <div class="form-group col-md-4">
            <label for="vehicle">Montant :</label>
            <input type="number" min="1" id="vehicle" class="form-control" v-model="form.montant">
          </div>

          </div>


        <!-- <div class="form-row">
        <div class="form-group col-md-6">
          <label for="name">Cout Materiel : <span class="text-danger">*</span></label>
          <input type="text" id="name" class="form-control" v-model="form.cout_materiel" required>
        </div>
      </div> -->



        <button type="submit" class="btn btn-primary mb-5" :disabled="isSubmitting">
          <span v-if="!isSubmitting">Créer</span>
          <span v-else>
            <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
            Envoi en Cours...
          </span>
        </button>
      </form>
    </div>
  </div>

</template>

<script setup>
import { ref, reactive, onMounted } from 'vue';
import Multiselect from '@suadelabs/vue3-multiselect';
import '@suadelabs/vue3-multiselect/dist/vue3-multiselect.css';

import { apiClient } from "@/config/api.config"; // Assuming apiClient is imported
import { useRouter } from 'vue-router'; // Import `useRouter`
import { useMeta } from '@/composables/use-meta';
useMeta({ title: 'Ajouter intervention' });
const router = useRouter();
const isLoading = ref(false);
//const options4 = ref(['produit1', 'produit2']);


const form = ref({
  motif: '',
  cout_materiel: '',
  date_debut: '',
  date_fin: '',
  qtt_main_doeuvre: null,
  qtt_total: '',
  user_id: null,
  customer_id: null,
  produits: [],
  montant: null
});
const users = ref([]);
const customers = ref([]);
const isSubmitting = ref(false);
const produits = ref([]);
onMounted(async () => {
  console.log('test');
  isLoading.value = true // Set to true initially

  // const userResponse = await apiClient.get('/users');
  // users.value = userResponse.data;
  // console.log('users',users.value);

  // const customerResponse = await apiClient.get('/customer/select');
  // customers.value = customerResponse.data;

  const response = await apiClient.get('/interventions/produitcustomerusers');
  console.log('response',response);
  customers.value = response.data.customers;
  users.value = response.data.users;

    // produits.value = response.data.produits.map(produit => ({
    //       id: produit.id,
    //       displayName: produit.refsociete + ' ' + produit.numeros_series
    //     }));

    produits.value = response.data.produits.map(produit => (produit.numeros_series));
    console.log('produit',produits.value);

  isLoading.value = false // Set to true initially


});
const addTag = (newTag) => {
        produits.value.push(newTag);
        form.value.produits.push(newTag);
    };

const handleSubmit = async () => {
  // form.value.produits = [1, 2];
  console.log('form.value', form.value);
  
  const startDate = new Date(form.value.date_debut);
  const endDate = new Date(form.value.date_fin);

  if (startDate >= endDate) {
    alert('Erreur : La date de début doit être antérieure à la date de fin');
    return; // Prevent form submission if dates are invalid
  }
  isSubmitting.value = true;
  try {
    const response = await apiClient.post('/interventions', form.value);
    console.log('Created interview:', response.data);
    router.push('/interview');
    resetForm();
  } catch (error) {
    console.error('Error creating interview:', error);
  } finally {
    isSubmitting.value = false; // Hide loading indicator
  }
};

const resetForm = () => {
  form.value = {
    name: '',
    vehicule: '',
    name: '',
    date: '',
    autre: '',
    materiel: '',
    user_id: null,
    customer_id: null,
  };
};
</script>


<!-- <template>
      <div class="intervention-form">
        <h1>Créer une Intervention</h1>
        <form @submit.prevent="handleSubmit">
          <div>
            <label for="ref">Référence:</label>
            <input id="ref" v-model="intervention.ref" type="text" />
          </div>
          <div>
            <label for="date_debut">Date de Début:</label>
            <input id="date_debut" v-model="intervention.date_debut" type="date" />
          </div>
          <div>
            <label for="date_fin">Date de Fin:</label>
            <input id="date_fin" v-model="intervention.date_fin" type="date" />
          </div>
          <div>
            <label for="cout_materiel">Coût Matériel:</label>
            <input id="cout_materiel" v-model="intervention.cout_materiel" type="text" />
          </div>
          <div>
            <label for="cumac">Cumac:</label>
            <input id="cumac" class="form-control" v-model="intervention.cumac" type="number" step="0.01" />
          </div>
          <div>
            <label for="montant">Montant:</label>
            <input id="montant" v-model="intervention.montant" type="number" step="0.01" />
          </div>
          
          <div class="form-row">
        <div class="form-group col-md-6">
          <label for="assignedUser">Technicien Assigné :<span class="text-danger">*</span></label>
          <select id="assignedUser" class="form-control form-select" v-model="form.user_id" required>
            <option v-for="user in users" :key="user.id" :value="user.id">{{ user.name }}</option>
          </select>
        </div>
        <div class="form-group col-md-6">
          <label for="client">Client : <span class="text-danger">*</span></label>
          <select id="client" class="form-control form-select" v-model="form.customer_id" required>
            <option v-for="customer in customers" :key="customer.id" :value="customer.id">{{ customer.name }}</option>
          </select>
        </div>
      </div>

          <div>
            <label for="qtt_total">Quantité Totale:</label>
            <input id="qtt_total" v-model="intervention.qtt_total" type="number" />
          </div>
          <div>
            <label for="qtt_mon">Quantité Mon:</label>
            <input id="qtt_mon" v-model="intervention.qtt_mon" type="number" />
          </div>
          <div>
            <label for="motif">Motif:</label>
            <input id="motif" v-model="intervention.motif" type="text" />
          </div>
          <div>
            <label for="is_archived">Archivé:</label>
            <input id="is_archived" v-model="intervention.is_archived" type="checkbox" />
          </div>
          <button type="submit">Créer</button>
        </form>
      </div>
    </template>
    
    <script setup>
    import { ref } from 'vue';
    
    const intervention = ref({
      ref: '',
      date_debut: '',
      date_fin: '',
      cout_materiel: '',
      cumac: 0,
      montant: 0,
      qtt_total: 0,
      qtt_mon: 0,
      motif: '',
      customer_id:null,
      user_id:null,
      produit:[],
      is_archived: false,
    });
    
    const handleSubmit = () => {
      console.log('Intervention:', intervention.value);
      // Envoyer les données au backend ici.
    };
    </script>
    
    <style scoped>
    
    </style>
     -->