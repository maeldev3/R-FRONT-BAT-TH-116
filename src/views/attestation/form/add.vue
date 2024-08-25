<template>
    <div class="mr-4 ml-5 mb-4">
      <div class="text-center mb-4">
        <h2 class="text-primary">FORMULAIRE ATTESTATION SUR L'HONNEUR</h2>
      </div>
      <form @submit.prevent="onSubmit" class="needs-validation mb-5" novalidate>
        <div class="row">
          <div class="col-md-4 mb-3">
            <label for="date_engagement" class="form-label">Date d'engagement:</label>
            <input type="date" class="form-control" id="date_engagement" v-model="engagement.date_engagement" required />
            <span v-if="errors.date_engagement" class="text-danger">{{ errors.date_engagement }}</span>
          </div>
          <div class="col-md-4 mb-3">
            <label for="date_preuve" class="form-label">Date de preuve:</label>
            <input type="date" id="date_preuve" class="form-control" v-model="engagement.date_preuve" required />
            <span v-if="errors.date_preuve" class="text-danger">{{ errors.date_preuve }}</span>

          </div>
          <div class="col-md-4 mb-3">
            <label for="reference_facture" class="form-label">Référence facture:</label>
            <input type="text" disabled id="reference_facture" class="form-control" v-model="engagement.reference_facture" required />
            <span v-if="errors.reference_facture" class="text-danger">{{ errors.reference_facture }}</span>

          </div>
        </div>
  
        <div class="row">
          <div class="col-md-4 mb-3">
            <label for="nom_site" class="form-label">Nom du site:</label>
            <input type="text" id="nom_site" class="form-control" v-model="engagement.nom_site" />
            <span v-if="errors.nom_site" class="text-danger">{{ errors.nom_site }}</span>

          </div>
          <div class="col-md-4 mb-3">
            <label for="adresse_travaux" class="form-label">Adresse des travaux:</label>
            <input type="text" id="adresse_travaux" class="form-control" v-model="engagement.adresse_travaux" required />
           <span v-if="errors.adresse_travaux" class="text-danger">{{ errors.adresse_travaux }}</span>
          </div>
          <div class="col-md-4 mb-3">
            <label for="complement_adresse" class="form-label">Complément d'adresse:</label>
            <input type="text" id="complement_adresse" class="form-control" v-model="engagement.complement_adresse" />
          </div>
          
        </div>
  
        <div class="row">
          <div class="col-md-4 mb-3">
            <label for="code_postal" class="form-label">Code postal:</label>
            <input type="text" id="code_postal" class="form-control" v-model="engagement.code_postal" required />
            <span v-if="errors.code_postal" class="text-danger">{{ errors.code_postal }}</span>

          </div>
          <div class="col-md-4 mb-3">
            <label for="ville" class="form-label">Ville:</label>
            <input type="text" id="ville" class="form-control" v-model="engagement.ville" required />
            <span v-if="errors.ville" class="text-danger">{{ errors.ville }}</span>
          </div>
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input class="form-check-input" v-model="engagement.batiment_residentiel" type="checkbox" id="flexCheckChecked" />
              <label class="form-check-label" for="flexCheckChecked">
                Bâtiment résidentiel ?
              </label>
            </div>
          </div>
        </div>
  
        <div class="row">
          

          <div class="col-md-4 mb-3">
            <label for="marqueSysteme" class="form-label">Marque du Système</label>
            <input type="text" id="marqueSysteme" class="form-control" v-model="engagement.marque_systeme" />
          </div>

          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="chauffe_eau_exist" v-model="engagement.chauffe_eau_exist" />
              <label class="form-check-label" for="chauffe_eau_exist">Chauffe-eau existant ?</label>
            </div>
          </div>
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="achat_mise_en_place_neuf" v-model="engagement.achat_mise_en_place_neuf" />
              <label class="form-check-label" for="achat_mise_en_place_neuf">Achat et mise en place neuf ?</label>
            </div>
          </div>
        </div>
  
        <div class="row">
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="dispositif_classe_a" v-model="engagement.dispositif_classe_a" />
              <label class="form-check-label" for="dispositif_classe_a">Dispositif classe A ?</label>
            </div>
          </div>
          <div class="col-md-4 mb-3">
            <label for="referenceSysteme" class="form-label">Référence du Système</label>
            <input type="text" id="referenceSysteme" class="form-control" v-model="engagement.reference_systeme" />
          </div>

          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="sonde_temperature" v-model="engagement.sonde_temperature" />
              <label class="form-check-label" for="sonde_temperature">Sonde de température ?</label>
            </div>
          </div>
        </div>
  
        <div class="row">
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="serviceAnalyseDonnees" v-model="engagement.service_analyse_donnees" />
              <label class="form-check-label" for="serviceAnalyseDonnees">Service Analyse de Données</label>
            </div>
          </div>
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="equipementPilotage" v-model="engagement.equipement_pilotage" />
              <label class="form-check-label" for="equipementPilotage">Équipement de Pilotage</label>
            </div>
          </div>
          <div class="col-md-4 mb-3">
            <div class="form-check mt-4">
              <input type="checkbox" class="form-check-input" id="mesureConsommation" v-model="engagement.mesure_consommation" />
              <label class="form-check-label" for="mesureConsommation">Mesure de Consommation</label>
            </div>
          </div>
        </div>
  
        <div class="row">
          

          <div class="col-md-4 mb-3">
            <label for="type_logement" class="form-label">Type de logement:</label>
            <select id="type_logement" class="form-control form-select" v-model="engagement.type_logement" required>
              <option value="Maison individuelle">Maison individuelle</option>
              <option value="Appartement">Appartement</option>
            </select>
            <span v-if="errors.type_logement" class="text-danger">{{ errors.type_logement }}</span>
          </div>

          <div class="col-md-4 mb-3">
            <label for="taille_chauffe_eau" class="form-label">Taille du chauffe-eau:</label>
            <select id="taille_chauffe_eau" class="form-control form-select" v-model="engagement.taille_chauffe_eau" required>
              <option value="10-150L">10-150L</option>
              <option value=">150L">&gt;150L</option>
            </select>
            <span v-if="errors.taille_chauffe_eau" class="text-danger">{{ errors.taille_chauffe_eau }}</span>
          </div>
          
         
          <div class="col-md-4 mb-3">
            <label for="zone_climatique" class="form-label">Zone Climatique:</label>
            <select id="zone_climatique" class="form-control form-select" v-model="engagement.zone_climatique" required>
              <option value="H1">H1</option>
              <option value="H2">H2</option>
              <option value="H3">H3</option>
            </select>
            <span v-if="errors.zone_climatique" class="text-danger">{{ errors.zone_climatique }}</span>

          </div>
        </div>

        <div class="form-group mb-5">
        <button type="submit" class="btn btn-primary" :disabled="isLoading">
          <span v-if="!isLoading">Envoyer</span>
          <span v-else>
            <span class="spinner-border spinner-border-sm mr-2" role="status" aria-hidden="true"></span>
            Chargement...
          </span>
        </button>
      </div>
        
