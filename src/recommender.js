'use strict';
// Experiment: naive "customers also bought" recommender.
function recommend(history) {
  return history.slice(-3);
}
module.exports = { recommend };
