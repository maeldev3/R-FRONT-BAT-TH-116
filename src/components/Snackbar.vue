<template>
    <div class="snackbar" v-show="show">
      <span class="message">{{ message }}</span>
      <button @click="close" class="close-button">X</button>
    </div>
  </template>
  
  <script>
  export default {
    name: 'CustomSnackbar',
    props: {
      message: {
        type: String,
        required: true,
      },
    },
    data() {
      return {
        show: true,
      };
    },
    methods: {
      close() {
        this.show = false;
      },
    },
  };
  </script>
  
  <style scoped>
  .snackbar {
    position: fixed;
    bottom: 20px;
    left: 50%;
    transform: translate(-50%, -50%);
    padding: 10px;
    background-color: #f44336; /* Error color */
    color: white;
    border-radius: 5px;
    z-index: 9999; /* Ensure it's on top of other elements */
    transition: opacity 0.3s ease-in-out;
    opacity: 1;
  }
  
  .snackbar.hidden {
    opacity: 0;
    pointer-events: none;
  }
  
  .message {
    font-weight: bold;
  }
  
  .close-button {
    cursor: pointer;
    float: right;
    margin-top: -5px;
    font-size: 16px;
    border: none;
    background-color: transparent;
  }
  </style>
  