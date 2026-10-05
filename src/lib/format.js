'use strict';

function pad(value, width) {
  return String(value).padStart(width, '0');
}

module.exports = { pad, formatPrice };

function formatPrice(cents) {
  return (Math.round(cents) / 100).toFixed(2) + ' EUR';
}


