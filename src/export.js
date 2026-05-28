'use strict';
const catalog = require('./catalog');

function toCsv() {
  return catalog.listBooks().map((b) => [b.id, b.title, b.author].join(';')).join('\n');
}

module.exports = { toCsv };
