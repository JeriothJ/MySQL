use ecommerce;
Alter table category rename column Description to Descriptions;
Alter table category modify column Descriptions varchar(100);
alter table category add ID int;

update customer set First_Name='Hubert' where CustomerID=705;
update product set Stock=False where ProductID in(70,47,16,1,20);
update customer set Middle_Name='Jabez' where CustomerID=705;
update category set ID=case
when CategoryID=11001 then 1
when CategoryID=21001 then 2
when CategoryID=31001 then 3
when CategoryID=41001 then 4
when CategoryID=51001 then 5
when CategoryID=61001 then 6
when CategoryID=71001 then 7
else ID
end;
SET sql_safe_updates = 0;

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    appointment_date DATE,
    appointment_time TIME
);

INSERT INTO appointments (appointment_id, patient_name, appointment_date, appointment_time)
VALUES (1, 'Alice Brown', '2025-02-14', '10:30:00'),
       (2, 'Bob White', '2025-02-15', '14:00:00'),
       (3, 'Charlie Green', '2025-02-16', '09:00:00');
       
Alter table appointments drop column appointment_time;
Truncate table appointments;
Drop table appointments;


create index IDs on product(ProductID,sellerID,CategoryID);
show indexes from product;

select * from product;
select distinct sellerID from product;
select * from orders where order_amount>10000; 
select * from orders order by shipping_date desc;

select * from orders where order_status='order placed' and order_date>2025-02-02;
select * from orders where order_status='Order placed' or order_status='dispatched';
select * from orders where not order_status='Delivered';

select * from customer where Middle_Name is null;
select * from customer where middle_name is not null;

-- top sellers
select * from seller order by total_sales desc Limit 3;
-- lesser sales
select * from seller order by total_sales desc limit 6 offset 5;


select min(total_sales) from seller;
select max(MRP) from order_items;
select sum(MRP) from order_items;
select count(sellerID)from product where MRP>10000;
select avg(Total_Sales) from seller;

select * from customer where First_Name like 'p%';
select * from customer where Last_Name like '%n';
select * from customer where First_Name like '___er';

select Product_Name from product where SellerID in(1,2);
select Order_Status,OrderID from orders where OrderID between 10251 and 10258; 
select OrderID,Order_Number from orders where orderID not between 10251 and 10258;
select productID,product_Name from product where productID between 35 and 47 and categoryID in(0031001,0041001,0051001);
select First_Name,customerID,Age from customer where Last_Name between 'Kramer' and 'Wong' order by age;
select * from orders where order_date between '2025-01-01' and '2025-02-28';
select Order_Status as Status from orders;

-- joins
select Product.ProductID,Product.Product_Name,Review.Ratings,Review.Descriptions from Product inner join Review on Product.ProductID=Review.Product_ProductID;
select Product.Product_Name,Product.Stock,Seller.SellerID,Seller.Total_Sales from Product left join Seller on Product.SellerID=Seller.SellerID;
select Product.Product_Name,Product.Stock,Seller.SellerID,Seller.Total_Sales from Product right join Seller on Product.SellerID=Seller.SellerID;

Select MRP,Round(MRP,1) as Rate from order_items;
select MRP,Truncate(MRP,1) as Rate from Order_Items;
select Quantity,MRP,mod(MRP,Quantity) as Item_Rate from order_items;

select Shipping_Date,date_sub(Shipping_Date,Interval 2 Day) as Early from Orders;
select Shipping_Date,date_add(Shipping_Date,Interval 3 Day) as Delay from Orders;
select datediff(Order_Date,Shipping_Date) as Delivery_Time from Orders;
select '2025-02-12'+interval 3 day as delay from Orders where Order_status='Dispatched';
select month(Order_date) as Placed_Month from Orders;

Select customerID,First_Name from customer
union
select product_productID,ratings from review
union
select order_amount,Order_status from orders;

select product_productID,ratings from review
union all
select order_amount,Order_status from orders;

select count(stock),stock from product group by stock;
select count(SellerID),sellerID from product group by sellerID having sellerID>2;
select Product_Name, Stock from product where exists(select quantity from order_items where MRP>1000);
select customer_customerID,order_amount from orders where order_amount>any (select MRP from product);
select customer_customerID,order_amount from orders where order_amount>all (select MRP from product);
select p.productID,p.brand from product p where p.MRP>(select avg(o.mrp) from order_items o where p.productID=o.Product_productID);
update product set MRP=MRP*6.5 where CategoryID in (select CategoryID from category where ID>5);

create table Purchase as select Product_productID,Quantity,MRP from order_items;
alter table purchase add column Order_Status enum('Order Placed','Dispatched','Shipped','Delivered');
alter table purchase add column Order_Amount float;
alter table purchase drop column order_status;
alter table purchase drop column order_amount;

select isnull(Middle_Name) from customer;

create view Temp as (select Product_ProductID,quantity,MRP from order_items 
union
select orderID,order_status,Order_Amount from orders);




create user 'Jeri'@'localhost' identified by 'sqltemp17';
GRANT ALL PRIVILEGES ON practice.* TO 'Jeri'@'localhost';
show grants for 'Jeri'@'localhost';
REVOKE ALL PRIVILEGES ON practice.* FROM 'Jeri'@'localhost';
Grant select,insert,delete,update on ecommerce.purchase to 'Jeri'@'localhost';

start transaction;
commit;

/*Delimiter //
create procedure Minsales(in min_sale int)
begin
select * from seller where Total_sales>min_sale;
end //
Delimiter ;
call Minsales(50); */

delimiter $$
create trigger alert
on ecommerce
for create_table,Alter_table,Drop_table
as
begin
print'you can not create,drop and alter table in this database';
end; 
delimiter $$

alter table customer rename column Email to EmailID;
update review set Ratings=2 where reviewID=2646;

