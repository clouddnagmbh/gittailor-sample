'use strict';

function pad(value, width) {
  return String(value).padStart(width, '0');
}

module.exports = { pad };