</form>


<div ref="invoice" class="container visually-hidden">
  <div class="pr-4 pl-3 pl-4 pt-2 card">
      <div class="invoice-header d-flex justify-content-between align-items-center mb-1">
          <div class="logo-image-tram">
            <img :src="logoUrl" alt="Logo de Tram Energie" class="img-fluid" style="max-height: 90px; max-width: 90px;">
          </div>
          <div class="facture text-end">
            <h5 class="text-dark  mb-1"><strong>FACTURE</strong></h5>
            <p class="mb-1"><strong>Numéros de facture :</strong> FAC123567</p>
            <p class="mb-1"><strong>Date de facturation :</strong> 09/02/2024</p>
            <p class="mb-1"><strong>Date limite de paiment :</strong> 09/03/2024</p>
          </div>
      </div>

      <div class="row mb-3">
          <div class="col-md-6">
              <div class="facture">
                <p class="text-dark mb-1"><strong>Tram energie</strong></p>
                <p class="mb-1">36 wooldland Terrance | Falsum CA,90449</p>
                <p class="mb-1">916-934-729404 Avenue Rue | 93Rue Frédéric Chopin</p>
              </div>
          </div>
          <div class="col-md-6 text-md-end">
              <div class="facture">
                <p class="text-dark mb-1"><strong>Envoyé à :</strong></p>
                <p>E-mail:maeldev3@gmail.com<br>Address:Tananarivo | Rue 89<br>Traveaux : Develloppeur</p>
              </div>
           </div>
      </div>

      <div class="">
        <table class="table table-bordered ">
          <thead class="table-light">
            <tr>
              <th scope="col" class="text-dark">Article</th>
              <th scope="col" class="text-dark">DÉSIGNATION</th>
              <th scope="col" class="text-dark">QT</th>
              <th scope="col" class="text-dark">P.UN</th>
              <th scope="col" class="text-dark">TVA</th>
              <th scope="col" class="text-dark">MONTANT HT</th>
              <th scope="col" class="text-dark">MONTANT TTC</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>Installation</td>
              <td>
              <p class="mb-1">Le test pour l'installation a coûté 120,00 €.</p>
              <p class="mb-1">Le tarif pour l'installation est de 120,00 €, avec une réduction de 20%.</p>
              <p class="mb-1">Après application d'une remise de 20%, le coût total de l'installation est de 840,00 €</p>
              </td>
              <td>9</td>
              <td>350,00</td>
              <td>20%</td>
              <td>3 150,00</td>
              <td>3 780,00</td>
            </tr>
            <tr>
              <td>Matériel</td>
              <td> <p class="mb-1">Avec un rabais de 20%, le coût d'installation s'élève à 840,00 €.</p>
              
              </td>
              <td>7</td>
              <td>120,00</td>
              <td>20%</td>
              <td>840,00</td>
              <td>1 008,00</td> <!-- Montant TTC = Montant HT * (1 + TVA) -->
            </tr>
            
            
            
            <tr>
              <td colspan="5" class="text-end"><strong>Total :</strong></td>
              <td><strong>7 222,00</strong></td>
              <td><strong>8 776,40</strong></td> 
            </tr>

            <tr>
              <td colspan="6" class="text-end"><strong>MONTANT</strong></td>
              <td><strong>7 222,00</strong></td> 
            </tr>

            <tr>
              <td colspan="6" class="text-end"><strong>TOTAL TTC :</strong></td>
              <td><strong>8 777,40 €</strong></td> 
            </tr>
          </tbody>
        </table>
      </div>

    <div class="mb-4">
      <div class="row">
          <div class="col-md-6">
            <div class="pt-2">
              <p class="mb-1"><strong>Conditions et modalités de paiement</strong></p>
              <p class="mb-1">Le paiement est dû dans 30 jours</p>
            </div>
          </div>
        <div class="col-md-6 text-end">
        </div>
      </div>
      </div>
  </div>
