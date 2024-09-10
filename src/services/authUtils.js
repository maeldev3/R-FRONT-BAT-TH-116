import { computed } from 'vue';
import { hasRole, hasPermission,verifyIsSuperAdmin } from './authService'; // Assurez-vous que ces fonctions sont correctement importées

// Fonction utilitaire pour vérifier un rôle
export function useRole(roleName) {
  // return computed(() => hasRole(roleName));
  return hasRole(roleName);  // Retourner un booléen directement

}

// Fonction utilitaire pour vérifier une permission
export function usePermission(permissionName) {
  // return computed(() => hasPermission(permissionName));
  return hasPermission(permissionName);
}

export const isSuperAdmin = computed(() => verifyIsSuperAdmin()); // Utiliser computed pour réactivité
