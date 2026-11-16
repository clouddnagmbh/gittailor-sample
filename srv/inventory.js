'use strict';

module.exports = (srv) => {
  srv.before('READ', 'Inventory', (req) => {
    req.query.orderBy('location');
  });
};
