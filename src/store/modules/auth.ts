// import axios from 'axios';

// const state = {
//   user: null,
//   token: null,
//   permissions: [],
//   roles: []
// };

// const getters = {
//   isAuthenticated: state => !!state.token,
//   user: state => state.user,
//   permissions: state => state.permissions,
//   roles: state => state.roles
// };

// const actions = {
//   async login({ dispatch }, credentials) {
//     const response = await axios.post('login', credentials);
//     await dispatch('attempt', response.data.token);
//   },
//   async attempt({ commit, state }, token) {
//     if (token) {
//       commit('SET_TOKEN', token);
//     }

//     if (!state.token) {
//       return;
//     }

//     try {
//       let response = await axios.get('user');
//       commit('SET_USER', response.data);
//       commit('SET_PERMISSIONS', response.data.permissions);
//       commit('SET_ROLES', response.data.roles);
//     } catch (e) {
//       commit('SET_TOKEN', null);
//       commit('SET_USER', null);
//       commit('SET_PERMISSIONS', []);
//       commit('SET_ROLES', []);
//     }
//   },
//   logout({ commit }) {
//     return axios.post('logout').then(() => {
//       commit('SET_TOKEN', null);
//       commit('SET_USER', null);
//       commit('SET_PERMISSIONS', []);
//       commit('SET_ROLES', []);
//     });
//   }
// };

// const mutations = {
//   SET_TOKEN(state, token) {
//     state.token = token;
//   },
//   SET_USER(state, user) {
//     state.user = user;
//   },
//   SET_PERMISSIONS(state, permissions) {
//     state.permissions = permissions;
//   },
//   SET_ROLES(state, roles) {
//     state.roles = roles;
//   }
// };

// export default {
//   namespaced: true,
//   state,
//   getters,
//   actions,
//   mutations
// };


// store/modules/auth.js
const state = {
  token: null,
};

const mutations = {
  setToken(state, token) {
      state.token = token;
  },
};

const actions = {
  login({ commit }, token) {
      commit('setToken', token);
      localStorage.setItem('auth_token', token);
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
};

export default {
  namespaced: true,
  state,
  mutations,
  actions,
  getters,
};
