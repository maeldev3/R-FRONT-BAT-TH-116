
import { apiClient } from "../config/api.config";

export default {
  // Books
  async fetchBooks() {
   return  await apiClient.get('/books');
  },
  fetchBook(id) {
    return apiClient.get(`/books/${id}`);
  },
  addBook(book) {
    return apiClient.post('/books', book);
  },
  updateBook(book) {
    return apiClient.put(`/books/${book.id}`, book);
  },
  deleteBook(id) {
    return apiClient.delete(`/books/${id}`);
  },

  // Borrows
  fetchBorrows() {
    return apiClient.get('/borrows');
  },
  fetchBorrow(id) {
    return apiClient.get(`/borrows/${id}`);
  },
  addBorrow(borrow) {
    return apiClient.post('/borrows', borrow);
  },
  updateBorrow(borrow) {
    return apiClient.put(`/borrows/${borrow.id}`, borrow);
  },
  deleteBorrow(id) {
    return apiClient.delete(`/borrows/${id}`);
  }
};