</div>  


<button class="btn btn-info visually-hidden" type="button" @click="genererDevis()">Devis</button>
  <button class="btn btn-info visually-hidden" type="button" @click="pdf()">Pdf</button>
</div>
</template>   

<script setup>
import { ref, reactive, computed, onMounted,watch  } from "vue";
import { useStore } from 'vuex';
import { apiClient } from "@/config/api.config";
import { useRouter } from 'vue-router'; // Import `useRouter`
import { useRoute } from 'vue-router';
import jsPDF from "jspdf";
import html2canvas from 'html2canvas';
const invoice = ref(null);
const logoUrl = ref('https://5xqik6mwgmwxpzjp.public.blob.vercel-storage.com/energie/tram-energie.jpg');



const route = useRoute();
const store = useStore();
const isLoading = ref(false); // Flag to control loading button state
const router = useRouter(); // Create router instance
const errors =ref({});

const interview_id = ref(null);

onMounted(()=>{
  interview_id.value = parseInt(route.params.id, 10);
  console.log('interview_id.value', interview_id.value);
  engagement.interview_id = interview_id.value;
})

const engagement = reactive({

    date_engagement: "",

    date_preuve: "",

    reference_facture: "",

    nom_site: "",

    adresse_travaux: "",

    complement_adresse: "",

    code_postal: "",

    ville: "",

    batiment_residentiel: false,

    type_logement: "",

    chauffe_eau_exist: false,

    achat_mise_en_place_neuf: false,

    dispositif_classe_a: false,

    taille_chauffe_eau: "",

    sonde_temperature: false,

    service_analyse_donnees: false,

    equipement_pilotage: false,

    mesure_consommation: false,

    marque_systeme: null,

    reference_systeme: null,

    certificats_kwh_cumac: null,

    zone_climatique:"H1",

    interview_id : null

});

