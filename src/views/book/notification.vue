<!-- resources/js/components/OverdueNotification.vue -->
<template>
    <div>
        <div v-for="notification in notifications" :key="notification.id" class="notification">
            {{ notification.message }}
        </div>
    </div>
</template>

<script>
export default {
    data() {
        return {
            notifications: []
        };
    },
    mounted() {
        window.Echo.private('books.overdue')
            .listen('BookOverdue', (event) => {
                this.notifications.push({
                    id: event.borrow.id,
                    message: `Book with ID ${event.borrow.book_id} is overdue!`
                });
            });
    }
};
</script>

<style scoped>
.notification {
    background-color: #ffcccc;
    padding: 10px;
    margin: 10px 0;
    border: 1px solid #ff0000;
}
</style>
