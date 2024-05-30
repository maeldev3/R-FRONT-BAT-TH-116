<template>
    <div class="signature-container">
      <canvas ref="signatureCanvas" :width="width" :height="height"></canvas>
      <div v-if="isSigned">
        <button @click="clearSignature" class="btn btn-warning btn-sm">Effacer la signature</button>
      </div>
    </div>
  </template>
  
  <script>
  export default {
    props: {
      width: {
        type: Number,
        default: 300
      },
      height: {
        type: Number,
        default: 200
      }
    },
    data() {
      return {
        isDrawing: false,
        lastX: 0,
        lastY: 0,
        isSigned: false,
      };
    },
    mounted() {
      this.initSignature();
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
      const canvas = this.$refs.signatureCanvas;
      const ctx = canvas.getContext('2d');

      // Check if there's a signature to capture
      if (!this.isDrawing && ctx.strokeStyle) {
        const svgDataUrl = canvas.toDataURL('image/svg+xml');

        // Send the SVG data to your backend for storage (explained later)
        this.sendSignatureToBackend(svgDataUrl);
        if (svgDataUrl) {
            this.$emit('signatureSaved', svgDataUrl);
          }
      } else {
        console.warn('No signature to capture.');
      }
    },



    // sendSignatureToBackend(svgDataUrl) {
    //   fetch('/operations/<id>/save-signature/', {
    //     method: 'POST',
    //     headers: { 'Content-Type': 'application/json' },
    //     body: JSON.stringify({ id: attestation.value.id, signature: svgDataUrl })
    //   })
    //     .then(response => response.json())
    //     .then(data => {
    //       console.log('Signature saved successfully:', data);
    //       attestationIsSigned.value = true; // Update flag for display
    //     })
    //     .catch(error => {
    //       console.error('Error saving signature:', error);
    //     });
    // }
    
    

    }
  }
  </script>
  
  <style scoped>
  .signature-container {
    border: 1px solid #ccc;
  }
  </style>
  



  