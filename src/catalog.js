'use strict';
// In-memory catalog of books.
const books = [];

function addBook(title, author, category = "general") {
  const book = { id: books.length + 1, title, author: normalizeAuthor(author), category };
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

function isValidIsbn(value) {
  const digits = String(value).replace(/[^0-9]/g, '');
  if (digits.length !== 13) return false;
  let sum = 0;
  for (let i = 0; i < 13; i++) {
    sum += Number(digits[i]) * (i % 2 === 0 ? 1 : 3);
  }
  return sum % 10 === 0;
}

module.exports.isValidIsbn = isValidIsbn;

function listCategories() {
  return [...new Set(books.map((b) => b.category))].sort();
}

module.exports.listCategories = listCategories;

function setPrice(book, cents) {
  book.priceCents = cents;
  return book;
}

module.exports.setPrice = setPrice;

function filterByCategory(category) {
  return books.filter((b) => b.category === category);
}

module.exports.filterByCategory = filterByCategory;

const reviews = [];

function addReview(bookId, stars, text) {
  reviews.push({ bookId, stars, text });
  return reviews.length;
}

module.exports.addReview = addReview;

function importBooks(rows) {
  return rows.map((r) => addBook(r.title, r.author, r.category));
}

module.exports.importBooks = importBooks;

function rate(book, stars) {
  if (!Number.isInteger(stars) || stars < 1 || stars > 5) throw new RangeError('stars must be 1..5');
  book.rating = stars;
  return book;
}

module.exports.rate = rate;
