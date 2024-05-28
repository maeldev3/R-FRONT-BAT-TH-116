<template>
  <div class="container mt-5">
    <div class="row mb-4 justify-content-between align-items-center">
      <div class="col-md-6">
        <h2>Liste des factures</h2>
      </div>
      <div class="col-md-auto">
        <router-link to="/invoice/add" class="btn btn-primary" type="button">Ajouter</router-link>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      </div>
    </div>

    <div v-else-if="invoices.length > 0">
      <div class="table-responsive">
        <table class="table table-striped table-hover">
          <thead>
            <tr>
              <th scope="col">#</th>
              <th scope="col">Numéro de facture</th>
              <th scope="col">Date de création</th>
              <th scope="col">Montant</th>
              <th scope="col">Statut</th>
              <th scope="col">Actions</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(invoice, index) in invoices" :key="invoice.id">
              <th scope="row">{{ index + 1 }}</th>
              <td>{{ invoice.invoiceNumber }}</td>
              <td>{{ invoice.createdDate | formatDate }}</td>
              <td>{{ invoice.amount | formatCurrency }}</td>
              <td>{{ invoice.status }}</td>
              <td>
                <button
                  class="btn btn-sm btn-info"
                  @click="viewInvoice(invoice.id)"
                >Voir</button>
                <button
                  class="btn btn-sm btn-danger"
                  @click="deleteInvoice(invoice.id)"
                >Supprimer</button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <div class="d-flex justify-content-center mb-5">
        <nav aria-label="Page navigation">
          <ul class="pagination">
            </ul>
        </nav>
      </div>

    </div>

    <div v-else>
      <p class="text-center">Aucune facture trouvée.</p>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { apiClient } from "@/config/api.config";
import { Modal } from 'bootstrap';

    const invoices = ref([]);
    const isLoading = ref(true);

    // Load invoices from API (replace with your actual data fetching logic)
    const loadInvoices = async () => {
      isLoading.value = true;
      try {
        const response = await apiClient.get('/invoices');
        console.log('response',response.data);
        invoices.value = response.data;
      } catch (error) {
        console.error('Failed to load invoices:', error);
      } finally {
        isLoading.value = false;
      }
    };

    onMounted(async ()=>{
      console.log('resr');
      loadInvoices();
      const invoiceResponce = await apiClient.get('/invoices');
       invoices.value = invoiceResponce.data;
    })
    
    // const viewInvoice = (invoiceId) => {
    //   router.push(`/invoice/${invoiceId}`);
    // };

  
    // const deleteInvoice = async (invoiceId) => {
    //   if (confirm('Voulez-vous vraiment supprimer cette facture ?')) {
    //     try {
    //       const response = await fetch(`/api/invoices/${invoiceId}`, {
    //         method: 'DELETE',
    //       });
    //       if (response.ok) {
    //         invoices.value = invoices.value.filter((invoice) => invoice.id !== invoiceId);
    //       } else {
    //         console.error('Failed to delete invoice:', response);
    //       }
    //     } catch (error) {
    //       console.error('Failed to delete invoice:', error);
    //     }
    //   }
    // };


    
  

</script>

<style scoped>
.table {
  margin-bottom: 0;
}
</style>
