import { apiClient } from "@/config/api.config";
export default {
async fetchPermission() {
  return  await apiClient.get('/permissions');
 },
}

