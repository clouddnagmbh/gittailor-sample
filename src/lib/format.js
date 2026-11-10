'use strict';

function pad(value, width) {
  return String(value).padStart(width, '0');
}

module.exports = { pad, formatPrice };

function formatPrice(cents) {
  return new Intl.NumberFormat('de-DE', { style: 'currency', currency: 'EUR' }).format(cents / 100);
}


