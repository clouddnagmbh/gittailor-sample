using sample.bookshop as db from '../db/schema';

service CatalogService @(path: '/catalog') {
  @readonly entity Books as projection on db.Books excluding { createdBy, modifiedBy };
  action submitOrder(book : Books:ID, quantity : Integer);
}
