import { apiClient } from "@/config/api.config";
export default {
  async fetchOperations() {
    return await apiClient.get("/operations");
  },
  fetchOperation(id) {
    return apiClient.get(`/operations/${id}`);
  },
  addOperation(payload) {
    return apiClient.post("/operations", payload);
  },
  updateOperation(operation) {
    return apiClient.put(`/operations/${operation.id}`, operation);
  },
  deleteOperation(id) {
    return apiClient.delete(`/operations/${id}`);
  },
};
