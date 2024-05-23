import { createStore } from 'vuex';
import auth from './modules/auth';
import books from './modules/books';
import borrows from './modules/borrows';
import roles from './modules/roles';
import permission from './modules/permission';
import operations from './modules/operationsStore';

const store = createStore({
    state: {
        layout: 'app',
        user: null,
        permissions: [],
    },
    mutations: {
        setLayout(state, payload) {
            console.log(payload);
            state.layout = payload;
        },
        setUser(state, user) {
            state.user = user;
        },
        setPermissions(state, permissions) {
            state.permissions = permissions;
        },
    },
    actions: {
        async fetchUser({ commit }) {
            try {
                const { data } = await axios.get('/api/user');
                commit('setUser', data.user);
                commit('setPermissions', data.permissions);
            } catch (error) {
                // Handle error, e.g., token expired or invalid
                localStorage.removeItem('auth_token');
                commit('setUser', null);
                commit('setPermissions', []);
            }
        },
    },
    getters: {
        layout(state) {
            return state.layout;
        },
        hasPermission: (state) => (permission) => {
            return state.permissions.includes(permission);
        },
    },
    modules: {
        auth,
        books,
        borrows,
        roles,
        permission,
        operations
    },
});

export default store;
