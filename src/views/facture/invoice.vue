
<template>
  <div class="container mt-5">
    <div class="row mb-4 justify-content-between align-items-center">
      <div class="col-md-6">
        <h2>Informations factures, interventions et attestations</h2>
      </div>
      <div class="col-md-auto">
        <router-link to="/invoice/add" class="btn btn-primary" type="button">
          Ajouter une facture
        </router-link>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      </div>
    </div>

    <div v-else-if="invoices.length > 0">
      <div class="row row-cols-1 row-cols-md-2 g-4">
        <template v-for="(invoice, index) in invoices" :key="invoice.id">
          <div class="col">
            <div class="card mb-3">
              <div class="card-header d-flex justify-content-between">
                <h5 class="card-title">Facture {{ invoice.intervention.facture }}</h5>
                <div class="d-flex">
                  <router-link
                    :to="{ path: '/intervention/' + invoice.intervention.id }"
                    class="btn btn-sm btn-info me-2"
                  >
                    Intervention
                  </router-link>
                  <router-link  :to="{ path: '/attestation/detail/' + invoice.intervention.id }" class="btn btn-sm btn-secondary">
                    Attestation
                  </router-link>
                </div>
              </div>
              <div class="card-body">
                <p class="card-text">
                  Date de création : {{ invoice.createdDate | formatDate }}
                </p>
                <p class="card-text">
                  Montant : {{ invoice.amount | formatCurrency }}
                </p>
                <p class="card-text">
                  Statut : {{ invoice.status }}
                </p>
              </div>
            </div>
          </div>
        </template>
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
      
      const viewInvoice = (invoiceId) => {
        router.push(`/invoice/${invoiceId}`);
      };
  
    
      const deleteInvoice = async (invoiceId) => {
        if (confirm('Voulez-vous vraiment supprimer cette facture ?')) {
          try {
            const response = await apiClient.delete(`/invoices/${invoiceId}`, {
              method: 'DELETE',
            });
            if (response.ok) {
              invoices.value = invoices.value.filter((invoice) => invoice.id !== invoiceId);
            } else {
              console.error('Failed to delete invoice:', response);
            }
          } catch (error) {
            console.error('Failed to delete invoice:', error);
          }
        }
      };
  
  
      
    
  
  </script>
  
  <style scoped>
  .table {
    margin-bottom: 0;
  }
  </style>
  