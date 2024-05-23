import api from '@/services/api';

const state = {
  borrows: [],
  borrow: null,
  loading: false,
  error: null,
};

const getters = {
  allBorrows: (state) => state.borrows,
  singleBorrow: (state) => state.borrow,
  // isLoading: (state) => state.loading,
  hasError: (state) => state.error,
};

const actions = {
  async fetchBorrows({ commit }) {
    commit('setLoading', true);
    commit('setError', null);
    try {
      const response = await api.fetchBorrows();
      console.log(response);
      commit('setBorrows', response.data);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setLoading', false);
    }
  },
  async fetchBorrow({ commit }, id) {
    commit('setLoading', true);
    commit('setError', null);
    try {
      const response = await api.fetchBorrow(id);
      commit('setBorrow', response.data);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setLoading', false);
    }
  },
  async addBorrow({ commit }, borrow) {
    commit('setLoading', true);
    commit('setError', null);
    try {
      const response = await api.addBorrow(borrow);
      commit('newBorrow', response.data);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setLoading', false);
    }
  },
  async updateBorrow({ commit }, borrow) {
    commit('setLoading', true);
    commit('setError', null);
    try {
      const response = await api.updateBorrow(borrow);
      commit('updateBorrow', response.data);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setLoading', false);
    }
  },
  async deleteBorrow({ commit }, id) {
    commit('setLoading', true);
    commit('setError', null);
    try {
      await api.deleteBorrow(id);
      commit('removeBorrow', id);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setLoading', false);
    }
  },
};

const mutations = {
  setBorrows(state, borrows) {
    state.borrows = borrows;
  },
  setBorrow(state, borrow) {
    state.borrow = borrow;
  },
  newBorrow(state, borrow) {
    state.borrows.push(borrow);
  },
  updateBorrow(state, updatedBorrow) {
    const index = state.borrows.findIndex((borrow) => borrow.id === updatedBorrow.id);
    if (index !== -1) {
      state.borrows.splice(index, 1, updatedBorrow);
    }
  },
  removeBorrow(state, id) {
    state.borrows = state.borrows.filter((borrow) => borrow.id !== id);
  },
  setLoading(state, loading) {
    state.loading = loading;
  },
  setError(state, error) {
    state.error = error;
  },
};

export default {
  namespaced: true,
  state,
  getters,
  actions,
  mutations,
};
