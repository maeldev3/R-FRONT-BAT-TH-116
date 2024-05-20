<!-- resources/js/components/Admin.vue -->
<template>
    <div v-if="hasPermission('manage books')">
        <h1>Admin Dashboard</h1>
        <!-- Admin content -->
    </div>
    <div v-else>
        <p>You do not have permission to view this page.</p>
    </div>
</template>

<script>
import { mapGetters } from 'vuex';

export default {
    computed: {
        ...mapGetters(['hasPermission']),
    },
};
</script>
