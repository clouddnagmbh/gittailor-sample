'use strict';

function pad(value, width) {
  return String(value).padStart(width, '0');
}

module.exports = { pad };

function formatPrice(cents) {
  return (cents / 100).toFixed(2) + ' EUR';
}

module.exports.formatPrice = formatPrice;
