using my.orders as db from '../db/schema';

service RestrictedService @(require:'admin'){
    entity Orders as projection on db.Orders;
    entity OrderItems as projection on db.OrderItems;
}