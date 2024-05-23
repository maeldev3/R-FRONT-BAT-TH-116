import { apiClient } from "@/config/api.config";
export default {
async fetchRoles() {
  return  await apiClient.get('/roles');
 },
}

