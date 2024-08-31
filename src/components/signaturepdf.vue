<!--
 






<template>
  <div>
    <vue-signature-pad ref="signaturePad" :options="options" />
    <button @click="clearSignature">Effacer</button>
    <button @click="downloadPdf">Télécharger le PDF</button>
  </div>
</template>

<script>
import { ref, onMounted } from 'vue';
import jsPDF from 'jspdf';

export default {
  setup() {
    const signaturePadRef = ref(null);
    const options = ref({
      penColor: 'black',
      backgroundColor: 'rgba(255, 255, 255, 0)',
    });

    onMounted(() => {
      if (!signaturePadRef.value) {
        console.error('Signature pad is not initialized');
      }
    });

    const clearSignature = () => {
      if (signaturePadRef.value) {
        signaturePadRef.value.clear();
      }
    };

    const downloadPdf = async () => {
      if (!signaturePadRef.value || signaturePadRef.value.isEmpty()) {
        alert('Veuillez signer avant de télécharger le PDF.');
        return;
      }

      const signatureImage = signaturePadRef.value.saveSignature();
      const doc = new jsPDF();
      doc.text('Document signé', 10, 10);
      doc.addImage(signatureImage, 'PNG', 10, 20, 100, 50);
      doc.save('document-signe.pdf');
    };

    return {
      signaturePadRef,
      options,
      clearSignature,
      downloadPdf,
    };
  },
};


</script>




<template>
<button >Ouvrir pdf</button>
  <Vue3Signature  ref="signature1" :sigOption="state.option" :w="'1280px'" :h="'400px'"
                 :disabled="state.disabled" class="example"></Vue3Signature>
  <button @click="save('image/jpeg')">Save</button>
  <button @click="clear">Clear</button>
  <button @click="undo">Undo</button>
  <button @click="addWaterMark">addWaterMark</button>
  <button @click="fromDataURL">fromDataURL</button>
  <button @click="handleDisabled">disabled</button>
      <button @click="saveAndOpenPDF('image/jpeg')">Save & Open PDF</button>


</template>

<script setup>
import {reactive, ref} from 'vue'
import jsPDF from 'jspdf'; // Correctly import jsPDF

const state = reactive({
  count: 0,
  option: {
    penColor: "rgb(0, 0, 0)",
    backgroundColor: "rgb(255,255,255)"
  },
  disabled: false
})

const signature1 = ref(null)

const save = (t) => {
  console.log(signature1.value.save(t))
}

const clear = () => {
  signature1.value.clear()
}

const undo = () => {
  signature1.value.undo();
}

const addWaterMark = () => {
  signature1.value.addWaterMark({
    text: "mark text",          // watermark text, > default ''
    font: "20px Arial",         // mark font, > default '20px sans-serif'
    style: 'all',               // fillText and strokeText,  'all'/'stroke'/'fill', > default 'fill
    fillStyle: "red",           // fillcolor, > default '#333'
    strokeStyle: "blue",	       // strokecolor, > default '#333'
    x: 100,                     // fill positionX, > default 20
    y: 200,                     // fill positionY, > default 20
    sx: 100,                    // stroke positionX, > default 40
    sy: 200                     // stroke positionY, > default 40
  });
}


const saveAndOpenPDF = async (type) => {
  const dataURL = signature1.value.save(type);

  // Create a new PDF document
  const pdf = new jsPDF();

  // Load the existing PDF as an image
  const img = new Image();
  img.src = '/mnt/data/devis.png';

  img.onload = () => {
    // Add the PDF image to the jsPDF instance
    pdf.addImage(img, 'PNG', 0, 0, 210, 297); // Adjust position and size

    // Add the signature image to the PDF
    pdf.addImage(dataURL, 'JPEG', 50, 200, 100, 50); // Adjust position and size

    // Generate the PDF as a Blob and create a URL
    const pdfBlob = pdf.output('blob');
    const pdfURL = URL.createObjectURL(pdfBlob);

    // Open the generated PDF in a new browser tab
    window.open(pdfURL, '_blank');
  };
};


