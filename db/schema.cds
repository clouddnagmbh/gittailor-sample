namespace sample.bookshop;

using { cuid, managed } from '@sap/cds/common';

entity Authors : cuid, managed {
  name  : String(111);
  books : Association to many Books on books.author = $self;
}

entity Books : cuid, managed {
  title  : localized String(111);
  author : Association to Authors;
  stock  : Integer;
  genre  : String(40);
}

entity Reviews : cuid, managed {
  book   : Association to Books;
  stars  : Integer;
  text   : String(1000);
}

entity Inventory : managed {
  key book     : Association to Books;
      location : String(40);
      onHand   : Integer;
}
