import api from "@/services/role.service";

const state = {
    roles : [],
    loading: false, 
};

const actions = {
    async fetchRoles({ commit }) {
        commit('setLoading', true);
        try {
          const response = await api.fetchRoles();
          commit('setRoles', response.data);
        } catch (error) {
          console.error('Error fetching roles:', error);
        } finally {
          commit('setLoading', false);
        }
      },
};

const mutations = {
    setRoles(state,roles){
        state.roles = roles;
     },
     setLoading(state, loading) {
        state.loading = loading;
    },
};

const getters= {
    allRoles: (state) => state.roles,
    // isLoading: (state) => state.loading,
};

export default {
    state,
    getters,
    actions,
    mutations,
  };