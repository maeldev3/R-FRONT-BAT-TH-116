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





// const state = {
//   user: null, // Store user information here
//   token: null, // Store the token here
//   sessionTimeout: null, // Handle for timeout function
// };

// const mutations = {
//   setUser(state, user) {
//     state.user = user;
//   },
//   setToken(state, token) { // Add this mutation definition
//     state.token = token;
//     // Clear any existing timeout before setting a new one
//     clearTimeout(state.sessionTimeout);
//     // Set a timeout function to automatically remove the session after 15 minutes
//     state.sessionTimeout = setTimeout(() => {
//       state.token = null;
//       state.user = null; // Clear user information on timeout
//       localStorage.removeItem('auth_token');
//     }, 1 * 60 * 1000); // 15 minutes in milliseconds
//   },
//   clearToken(state) {
//     state.token = null;
//     state.user = null; // Clear user information on logout
//     clearTimeout(state.sessionTimeout);
//     localStorage.removeItem('auth_token');
//   },
// };


// const actions = {
//   login({ commit }, { user, token }) { // Receive both user and token
//     commit('setUser', user);
//     commit('setToken', token);
//     localStorage.setItem('auth_token', token); // Store token in localStorage for persistence
//   },
//   logout({ commit }) {
//     commit('clearToken');
//   },
// };

// const getters = {
//   isAuthenticated(state) {
//     return !!state.token;
//   },
//   currentUser(state) {
//     return state.user; // Return the entire user object
//   },
// };

// export default {
//   namespaced: true,
//   state,
//   mutations,
//   actions,
//   getters,
// };
