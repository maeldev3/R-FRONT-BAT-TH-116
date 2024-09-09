import Vue from 'vue';
import Vuex from 'vuex';
import axios from 'axios';

const state = {
  token: null,
  roles: [],
  permissions: [],
};

const mutations = {
  setToken(state, token) {
      state.token = token;
  },

  // SET_USER(state, user) {
  //   state.user = user;
  // },
  // SET_ROLES(state, roles) {
  //   state.roles = roles;
  // },
  // SET_PERMISSIONS(state, permissions) {
  //   state.permissions = permissions;
  // },

};

const actions = {
  async login({ commit }, credentials) {
    try {
      const response = await axios.post('/api/login', credentials);
      const { token, user, roles, permissions } = response.data;

      localStorage.setItem('auth_token', token);
      commit('SET_USER', user);
      commit('SET_ROLES', roles);
      commit('SET_PERMISSIONS', permissions);
    } catch (error) {
      console.error('Login failed:', error);
    }
  },

  logout({ commit }) {
      commit('setToken', null);
      localStorage.removeItem('auth_token');
  },
};

const getters = {
  isAuthenticated(state) {
      return !!state.token;
  },
  // hasRole: (state) => (role) => {
  //   return state.roles.includes(role);
  // },
  // hasPermission: (state) => (permission) => {
  //   return state.permissions.includes(permission);
  // },
  // hasRole: (state) => (roleName) => {
  //   return state.roles.some(role => role.name === roleName);
  // },
  // hasPermission: (state) => (permissionName) => {
  //   return state.permissions.some(permission => permission.name === permissionName);
  // },

};

export default {
  namespaced: true,
  state,
  mutations,
  actions,
  getters,
};



