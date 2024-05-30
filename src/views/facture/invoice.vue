<!-- <template>
  <div class="container mt-5">
    <div class="row mb-4 justify-content-between align-items-center">
      <div class="col-md-6">
        <h2>Informations factures, interventions et attestations</h2>
      </div>
      <div class="col-md-auto">
        <router-link to="/invoice/add" class="btn btn-primary btn-sm" type="button">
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
            <div class="card mb-3" :class="{ 'bg-light': invoice.status === 'Paid' }">
              <div class="card-header d-flex justify-content-between">
                <h5 class="card-title" v-bind:style="{ 'white-space': 'nowrap', 'overflow': 'hidden', 'text-overflow': 'ellipsis' }">{{ invoice.intervention.facture }}</h5>
                <div class="d-flex">
                  <router-link
                    :to="{ path: '/interview/detail/' + invoice.interview_id }"
                    class="btn btn-sm"
                    :class="{ 'btn-success': invoice.status === 'Paid', 'btn-warning': invoice.status === 'Pending', 'btn-danger': invoice.status === 'Overdue' }"
                  >
                    Intervention
                  </router-link>
                  <router-link
                    :to="{ path: '/attestation/detail/' + invoice.operation_id }"
                    class="btn btn-sm btn-secondary"
                  >
                    Attestation
                  </router-link>
                  <button @click="closeInvoice(invoice.id)" class="btn btn-sm btn-warning">Clôturer</button>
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
                  Statut : <span class="badge" v-bind:class="{ 'bg-success': invoice.status === 'Paid', 'bg-warning': invoice.status === 'Pending', 'bg-danger': invoice.status === 'Danger' }">{{ invoice.status }}</span>
                </p>
                <p class="card-text">
                  Matériel : {{ invoice.intervention.materiel }}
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
  
  
      const closeInvoice = async (invoiceId) => {
  if (confirm('Êtes-vous sûr de vouloir clôturer cette facture ?')) {
    // Implement logic to close the invoice using your API client
    // This might involve sending a PATCH request to update the invoice status
  }
};

    
  
  </script>
  
  <style scoped>

.container {
      margin-bottom: 5rem; /* Adjust margin-bottom as needed */
    }
  .card {
  background-color: #fff;
  border: 1px solid #ddd;
  border-radius: 4px;
  margin-bottom: 1rem;
}

.card-header {
  background-color: #f0f9ff;
  padding: 0.75rem 1rem;
}

.card-title {
  font-size: 1.2rem;
  font-weight: bold;
}

.card-text {
  font-size: 0.9rem;
  margin-bottom: 0.5rem;
}

.card-text:last-child {
  margin-bottom: 0;
}
.card:hover {
  background-color: #f5f5f5;
}

.badge.bg-success {
  background-color: #28a745;
  color: #fff;
}

.badge.bg-warning {
  background-color: #ffc107;
  color: #000;
}

.badge.bg-danger {
  background-color: #dc3545;
  color: #fff;
}

  </style>
   -->

   <template>
    <div class="container mt-5">
      <div class="row mb-4 justify-content-between align-items-center">
        <div class="col-md-6">
          <h2>Informations factures, interventions et attestations</h2>
        </div>
        <div class="col-md-auto">
          <router-link to="/invoice/add" class="btn btn-primary btn-sm" type="button">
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
              <div class="card mb-3" :class="{ 'bg-light': invoice.status === 'Paid' }">
                <div class="card-header d-flex justify-content-between">
                  <h5 class="card-title" v-bind:style="{ 'white-space': 'nowrap', 'overflow': 'hidden', 'text-overflow': 'ellipsis' }">{{ invoice.intervention.facture }}</h5>
                  <div class="d-flex">
                    <router-link
                      :to="{ path: '/interview/detail/' + invoice.interview_id }"
                      class="btn btn-sm"
                      :class="{ 'btn-success': invoice.status === 'Paid', 'btn-warning': invoice.status === 'Pending', 'btn-danger': invoice.status === 'Overdue' }"
                    >
                      Intervention
                    </router-link>
                    <router-link
                      :to="{ path: '/attestation/detail/' + invoice.operation_id }"
                      class="btn btn-sm btn-secondary"
                    >
                      Attestation
                    </router-link>
                    <button @click="closeInvoice(invoice.id)" class="btn btn-sm btn-warning">Clôturer</button>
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
                    Statut : <span class="badge" v-bind:class="{ 'bg-success': invoice.status === 'Paid', 'bg-warning': invoice.status === 'Pending', 'bg-danger': invoice.status === 'Danger' }">{{ invoice.status }}</span>
                  </p>
                  <p class="card-text">
                    Matériel : {{ invoice.intervention.materiel }}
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
  
  const invoices = ref([]);
  const isLoading = ref(true);
  
  const loadInvoices = async () => {
    isLoading.value = true;
    try {
      const response = await apiClient.get('/invoices');
      invoices.value = response.data;
    } catch (error) {
      console.error('Failed to load invoices:', error);
    } finally {
      isLoading.value = false;
    }
  };
  
  onMounted(() => {
    loadInvoices();
  });
  
  const closeInvoice = async (invoiceId) => {
    if (confirm('Êtes-vous sûr de vouloir clôturer cette facture ?')) {
      try {
        const response = await apiClient.patch(`/invoices/${invoiceId}/close`);
        if (response.status === 200) {
          const invoice = invoices.value.find(inv => inv.id === invoiceId);
          if (invoice) {
            invoice.tech_closure = true; // Met à jour l'état localement
          }
        } else {
          console.error('Failed to close invoice:', response);
        }
      } catch (error) {
        console.error('Failed to close invoice:', error);
      }
    }
  };
  </script>
  
  <style scoped>
  .container {
    margin-bottom: 5rem; /* Adjust margin-bottom as needed */
  }
  .card {
    background-color: #fff;
    border: 1px solid #ddd;
    border-radius: 4px;
    margin-bottom: 1rem;
  }
  .card-header {
    background-color: #f0f9ff;
    padding: 0.75rem 1rem;
  }
  .card-title {
    font-size: 1.2rem;
    font-weight: bold;
  }
  .card-text {
    font-size: 0.9rem;
    margin-bottom: 0.5rem;
  }
  .card-text:last-child {
    margin-bottom: 0;
  }
  .card:hover {
    background-color: #f5f5f5;
  }
  .badge.bg-success {
    background-color: #28a745;
    color: #fff;
  }
  .badge.bg-warning {
    background-color: #ffc107;
    color: #000;
  }
  .badge.bg-danger {
    background-color: #dc3545;
    color: #fff;
  }
  </style>
  