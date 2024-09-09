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
        is_show_sidebar: true,
        is_show_search: false,
        is_dark_mode: false,
        dark_mode: 'light',
        locale: null,
        menu_style: 'vertical',
        layout_style: 'full',
        user: null,               
        roles: [],               
        permissions: [], 
        countryList: [
            { code: 'zh', name: 'Chinese' },
            { code: 'da', name: 'Danish' },
            { code: 'en', name: 'English' },
            { code: 'fr', name: 'French' },
            { code: 'de', name: 'German' },
            { code: 'el', name: 'Greek' },
            { code: 'hu', name: 'Hungarian' },
            { code: 'it', name: 'Italian' },
            { code: 'ja', name: 'Japanese' },
            { code: 'pl', name: 'Polish' },
            { code: 'pt', name: 'Portuguese' },
            { code: 'ru', name: 'Russian' },
            { code: 'es', name: 'Spanish' },
            { code: 'sv', name: 'Swedish' },
            { code: 'tr', name: 'Turkish' },
        ],
        user: null,
        permissions: [],
    },
    mutations: {
        SET_USER(state, user) {
            state.user = user;
          },
          SET_ROLES(state, roles) {
            state.roles = roles;
          },
          SET_PERMISSIONS(state, permissions) {
            state.permissions = permissions;
          },

        setLayout(state, payload) {
            console.log(payload);
            state.layout = payload;
        },
        setUser(state, user) {
            state.user = user;
        },
      
        toggleSideBar(state, value) {
            state.is_show_sidebar = value;
        },
        toggleSearch(state, value) {
            state.is_show_search = value;
        },
        toggleLocale(state, value) {
            value = value || 'en';
            i18n.global.locale = value;
            localStorage.setItem('i18n_locale', value);
            state.locale = value;
        },

        toggleDarkMode(state, value) {
            //light|dark|system
            value = value || 'light';
            localStorage.setItem('dark_mode', value);
            state.dark_mode = value;
            if (value == 'light') {
                state.is_dark_mode = false;
            } else if (value == 'dark') {
                state.is_dark_mode = true;
            } else if (value == 'system') {
                if (window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches) {
                    state.is_dark_mode = true;
                } else {
                    state.is_dark_mode = false;
                }
            }

            if (state.is_dark_mode) {
                document.querySelector('body').classList.add('dark');
            } else {
                document.querySelector('body').classList.remove('dark');
            }
        },

        toggleMenuStyle(state, value) {
            //horizontal|vertical|collapsible-vertical
            value = value || '';
            localStorage.setItem('menu_style', value);
            state.menu_style = value;
            if (!value || value === 'vertical') {
                state.is_show_sidebar = true;
            } else if (value === 'collapsible-vertical') {
                state.is_show_sidebar = false;
            }
        },

        toggleLayoutStyle(state, value) {
            //boxed-layout|large-boxed-layout|full
            value = value || '';
            localStorage.setItem('layout_style', value);
            state.layout_style = value;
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
        hasRole: (state) => (roleName) => {
            return state.roles.some(role => role.name === roleName);
          },
          hasPermission: (state) => (permissionName) => {
            return state.permissions.some(permission => permission.name === permissionName);
          },
        // hasRole: (state) => (role) => {
        //     return state.roles.includes(role);
        //   },
        //   hasPermission: (state) => (permission) => {
        //     return state.permissions.includes(permission);
        //   },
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
