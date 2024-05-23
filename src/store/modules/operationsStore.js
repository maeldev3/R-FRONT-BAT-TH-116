import api from '@/services/operations.service';

const state = {
  operations: [],
  operation: null,
  load: false,
  error: null,
};

const getters = {
  allOperations: (state) => state.operations,
  singleOperation: (state) => state.operation,
  isloadOperation: (state) => state.load,
  hasError: (state) => state.error,
};

const mutations = {
  setOperations(state, operations) {
    state.operations = operations;
  },
  setOperation(state, operation) {
    state.operation = operation;
  },
  newOperations(state, operation) {
    state.operation.push(operation);
  },
  updateOperation(state, updatedOperation) {
    const index = state.operations.findIndex((operation) => operation.id === updatedOperation.id);
    if (index !== -1) {
      state.operations.splice(index, 1, updatedOperation);
    }
  },
  removeOperation(state, id) {
    state.operations = state.operations.filter((operation) => operation.id !== id);
  },
  setload(state, load) {
    state.load = load;
  },
  setError(state, error) {
    state.error = error;
  },
};
const actions = {
  async fetchOperations({ commit }) {
    commit('setload', true);
    commit('setError', null);
    try {
      const response = await api.fetchOperations();
      console.log(response);
      commit('setOperations', response.data);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setload', false);
    }
  },
async fetchOperation({ commit }, id) {
    commit('setload', true);
    commit('setError', null);
    try {
      const response = await api.fetchOperation(id);
      commit('setOperation', response.data);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setload', false);
    }
  },
  async addOperation({ commit }, operation) {
    commit('setload', true);
    commit('setError', null);
    try {
      const response = await api.addOperation(operation);
      commit('newOperation', response.data);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setload', false);
    }
  },
  async updateOperation({ commit }, operation) {
    commit('setload', true);
    commit('setError', null);
    try {
      const response = await api.updateOperation(operation);
      commit('updateOperation', response.data);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setload', false);
    }
  },
  async deleteOperation({ commit }, id) {
    commit('setload', true);
    commit('setError', null);
    try {
      await api.deleteOperation(id);
      commit('removeOperation', id);
    } catch (error) {
      commit('setError', error.message);
    } finally {
      commit('setload', false);
    }
  },
};

export default {
  namespaced: true,
  state,
  getters,
  actions,
  mutations,
};
