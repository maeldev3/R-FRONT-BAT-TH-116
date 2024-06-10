   <!-- <template>
    <div class="container mt-5">
      <div class="row mb-4 justify-content-between align-items-center">
        <div class="d-flex justify-content-center">
          <h2>Informations factures, interventions et attestations</h2>
        </div>
        
      </div>
  
      <div v-if="isLoading">
        <div class="d-flex justify-content-center mt-5">
          <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
        </div>
      </div>
  
      <div v-else-if="invoices.length > 0">
        <div class="row row-cols-1 row-cols-md-2 g-4">
          <div v-for="(invoice, index) in invoices" :key="invoice.id">
            <div class="col">
              <div class="card mb-3" :class="{ 'bg-light': invoice.status === 'Paid' }">
                <div class="card-header d-flex justify-content-between">
                  <h5 class="card-title" v-bind:style="{ 'white-space': 'nowrap', 'overflow': 'hidden', 'text-overflow': 'ellipsis' }">{{ invoice.invoiceNumber }}</h5>
                
                </div>
  
                <div class="card-body">
                  <p class="card-text">
                    Date de création : {{ invoice.createdDate | formatDate }}
                  </p>
                  <p class="card-text">
                    Montant : {{ invoice.amount }} $
                  </p>
                  <p class="card-text">
                    Cumac : {{ invoice.cumac }}
                  </p>
                  <p class="card-text">
                    Status : {{ invoice.status }}
                  </p>
                </div>

               
                <div class="card-footer">
              <div class="d-flex justify-content-between"> <router-link
                  :to="{ path: '/interview/detail/' + invoice.interview_id }"
                  class="btn btn-sm"
                  :class="{ 'btn-success': invoice.status === 'Paid', 'btn-warning': invoice.status === 'Pending', 'btn-danger': invoice.status === 'Overdue' }"
                >
                  Intervention
                </router-link>
                
                <router-link
                    :to="{ path: '/signature/attestation/' + invoice.operation_id }"
                    class="btn btn-sm btn-secondary"
                    v-if="invoice.operation_id"
                  >
                    Attestation
                  </router-link>
              
                <span v-if="invoice.status === 'Closed'" class="badge badge-success mt-3">Clôturé</span>
                <span v-else-if="invoice.status === 'Pending'" class="badge badge-warning mt-1">En attente</span>
                <span v-else class="badge badge-danger">Ouvert</span>
            
              </div>
            </div>
              </div>
            </div>
          </div>
        </div>
      </div>
  
      <div v-else>
        <p class="text-center">Aucune facture trouvée.</p>
      </div>
    </div>
  </template>
   -->



<template>
  <div class="container mt-5">
    <div class="row mb-4 justify-content-between align-items-center">
      <div class="d-flex justify-content-center">
        <h2>Informations factures, interventions et attestations</h2>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      </div>
    </div>

    <div v-else-if="invoices.length > 0">
      <div class="row row-cols-1 row-cols-md-2 g-4">
        <div v-for="(invoice, index) in invoices" :key="invoice.id">
          <div class="col">
            <div class="card mb-3" :class="{ 'bg-light': invoice.status === 'Paid' }">
              <div class="card-header d-flex justify-content-between">
                <h5 class="card-title" v-bind:style="{ 'white-space': 'nowrap', 'overflow': 'hidden', 'text-overflow': 'ellipsis' }">{{ invoice.invoiceNumber }}</h5>
              </div>

              <div class="card-body">
                <p class="card-text">
                  Date de création : {{ invoice.createdDate | formatDate }}
                </p>
                <p class="card-text">
                  Montant : {{ invoice.amount }} $
                </p>
                <p class="card-text">
                  Cumac : {{ invoice.cumac }}
                </p>
                <p class="card-text">
                  Status : {{ invoice.status }}
                </p>
              </div>

              <div class="card-footer">
                <div class="d-flex flex-wrap justify-content-between">
                  <router-link :to="{ path: '/interview/detail/' + invoice.interview_id }" class="btn btn-sm" :class="{ 'btn-success': invoice.status === 'Paid', 'btn-warning': invoice.status === 'Pending', 'btn-danger': invoice.status === 'Overdue' }">
                    Intervention
                  </router-link>

                  <router-link :to="{ path: '/signature/attestation/' + invoice.operation_id }" class="btn btn-sm btn-secondary" v-if="invoice.operation_id">
                    Attestation
                  </router-link>

                  <span v-if="invoice.status === 'Closed'" class="badge badge-success mt-3">Clôturé</span>
                  <span v-else-if="invoice.status === 'Pending'" class="badge badge-warning mt-1">En attente</span>
                  <span v-else class="badge badge-danger">Ouvert</span>
                </div>
              </div>
            </div>
          </div>
        </div>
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


  .row {
  /* Adjust margins for better spacing on mobile */
  margin: 0 -1rem;
}

.col,
.card {
  /* Reduce margin and padding for compact view on mobile */
  margin: 0.5rem 1rem;
  padding: 0.75rem 1rem;
}

@media (max-width: 768px) {
  .row {
    /* Adjust column count for smaller screens */
    flex-wrap: wrap;
  }

  .card-header h5 {
    /* Increase font size for better readability */
    font-size: 1rem;
  }

  .card-body,
  .card-footer {
    /* Adjust font size and spacing for better mobile experience */
    font-size: 0.8rem;
  }
}

h2 {
  /* Set a maximum font size */
  font-size: 1.5rem; /* Example: Max font size for h2 */
  line-height: 1.5; /* Adjust line height for better readability */
  margin-bottom: 1rem; /* Add some margin below the heading */
  text-overflow: ellipsis; /* Truncate long text with ellipsis */
  white-space: nowrap; /* Prevent text wrapping to multiple lines */
  overflow: hidden; /* Hide overflowed text */
}

@media (max-width: 768px) {
  h2 {
    font-size: 1.2rem; /* Adjust font size for smaller screens */
  }
}


  </style>
  