const fromDataURL = (url) => {
  signature1.value.fromDataURL("https://avatars2.githubusercontent.com/u/17644818?s=460&v=4");
}

const handleDisabled = () => {
  state.disabled = !state.disabled
}

</script>

<style scoped>
.example{
  margin: 0 auto;
}
</style>



<template>
  <div>
   <iframe 
      src="https://5xqik6mwgmwxpzjp.public.blob.vercel-storage.com/energie/photos/client/undefined-0yJi4qup94S3KY1IcnYivqpp3quBbO" 
      width="100%" 
      height="500px" 
      style="border: none;"
    ></iframe>
    <Vue3Signature 
      ref="signatureRef" 
      :sigOption="sigOptions" 
      :w="'200px'" 
      :h="'50px'" 
      class="signature-pad"
    ></Vue3Signature>
    <button @click="saveAndGeneratePDF">Save and Generate PDF</button>
    <button @click="clearSignature">Clear</button>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import Vue3Signature from 'vue3-signature';
import jsPDF from 'jspdf';

// Set up reactive data and references
const signatureRef = ref(null);

const sigOptions = {
  penColor: 'black',
  backgroundColor: 'white',
};

// Function to save signature and generate PDF
const saveAndGeneratePDF = () => {
  // Get the data URL of the signature
  const signatureDataURL = signatureRef.value.save('image/png');

  // Create a new PDF document
  const pdf = new jsPDF();

  // Load an existing PDF as background (if applicable)
  // pdf.addImage('/path/to/your/pdf/image.png', 'PNG', 0, 0, 210, 297);

  // Add the signature image to the PDF
  pdf.addImage(signatureDataURL, 'PNG', 50, 200, 100, 50); // Adjust x, y, width, and height as needed

  // Save the PDF or open it in a new tab
  pdf.save('signed-document.pdf');
};

// Function to clear the signature
const clearSignature = () => {
  signatureRef.value.clear();
};
</script>

<style scoped>
.signature-pad {
  border: 2px solid #000;
  margin-bottom: 20px;
}
</style>


</style>

-->




<template>
  <div id="app">
    <label for="file-upload" class="custom-file-upload">
    Open PDF
    </label>
    <input id="file-upload" type="file" @change="openDocument" class="btn" />
    <PSPDFKitContainer :pdfFile="pdfFile" @loaded="handleLoaded" />
  </div>
</template>

<script>
import PSPDFKitContainer from "./PSPDFKitContainer.vue";

export default {
  data() {
    return {
      pdfFile: this.pdfFile || "/document.pdf",
    };
  },
  /**
   * Render the `PSPDFKitContainer` component.
   */
  components: {
    PSPDFKitContainer,
  },
  /**
   * Our component has two methods — one to check when the document is loaded, and the other to open the document.
   */
  methods: {
    handleLoaded(instance) {
      console.log("PSPDFKit has loaded: ", instance);
      // Do something.
    },

    openDocument(event) {
      // To access the Vue.js instance data properties, use `this` keyword.
      if (this.pdfFile && this.pdfFile.startsWith('blob:')) {
        window.URL.revokeObjectURL(this.pdfFile);
      }
      this.pdfFile = window.URL.createObjectURL(event.target.files[0]);
    },
  },
};
</script>

<style>
#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  text-align: center;
  color: #2c3e50;
}

body {
  margin: 0;
}

input[type="file"] {
    display: none;
}

.custom-file-upload {
    border: 1px solid #ccc;
    border-radius: 4px;
    display: inline-block;
    padding: 6px 12px;
    cursor: pointer;
    background:#4A8FED;
    padding:10px;
    color:#fff;
    font:inherit;
    font-size: 16px;
    font-weight: bold;
}

</style>