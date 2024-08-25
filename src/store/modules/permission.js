import api from "@/services/permission.service";

const state = {
    permissions : [],
    loading: false, 
    roles: [],
};

const actions = {
    // async fetchPermission({ commit }) {
    //     commit('setLoading', true);
    //     try {
    //       const response = await api.fetchPermission();
    //       commit('setPermission', response.data);
    //     } catch (error) {
    //       console.error('Error fetching roles:', error);
    //     } finally {
    //       commit('setLoading', false);
    //     }
    //   },

      async fetchUserPermissions({ commit }) {
        const data = await getUserPermissions();
        commit('SET_ROLES', data.roles);
        commit('SET_PERMISSIONS', data.permissions);
    },
};

const mutations = {
    setPermission(state,permissions){
        state.permissions = permissions;
     },
     setLoading(state, loading) {
        state.loading = loading;
    },
    SET_ROLES(state, roles) {
      state.roles = roles;
    },
    SET_PERMISSIONS(state, permissions) {
        state.permissions = permissions;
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