const showMessage = (msg = '', type = 'success') => {
        const toast = window.Swal.mixin({
            toast: true,
            position: 'top',
            showConfirmButton: false,
            timer: 3000,
        });
        toast.fire({
            icon: type,
            title: msg,
            padding: '10px 20px',
        });
    };

// watch(interview_id, (newId) => {
//   engagement.interview_id = newId;
// });

const onSubmit = async () => {
 
  isLoading.value = true; 
  errors.value = {}; // Clear previous errors

      if (!engagement.date_engagement) {
        errors.value.date_engagement = "La date d'engagement est requise.";
        isLoading.value = false;

        return;
      }
      if (!engagement.date_preuve) {
        errors.value.date_preuve = "La date de preuve est requise.";
        isLoading.value = false;
        return;
      }
      // if (!engagement.reference_facture) {
      //   errors.value.reference_facture = "La référence facture est requise.";
      //   isLoading.value = false;
      //   return;
      // }

      if (!engagement.nom_site) {
        errors.value.nom_site = "Le nom du site est requis.";
        isLoading.value = false;
        return;
      }
      if (!engagement.adresse_travaux) {
        errors.value.adresse_travaux = "L'adresse des travaux est requise.";
        isLoading.value = false;
        return;
      }
      if (!engagement.code_postal) {
        errors.value.code_postal = "Le code postal est requis.";
        isLoading.value = false;
        return;
      }
      if (!engagement.ville) {
        errors.value.ville = "La ville est requise.";
        isLoading.value = false;
        return;
      }
      
      if (!engagement.zone_climatique) {
        errors.value.zone_climatique = "La zone climatique est requise.";
        isLoading.value = false;
        return;
      }
      if (!engagement.type_logement) {
        errors.value.type_logement = "Type logement est requise.";
        isLoading.value = false;
        return;
      }
    
      if (!engagement.taille_chauffe_eau) {
        errors.value.taille_chauffe_eau = "Taille eau chau est requise.";
        isLoading.value = false;
        return;
      }


    try {
        console.log('engagement',engagement);
        const response = await apiClient.post('/operations',engagement);
        showMessage('Add Operations successful!.');
        console.log('response',response);
        
        
        if(response.status===200){
         console.log('status');
        }


    // Handle successful response
    isLoading.value = false; 
    router.push('/interview');

    } catch (error) {
        console.error("Erreur de soumission du formulaire:", error);
        //alert("Erreur de soumission du formulaire.");
        showMessage('Erreur de soumission du formulaire!.','warning');
        isLoading.value = false; // Reset loading state in both success and error scenarios
  } finally {
    isLoading.value = false; // Reset loading state in both success and error scenarios
  }

};

 const fetchImageAsDataURL = async (url) => {
      const response = await fetch(url);
      const blob = await response.blob();
      return new Promise((resolve, reject) => {
        const reader = new FileReader();
        reader.onloadend = () => resolve(reader.result);
        reader.onerror = reject;
        reader.readAsDataURL(blob);
      });
    };


