'use strict';
// Experiment: naive "customers also bought" recommender.
function recommend(history) {
  return history.slice(-5);
}
module.exports = { recommend };
