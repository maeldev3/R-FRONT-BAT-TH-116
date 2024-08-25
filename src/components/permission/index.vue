<template>
    <div>
        <button v-if="hasPermission('Créer/modifier les autres utilisateurs')">
            Modifier Utilisateurs
        </button>
        <button v-if="hasRole('user')">
            Accès Utilisateur
        </button>
    </div>
</template>

<script>
import { mapState } from 'vuex';

export default {
    computed: {
        ...mapState('auth', ['roles', 'permissions']),
    },
    methods: {
        hasRole(role) {
            return this.roles.includes(role);
        },
        hasPermission(permission) {
            return this.permissions.includes(permission);
        },
    },
    created() {
        this.$store.dispatch('auth/fetchUserPermissions');
    },
};
</script>