const  generatePDF=() => {
        const doc = new jsPDF();

        // Add invoice title and details
        doc.setFontSize(18);
        doc.text("FACTURE", 105, 20, null, null, 'center');

        doc.setFontSize(10);
        doc.text("Numéro de facture: id-205", 20, 30);
        doc.text("Date de facturation: 14/09/2023", 20, 35);
        doc.text("Échéance: 14/10/2020", 20, 40);

        // Add billing and shipping information
        doc.setFontSize(12);
        doc.text("Facturé à", 20, 50);
        doc.text("Jhon Doe", 20, 55);
        doc.text("adresse xxxxxxxxxxxxxxxxx", 20, 60);
        doc.text("xxxxxxxxxxxxxxxxxxxxxxxx", 20, 65);
        
        doc.text("Envoyé à", 140, 50);
        doc.text("Jhon Doe", 140, 55);
        doc.text("adresse xxxxxxxxxxxxxxxxx", 140, 60);
        doc.text("xxxxxxxxxxxxxxxxxxxxxxxx", 140, 65);

        // Add table header
        doc.setFontSize(10);
        doc.text("QTE", 20, 80);
        doc.text("DESIGNATION", 40, 80);
        doc.text("PRIX UNIT", 140, 80);
        doc.text("MONTANT", 180, 80);

        // Add table rows
        const items = [
          { qty: 9, desc: "Article", price: 350.00, total: 3150.00 },
          { qty: 7, desc: "Article", price: 120.00, total: 840.00 },
          { qty: 8, desc: "Article", price: 360.00, total: 2880.00 },
          { qty: 9, desc: "Article", price: 3.00, total: 27.00 },
        ];

        let y = 90;
        items.forEach(item => {
          doc.text(`${item.qty}`, 20, y);
          doc.text(`${item.desc}`, 40, y);
          doc.text(`${item.price.toFixed(2)}`, 140, y);
          doc.text(`${item.total.toFixed(2)}`, 180, y);
          y += 10;
        });

        // Add total amounts
        doc.text("MONTANT HT", 140, y + 10);
        doc.text("7222.00", 180, y + 10);
        
        doc.text("TVA 14%", 140, y + 20);
        doc.text("1011.08", 180, y + 20);

        doc.setFontSize(12);
        doc.text("TOTAL TTC", 140, y + 40);
        doc.text("8233.08 €", 180, y + 40);

        // Add footer
        doc.setFontSize(10);
        doc.text("Conditions et modalités de paiement", 20, y + 60);
        doc.text("Le paiement est dû dans 30 jours", 20, y + 65);
        
        doc.text("Merci de votre confiance", 105, y + 80, null, null, 'center');

  
      //doc.text("FORMULAIRE ATTESTATION SUR L'HONNEUR", 20, 20);
      //doc.text(`Date d'engagement: ${engagement.date_engagement}`, 20, 30);
      //doc.text(`Date de preuve: ${engagement.date_preuve}`, 20, 40);
      //doc.text(`Référence facture: ${engagement.reference_facture}`, 20, 50);
      //doc.text(`Nom du site: ${engagement.nom_site}`, 20, 60);
      //doc.text(`Adresse des travaux: ${engagement.adresse_travaux}`, 20, 70);
      //doc.text(`Complément d'adresse: ${engagement.complement_adresse}`, 20, 80);
      //doc.text(`Code postal: ${engagement.code_postal}`, 20, 90);
      //doc.text(`Ville: ${engagement.ville}`, 20, 100);
      //doc.text(`Bâtiment résidentiel ?: ${engagement.batiment_residentiel ? 'Oui' : 'Non'}`, 20, 110);
      //doc.text(`Marque du Système: ${engagement.marque_systeme}`, 20, 120);
      //doc.text(`Chauffe-eau existant ?: ${engagement.chauffe_eau_exist ? 'Oui' : 'Non'}`, 20, 130);
      //doc.text(`Achat et mise en place neuf ?: ${engagement.achat_mise_en_place_neuf ? 'Oui' : 'Non'}`, 20, 140);
      // doc.text(`Dispositif classe A ?: ${this.engagement.dispositif_classe_a ? 'Oui' : 'Non'}`, 20, 150);
      // doc.text(`Référence du Système: ${this.engagement.reference_systeme}`, 20, 160);
      // doc.text(`Sonde de température ?: ${this.engagement.sonde_temperature ? 'Oui' : 'Non'}`, 20, 170);
      // doc.text(`Service Analyse de Données ?: ${this.engagement.service_analyse_donnees ? 'Oui' : 'Non'}`, 20, 180);
      // doc.text(`Équipement de Pilotage ?: ${this.engagement.equipement_pilotage ? 'Oui' : 'Non'}`, 20, 190);
      // doc.text(`Mesure de Consommation ?: ${this.engagement.mesure_consommation ? 'Oui' : 'Non'}`, 20, 200);
      // doc.text(`Type de logement: ${this.engagement.type_logement}`, 20, 210);
      // doc.text(`Taille du chauffe-eau: ${this.engagement.taille_chauffe_eau}`, 20, 220);
      // doc.text(`Zone Climatique: ${this.engagement.zone_climatique}`, 20, 230);
     // pdf= doc.save("devis.pdf");
      console.log('pdf',pdf);
    }

