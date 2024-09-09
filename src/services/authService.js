// export function getRoles() {
//     const roles = JSON.parse(localStorage.getItem('roles')) || [];
//     console.log('roles', roles); // Debug: afficher les rôles
//     return roles;
//   }
  
//   export function getPermissions() {
//     // Extraire toutes les permissions des rôles
//     const roles = getRoles();
//     let permissions = [];
//     roles.forEach(role => {
//       if (role.permissions) {
//         permissions = permissions.concat(role.permissions);
//       }
//     });
//     console.log('permissions', permissions); // Debug: afficher les permissions
//     return permissions;
//   }
  
//   export function hasRole(roleName) {
//     const roles = getRoles();
//     return roles.some(role => role.name === roleName);
//   }
  
//   export function hasPermission(permissionName) {
//     const permissions = getPermissions();
//     return permissions.some(permission => permission.name === permissionName && permission.hasPermission);
//   }
//   export function CurrentUser(){
//     return JSON.parse(localStorage.getItem('user')) || [];
//   }



import { ref } from 'vue';


export function getRoles() {
    const roles = JSON.parse(localStorage.getItem('roles')) || [];
    console.log('roles', roles); // Debug: afficher les rôles
    return roles;
  }
  
  export function getPermissions() {
    const roles = getRoles();
    let permissions = [];
    roles.forEach(role => {
      if (role.permissions) {
        permissions = permissions.concat(role.permissions);
      }
    });
    return permissions;
  }
  
  export function hasRole(roleNameOrArray) {
    const roles = getRoles();
    
    // Convertir roleNameOrArray en tableau si ce n'est pas déjà le cas
    const roleNames = Array.isArray(roleNameOrArray) ? roleNameOrArray : [roleNameOrArray];
    
    // Vérifier si l'un des rôles de l'utilisateur correspond à un des rôles requis
    return roles.some(role => roleNames.includes(role.name));
  }
  
  export function hasPermission(permissionNameOrArray) {
    const permissions = getPermissions();
    
    // Convertir permissionNameOrArray en tableau si ce n'est pas déjà le cas
    const permissionNames = Array.isArray(permissionNameOrArray) ? permissionNameOrArray : [permissionNameOrArray];
    
    // Vérifier si l'une des permissions de l'utilisateur correspond à une des permissions requises
    return permissions.some(permission => permissionNames.includes(permission.name) && permission.hasPermission);
  }
  
// Fonction pour récupérer l'utilisateur actuel depuis le localStorage
function getCurrentUser() {
    const user = JSON.parse(localStorage.getItem('user')) || {};
    return ref(user); // Assure-toi que le ref est utilisé correctement dans ton environnement Vue
  }
  
  // Fonction pour vérifier si l'utilisateur est un super administrateur
  export function verifyIsSuperAdmin() {
    const user = getCurrentUser();
    return user.value.is_super_admin;
  }
  
  
  