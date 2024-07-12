import { apiClient } from "@/config/api.config";

// import { apiClient } from "@/config/api.config";

export const imageService = {
  getBaseUrl() {
    return apiClient.defaults.baseURL || ''; 
  },

  getImageUrl(filename) {
        // return `http://localhost/index/laravel/Projet%20APk/backend/storage/photos/user/${filename}`
        // return `https://bakendbibliotheque.vercel.app/api/api/storage/photos/user/${filename}`
        return import.meta.env.liens_photos_user+'/'+{filename};
  }
};
