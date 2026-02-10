'use strict';
const http = require('node:http');
const catalog = require('./catalog');

const server = http.createServer((req, res) => {
  if (req.url === '/books') {
    res.setHeader('content-type', 'application/json');
    res.end(JSON.stringify(catalog.listBooks()));
    return;
  }
  res.statusCode = 200;
  res.end('ok');
});

server.listen(8080);
