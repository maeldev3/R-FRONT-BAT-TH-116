<template>
    <div class="container mt-5">
      <h1>Assign Tasks</h1>
  
      <div class="table-container">
        <table class="task-table">
          <thead>
            <tr>
              <th>Task ID</th>
              <th>Vehicle</th>
              <th>Other</th>
              <th>Material</th>
              <th>Invoice</th>
              <th>Assigned User</th>
              <th>Assign To</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            </tbody>
        </table>
      </div>
  
      <div class="mt-3">
        <button class="btn assign-task-btn" @click="handleAssignTaskModal">Assign Task</button>
      </div>
  
      <div class="modal fade" id="assignTaskModal" tabindex="-1" aria-labelledby="assignTaskLabel" aria-hidden="true">
        <div class="modal-dialog">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title" id="assignTaskLabel">Assign Task</h5>
              <button type="button" class="modal-close-btn" @click="$refs.assignTaskModal.close">X</button>
            </div>
            <div class="modal-body">
              <div class="form-group">
                <label for="selectedTask">Select Task:</label>
                <select id="selectedTask" class="form-select" v-model="selectedTask">
                  <option v-for="task in tasks" :key="task.id" :value="task.id">{{ task.id }}</option>
                </select>
              </div>
              <div class="form-group">
                <label for="assignToUser">Assign To:</label>
                <select id="assignToUser" class="form-select" v-model="assignToUser">
                  <option v-for="user in users" :key="user.id" :value="user.id">{{ user.name }}</option>
                </select>
              </div>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-secondary modal-close-btn" @click="$refs.assignTaskModal.close">Close</button>
              <button type="button" class="btn assign-task-btn" @click="confirmAssignTask">Confirm Assignment</button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </template>
  
  <script setup>
  import { ref, reactive, onMounted } from 'vue';
  
  const tasks = ref([]);
  const users = ref([]);
  const selectedTask = ref('');
  const assignToUser = ref('');
  
  const mockData = {
    tasks: [
      { id: 1, vehicle: 'Car A', other: 'Additional notes', material: 'Tools and equipment', invoice: 'INV-1234' },
      { id: 2, vehicle: 'Truck B', other: 'Repair details', material: 'Spare parts', invoice: 'INV-5678' },
      // Add more task data here
    ],
    users: [
      { id: 1, name: 'John Doe' },
      { id: 2, name: 'Jane Smith' },
      { id: 3, name: 'Peter Jones' },
      // Add more user data here
    ],
  };
  
  const fetchMockData = () => {
    tasks.value = mockData.tasks;
    users.value = mockData.users;
  };
  
  const handleAssignTaskModal = () => {
    selectedTask.value = '';
    assignToUser.value = '';
    $refs.assignTaskModal.open(); // Access modal using ref
  };
  
  
  
  onMounted(() => {
    fetchMockData();
  });
  </script>
  
  <style scoped>
  .container {
    max-width: 800px;
    margin: 0 auto;
  }
  
  
  </style>