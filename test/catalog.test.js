'use strict';
const test = require('node:test');
const assert = require('node:assert');
const catalog = require('../src/catalog');

test('search finds books by title', () => {
  catalog.addBook('Dune', 'Frank Herbert');
  assert.strictEqual(catalog.searchByTitle('dun').length, 1);
});
