<template>
  <div>
    <footer class="main-footer">
      <small class="">BAR-TH-176, définissant le contenu de la partie A de l’attestation sur l’honneur 
        <a href=""></a>.</small>
    
    </footer>
  </div>
</template>

<style scoped>

.main-footer {
  background-color: #f8f9fa;
  padding: 20px;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.float-right {
  flex: 0 0 auto;
  max-width: 150px;
  text-align: right;
}

@media (max-width: 768px) {
  .main-footer {
    /* flex-direction: column; */
    background-color: #f8f9fa;
    padding: 12px;
    display: flex;
    align-items: center;
    justify-content: space-between;

  }

  .float-right {
    margin-top: 10px;
  }
  
}


</style>