create database Ecommerce;
use ecommerce;
create table Product(
ProductID INT primary key,
Product_Name varchar(30),
SellerID INT,
Foreign key(SellerID) references Seller (SellerID),
MRP float,
CategoryID int,
foreign key(CategoryID) references Category(CategoryID),
Stock Bool,
Brand varchar(20)
);
Create table Seller(
SellerID INT primary key,
Name varchar(20),
Phone varchar(15),
Total_sales float
);
create table Category(
CategoryID int primary key,
CategoryName enum('Gadgets','Mobiles','Beauty','Fashion','Electronics','Appliances','Food'),
Description Varchar(50)
); 
create table Orders(
OrderID int primary key,
Order_Number int,
Shipping_Date Datetime,
Order_Date Datetime,
Order_Amount Float,
Cart_CartID int,
Customer_CustomerID int,
foreign key (Customer_CustomerID) references Customer (CustomerID),
Order_Status enum('Order Placed','Dispatched','Shipped','Delivered') Not null
);
create table Order_Items(
Sno int auto_increment primary key,
Order_orderID int,
foreign key(Order_orderID) references Orders(OrderID),
Product_ProductID int,
foreign key(Product_ProductID) references product(ProductID),
Quantity int check(Quantity<>0),
MRP float
);

create table Review(
ReviewID int primary key,
Descriptions varchar(50),
Ratings enum('1','2','3','4','5'),
Product_ProductID int unique,
Customer_CustomerID int,
foreign key(Customer_CustomerID) references customer(CustomerID)
);

create table customer(
CustomerID int primary key,
First_Name varchar(10),
Middle_Name varchar(10),
Last_Name varchar(10),
Email varchar(30),
DOB date,
Phone bigint,
Age smallint,
Country char(10) default'India'
);


