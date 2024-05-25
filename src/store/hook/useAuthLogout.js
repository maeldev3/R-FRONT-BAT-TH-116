import { ref, watch, onMounted, beforeDestroy } from 'vue';
import store from '@/store'; // Replace with your store path

export default function useAutoLogout(timeout = 60 * 1000) { // Default to 1 minute
  const token = ref(localStorage.getItem('auth_token'));

  const clearSession = () => {
    store.commit('clearToken');
    localStorage.removeItem('auth_token');
  };

  const setSessionTimeout = () => {
    clearTimeout(state.sessionTimeout); // Clear any existing timeout
    state.sessionTimeout = setTimeout(clearSession, timeout);
  };

  onMounted(setSessionTimeout);

  watch(token, () => {
    if (token.value) {
      setSessionTimeout();
    } else {
      clearTimeout(state.sessionTimeout);
    }
  });

  beforeDestroy(clearTimeout);

  return { token };
}
