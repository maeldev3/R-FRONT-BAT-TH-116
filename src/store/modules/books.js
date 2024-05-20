import api from '@/services/api';
import { apiClient } from "@/config/api.config";
const state = {
  books: [],
  book: null,
  loading: false, // Add loading state

};

const getters = {
  allBooks: (state) => state.books,
  singleBook: (state) => state.book,
  isLoading: (state) => state.loading, 

};

const actions = {
  async fetchBooks({ commit }) {
    commit('setLoading', true); 

    try {
      const response = await apiClient.get('/books');
      console.log(response);
      commit('SET_BOOKS', response.data);
    } catch (error) {
      console.error('Error fetching books:', error);
    }
    finally {
      commit('setLoading', false); // Set loading to false after fetching
    }
  },

  async fetchBook({ commit }, id) {
    const response = await api.fetchBook(id);
    commit('setBook', response.data);
  },
  async addBook({ commit }, book) {
    const response = await api.addBook(book);
    commit('newBook', response.data);
  },
  async updateBook({ commit }, book) {
    const response = await api.updateBook(book);
    commit('updateBook', response.data);
  },
  async deleteBook({ commit }, id) {
    await api.deleteBook(id);
    commit('removeBook', id);
  },
};

const mutations = {
  SET_BOOKS(state, books) {
    state.books = books;
  },

  setLoading(state, loading) {
    state.loading = loading;
  },

  setBook: (state, book) => (state.book = book),
  newBook: (state, book) => state.books.push(book),
  updateBook: (state, updatedBook) => {
    const index = state.books.findIndex((book) => book.id === updatedBook.id);
    if (index !== -1) {
      state.books.splice(index, 1, updatedBook);
    }
  },
  removeBook: (state, id) => {
    state.books = state.books.filter((book) => book.id !== id);
  },
};

export default {
  state,
  getters,
  actions,
  mutations,
};
