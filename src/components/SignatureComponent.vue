
<!-- <template>
  <div class="signature-container">
    <canvas
      ref="signatureCanvas"
      :width="width"
      :height="height"
      class="signature-canvas"
    ></canvas>
    <div v-if="isSigned" class="signature-actions">
      <button @click="clearSignature" class="btn btn-sm btn-danger mr-3">
        <i class="fas fa-trash-alt"></i>
      </button>
      <button @click="saveSignature" class="btn btn-primary btn-sm">
        +
      </button>
      
    </div>
  </div>
</template> -->

<template>
  <div class="signature-container">
    <canvas ref="signatureCanvas" :width="width" :height="height" class="signature-canvas"></canvas>
    <div v-if="isSigned" class="signature-actions">
      <button @click="clearSignature" class="btn btn-sm btn-danger mr-3">
        <i class="fas fa-trash-alt"></i>
      </button>
      <button @click="saveSignature" class="btn btn-primary btn-sm">
        <i v-if="!isLoading" class="fas fa-save"></i>
        <span v-else>Saving...</span>
      </button>
    </div>
    <div v-if="isLoading" class="loading-overlay">
      <div class="loading-spinner"></div>
    </div>
  </div>
</template>

  
  <script>
    import { apiClient } from '@/config/api.config';
  export default {
    props: {
      width: {
        type: Number,
        default: 700
      },
      height: {
        type: Number,
        default: 200
      },
      attestationId: {
        type: String, 
        required: true, 
       },
    },
    data() {
      return {
        isDrawing: false,
        lastX: 0,
        lastY: 0,
        isSigned: false,
        isLoading: false,
      };
    },
    mounted() {
      this.initSignature();
      console.log('att',this.attestationId);
      console.log('typeof',typeof(this.attestationId));
    },
    methods: {
      initSignature() {
        const canvas = this.$refs.signatureCanvas;
        const ctx = canvas.getContext('2d');
  
        canvas.addEventListener('mousedown', (event) => {
          this.isDrawing = true;
          this.lastX = event.offsetX;
          this.lastY = event.offsetY;
        });
  
        canvas.addEventListener('mousemove', (event) => {
          if (this.isDrawing) {
            ctx.beginPath();
            ctx.moveTo(this.lastX, this.lastY);
            ctx.lineTo(event.offsetX, event.offsetY);
            ctx.stroke();
  
            this.lastX = event.offsetX;
            this.lastY = event.offsetY;
          }
        });
  
        canvas.addEventListener('mouseup', () => {
          this.isDrawing = false;
          this.isSigned = true; // Mark as signed when drawing stops
        });
  
        // Add event listeners for touch events if needed
      },
      clearSignature() {
        const canvas = this.$refs.signatureCanvas;
        const ctx = canvas.getContext('2d');
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        this.isSigned = false;
      },
      saveSignature() {
        this.isLoading = true; // Show loading indicator

      const canvas = this.$refs.signatureCanvas;
      const ctx = canvas.getContext('2d');

      // Check if there's a signature to capture
      if (!this.isDrawing && ctx.strokeStyle) {
        const svgDataUrl = canvas.toDataURL('image/svg+xml');
       
        // Send the SVG data to your backend for storage (explained later)
        console.log('svgDataUrl',svgDataUrl);
        this.sendSignatureToBackend(svgDataUrl);
        // if (svgDataUrl) {
        //     this.$emit('signatureSaved', svgDataUrl);
        //   }
      } else {
        console.warn('No signature to capture.');
      }
    },
    async sendSignatureToBackend(svgDataUrl) {
      const response = await apiClient.post(`/operations/save-signature/`, {
        signature: svgDataUrl,
        id:this.attestationId
      });
      this.isLoading = false; // Show loading indicator
      console.log('response',response)
    }

    }
  }
  </script>
  
  <style scoped>
  .signature-container {
    border: 1px solid #ccc;
  }
  </style>
  



  