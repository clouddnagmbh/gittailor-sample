'use strict';
// In-memory catalog of books.
const books = [];

function addBook(title, author) {
  const book = { id: books.length + 1, title, author: normalizeAuthor(author) };
  books.push(book);
  return book;
}

function listBooks() {
  return books.slice();
}

module.exports.addBook = addBook;
module.exports.listBooks = listBooks;

function searchByTitle(query) {
  const q = query.toLowerCase();
  return books.filter((b) => b.title.toLowerCase().includes(q));
}

module.exports.searchByTitle = searchByTitle;

function normalizeAuthor(name) {
  return String(name).trim().replace(/\s+/g, ' ');
}
