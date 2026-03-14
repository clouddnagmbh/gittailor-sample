'use strict';
const test = require('node:test');
const assert = require('node:assert');
const { isValidIsbn } = require('../src/catalog');

test('rejects short numbers', () => {
  assert.strictEqual(isValidIsbn('123'), false);
});
