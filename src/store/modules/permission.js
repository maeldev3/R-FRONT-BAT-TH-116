import api from "@/services/permission.service";

const state = {
    permissions : [],
    loading: false, 
};

const actions = {
    async fetchPermission({ commit }) {
        commit('setLoading', true);
        try {
          const response = await api.fetchPermission();
          commit('setPermission', response.data);
        } catch (error) {
          console.error('Error fetching roles:', error);
        } finally {
          commit('setLoading', false);
        }
      },
};

const mutations = {
    setPermission(state,permissions){
        state.permissions = permissions;
     },
     setLoading(state, loading) {
        state.loading = loading;
    },
};

const getters= {
    allPermission: (state) => state.permissions,
    isLoadingPermission: (state) => state.loading,
};

export default {
    state,
    getters,
    actions,
    mutations,
  };