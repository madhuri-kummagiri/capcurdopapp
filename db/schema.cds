namespace my.orders;
using{cuid,  managed} from '@sap/cds/common';
@cds.search:{status}
entity Orders: managed{
    key ID:UUID;
    orderDate:Date;
    status:String(20);
    totalAmount:Decimal(10,2);
    createdBy:String(50);
    items:Composition of many OrderItems on items.order=$self;

}

entity OrderItems{
    key ID:UUID;
    order:Association to Orders;
    product:String(50);
    quantity:Integer;
    price:Decimal(10,2);

}