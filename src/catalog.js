'use strict';
// In-memory catalog of books.
const books = [];

function addBook(title, author) {
  const book = { id: books.length + 1, title, author };
  books.push(book);
  return book;
}

function listBooks() {
  return books.slice();
}

module.exports.addBook = addBook;
module.exports.listBooks = listBooks;