const pdf = async () => {
  const doc = new jsPDF('p', 'mm', 'a4');

  // Load image
  const img = new Image();
  img.src = 'https://5xqik6mwgmwxpzjp.public.blob.vercel-storage.com/energie/tram-energie.jpg';
  await img.decode();
  doc.addImage(img, 'JPEG', 20, 10, 30, 30); // Minimized image size

  doc.setFontSize(18);
  doc.text("FACTURE", 105, 20, { align: 'center' });

  doc.setFontSize(10);
  doc.text("Numéro de facture : FAC123567", 140, 30);
  doc.text("Date de facturation : 09/02/2024", 140, 35);
  doc.text("Échéance : 09/03/2024", 140, 40);

  // Company and client information
  doc.setFontSize(12);
  doc.text("Facturé à", 20, 50);
  doc.text("Tram Energie", 20, 55);
  doc.text("Test@gmail.com", 20, 60);
  doc.text("Rue Reunion", 20, 65);

  doc.text("Envoyé à", 140, 50);
  doc.text("Rakotonirina Developpeur", 140, 55);
  doc.text("Rue Rasalama Atananarivo", 140, 60);
  doc.text("Lot de 190 Bit", 140, 65);
  doc.text("Domain alasora", 140, 70);
  doc.text("reference societe", 140, 75);

  // Table headers
  doc.setFontSize(10);
  const tableTop = 80;
  const rowHeight = 10;
  const headers = ["Article", "DÉSIGNATION", "QTE", "PRIX UNITAIRE", "TVA", "MONTANT HT", "MONTANT TTC"];
  const headerXPositions = [20, 50, 95, 120, 145, 170, 195];
  headers.forEach((header, index) => {
    doc.text(header, headerXPositions[index], tableTop, { align: 'center' });
  });

  // Function to draw table with text wrapping
  const drawTable = (items, startX, startY, cellWidths, cellHeight) => {
    items.forEach((row, rowIndex) => {
      row.forEach((cell, cellIndex) => {
        const x = startX[cellIndex];
        const y = startY + rowIndex * cellHeight;
        const cellWidth = cellWidths[cellIndex];
        doc.rect(x, y, cellWidth, cellHeight);

        // Check if the cell text needs wrapping
        const text = doc.splitTextToSize(cell, cellWidth - 2);
        doc.text(text, x + 1, y + 7);
      });
    });
  };

  const items = [
    ["Matériel", "Article", "9", "350,00", "20%", "3 150,00", "3 780,00"],
    ["Installation", "test", "7", "120,00", "20%", "840,00", "1 008,00"],
    ["Service", "demo", "8", "360,00", "20%", "2 880,00", "3 456,00"],
    ["Accessoire", "test", "9", "3,00", "20%", "27,00", "32,40"]
  ];

  const tableXPositions = [20, 50, 95, 120, 145, 170, 195];
  const cellWidths = [30, 45, 25, 25, 25, 25, 25];
  const tableY = tableTop + 5;
  const cellHeight = 10;

  drawTable(items, tableXPositions, tableY, cellWidths, cellHeight);

  // Add totals
  const totalTop = tableY + items.length * cellHeight + 5;
  doc.setDrawColor(0);
  doc.setLineDash([1, 1], 0); // Dashed line
  doc.line(20, totalTop, 200, totalTop);

  doc.setFontSize(10); // Set font size for totals
  doc.text("Total :", 140, totalTop + rowHeight);
  doc.text("7 222,00", 195, totalTop + rowHeight, { align: 'right' });

  doc.text("MONTANT HT", 140, totalTop + 2 * rowHeight);
  doc.text("7 222,00", 195, totalTop + 2 * rowHeight, { align: 'right' });

  doc.text("TOTAL TTC :", 140, totalTop + 3 * rowHeight);
  doc.text("8 777,40 €", 195, totalTop + 3 * rowHeight, { align: 'right' });

  // Payment conditions
  doc.setFontSize(12);
  doc.text("Conditions et modalités de paiement", 20, totalTop + 5 * rowHeight);
  doc.text("Le paiement est dû dans 30 jours", 20, totalTop + 6 * rowHeight);

  doc.save('invoice.pdf');
};
*/


