<template>
  <div class="container ">
    <div class="row justify-content-between align-items-center">
      <div class="d-flex justify-content-center">
        <h6>Informations factures, interventions et attestations</h6>
      </div>
    </div>

    <div v-if="isLoading">
      <div class="d-flex justify-content-center mt-5">
        <div class="spinner-border text-primary" role="status" aria-hidden="true"></div>
      </div>
    </div>

    <div v-else-if="invoices.length > 0">
      <div class="row row-cols-1 row-cols-md-2 g-4 mb-5">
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
  import "@/assets/css/invoice/invoice.css";
  
  const invoices = ref([]);
  const isLoading = ref(true);
  
  const loadInvoices = async () => {
    isLoading.value = true;
    try {
      const response = await apiClient.get('/invoices');
      console.log('response.data;',response.data);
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
  
  </style>
  