export const showMessage = (msg = "", type = "success") => {
  const toast = window.Swal.mixin({
    toast: true,
    position: "top",
    showConfirmButton: false,
    timer: 3000,
  });
  toast.fire({
    icon: type,
    title: msg,
    padding: "10px 20px",
  });
};

export const confirm = () => {
  return new Promise((resolve) => {
    new window.Swal({
      title: "Êtes-vous sûr ?",
      text: "Vous ne pourrez pas revenir en arrière !",
      type: "warning",
      showCancelButton: true,
      confirmButtonText: "Supprimer",
      cancelButtonText: "Annuler",
      padding: "2em",
    }).then((result) => {
      if (result.isConfirmed) {
        resolve(true);
      } else {
        resolve(false);
      }
    });
  });
};



export const is_Active = (params) => {
  return new Promise((resolve) => {
    new window.Swal({
      title: "Êtes-vous sûr ?",
      text: `Souhaitez-vous ${params} cette compte ?`,
      type: "success",
      showCancelButton: true,
      confirmButtonText: "Valider",
      cancelButtonText: "Annuler",
      padding: "2em",
    }).then((result) => {
      if (result.isConfirmed) {
        resolve(true);
      } else {
        resolve(false);
      }
    });
  });
};

export const generatePassword = (params) => {
  return new Promise((resolve) => {
    new window.Swal({
      title: "Êtes-vous sûr ?",
      text: `Souhaitez-vous ${params} cet compte?`,
      type: "success",
      showCancelButton: true,
      confirmButtonText: "Valider",
      cancelButtonText: "Annuler",
      padding: "2em",
    }).then((result) => {
      if (result.isConfirmed) {
        resolve(true);
      } else {
        resolve(false);
      }
    });
  });
};


export const confirmstatus = (status) => {
  return new Promise((resolve) => {
    new window.Swal({
      title: "Êtes-vous sûr ?",
      text: `Souhaitez-vous modifier ${status} cette information d'intervention?`,
      type: "warning",
      showCancelButton: true,
      confirmButtonText: "Valider",
      cancelButtonText: "Annuler",
      padding: "2em",
    }).then((result) => {
      if (result.isConfirmed) {
        resolve(true);
      } else {
        resolve(false);
      }
    });
  });
};