const genererDevis=async()=>{
   const logoUrl = 'https://5xqik6mwgmwxpzjp.public.blob.vercel-storage.com/energie/tram-energie.jpg';
      const logoDataUrl = await fetchImageAsDataURL(logoUrl);
      const invoiceElement = invoice.value;
      const canvas = await html2canvas(invoiceElement, {
        scale: 2, 
        useCORS: true, 
        allowTaint: false, 
      });
      const imgData = canvas.toDataURL('image/png');

      // Crée un nouveau document PDF
      const doc = new jsPDF('p', 'mm', 'a4');
      
      // Ajoute l'image capturée au PDF
      const imgWidth = 210;
      const imgHeight = (canvas.height * imgWidth) / canvas.width;
      doc.addImage(imgData, 'PNG', 0, 0, imgWidth, imgHeight, '', 'FAST'); // Utilise 'FAST' pour la compression d'image rapide

      // Ajoute le logo au PDF
      //const logoWidth = 40; // Réduit la largeur de l'image du logo en mm
     // const logoHeight = 40; // Réduit la hauteur de l'image du logo en mm
      //doc.addImage(logoDataUrl,

      // Enregistre le PDF
      doc.setFontSize(12); 
      doc.setTextColor('black'); 
      doc.save('devis.pdf');
}

const generateInvoice=async() =>{
      const logoUrl = 'https://5xqik6mwgmwxpzjp.public.blob.vercel-storage.com/energie/tram-energie.jpg';
      const logoDataUrl = await fetchImageAsDataURL(logoUrl);
      
      const invoiceElement = invoice.value;
      const canvas = await html2canvas(invoiceElement);
      const imgData = canvas.toDataURL('image/png');

      // Crée un nouveau document PDF
      const doc = new jsPDF('p', 'mm', 'a4');
      
      // Ajoute l'image capturée au PDF
      const imgWidth = 210;
      const imgHeight = (canvas.height * imgWidth) / canvas.width;
      doc.addImage(imgData, 'PNG', 0, 0, imgWidth, imgHeight);

      // Ajoute le logo au PDF
      const logoWidth = 40; // Réduit la largeur de l'image du logo en mm
      const logoHeight = 40; // Réduit la hauteur de l'image du logo en mm
      doc.addImage(logoDataUrl, 'JPEG', 10, 10, logoWidth, logoHeight);

      // Enregistre le PDF
      doc.setFontSize(12); // Définir la taille de police par défaut pour les éléments de texte
      doc.setTextColor('black'); // Définir la couleur du texte par défaut
      doc.save('devis.pdf');
    }

</script>
<style>
</style>