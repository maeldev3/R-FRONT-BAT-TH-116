import { computed } from 'vue';
import { hasRole, hasPermission } from './authService'; // Assurez-vous que ces fonctions sont correctement importées

// Fonction utilitaire pour vérifier un rôle
export function useRole(roleName) {
  return computed(() => hasRole(roleName));
}

// Fonction utilitaire pour vérifier une permission
export function usePermission(permissionName) {
  return computed(() => hasPermission(permissionName));
}
