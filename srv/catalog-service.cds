using my.orders as db from '../db/schema';

service CatalogService {
    entity Orders as projection on db.Orders;
    //entity OrderItems as projection on db.OrderItems excluding {price};
    entity OrderItems as projection on db.OrderItems order by price asc;
}