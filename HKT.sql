create database HACKATHON;
use HACKATHON;

create table Customer (
	CUSTOMER_ID varchar(5) primary key,
    CUSTOMER_NAME varchar(100) not null,
    CUSTOMER_EMAIL varchar(100) not null unique,
    CUSTOMER_PHONE varchar(15) not null unique,
    CUSTOMER_ADDRESS varchar(255) not null
);

create table Product (
	PRODUCT_ID varchar(5) primary key,
    PRODUCT_NAME varchar(50) not null,
    PRODUCT_PRICE decimal(10,2) not null,
    CATEGORY varchar(20) not null,
    STOCK_QUANTITY int not null
);

create table Orders (
	ORDER_ID int primary key auto_increment,
	CUSTOMER_ID varchar(5),
    PRODUCT_ID varchar(5),
    ORDER_DATE date not null,
    ORDER_QUANTITY int not null,
    TOTAL_AMOUNT decimal(10,2) not null,
    foreign key (CUSTOMER_ID) references Customer(CUSTOMER_ID),
    foreign key (PRODUCT_ID) references Product(PRODUCT_ID)
);

create table Payment (
	PAYMENT_ID int primary key auto_increment,
	ORDER_ID int,
    PAYMENT_METHOD varchar(50) not null,
    PAYMENT_DATE date not null,
    PAYMENT_STATUS varchar(50) not null,
    foreign key (ORDER_ID) references Orders(ORDER_ID)
);

insert into Customer (CUSTOMER_ID, CUSTOMER_NAME, CUSTOMER_EMAIL, CUSTOMER_PHONE, CUSTOMER_ADDRESS)
values
	('C001','Nguyen Anh Tu','tu.nguyen@example.com','0987654321','Hanoi'),
	('C002','Tran Thi Mai','mai.tran@example.com','0987654322','Ho Chi Minh'),
	('C003','Le Minh Hoang','hoang.le@example.com','0987654323','Danang'),
	('C004','Pham Hoang Nam','nam.pham@example.com','0987654324','Hue'),
	('C005','Vu Minh Thu','thu.vu@example.com','0987654325','Hai Phong');

insert into Product (PRODUCT_ID, PRODUCT_NAME, CATEGORY, PRODUCT_PRICE, STOCK_QUANTITY)
values
	('P001','Laptop Dell','Electronics',15000.00,10),
	('P002','iPhone 15','Electronics',20000.00,5),
	('P003','T-Shirt','Clothing',200.00,50),
	('P004','Running Shoes','Footwear',1500.00,20),
	('P005','Table Lamp','Furniture',500.00,15);
    
insert into Orders (ORDER_ID, CUSTOMER_ID, PRODUCT_ID, ORDER_DATE, ORDER_QUANTITY, TOTAL_AMOUNT)
values
	(1,'C001','P001','2025-06-01',1,15000.00),
	(2,'C002','P003','2025-06-02',2,400.00),
	(3,'C003','P002','2025-06-03',1,20000.00),
	(4,'C001','P004','2025-06-03',1,1500.00),
	(5,'C005','P001','2025-06-04',2,30000.00);
    
insert into Payment (PAYMENT_ID, ORDER_ID, PAYMENT_DATE, PAYMENT_METHOD, PAYMENT_STATUS)
values
	(1,1,'2025-06-01','Banking','Paid'),
	(2,2,'2025-06-02','Cash','Paid'),
	(3,3,'2025-06-03','Credit Card','Paid'),
	(4,4,'2025-06-04','Banking','Pending'),
	(5,5,'2025-06-05','Credit Card','Paid');

set SQL_SAFE_UPDATES = 0;

-- 3
update Customer
SET CUSTOMER_PHONE = '0999888777'
where CUSTOMER_ID = 'C001';

-- 4
update Product
SET STOCK_QUANTITY = STOCK_QUANTITY + 50
	and PRODUCT_PRICE = PRODUCT_PRICE * 1.1
where PRODUCT_ID = 'P003';

-- 5
delete from Payment
where PAYMENT_STATUS = 'Pending'
	and PAYMENT_METHOD = 'Banking';
    
-- 6
select PRODUCT_ID, PRODUCT_NAME, PRODUCT_PRICE
from Product
where CATEGORY = 'Electronics'
	and PRODUCT_PRICE > 10000;
    
-- 7 
select CUSTOMER_NAME, CUSTOMER_EMAIL, CUSTOMER_ADDRESS
from Customer
where CUSTOMER_NAME like 'Nguyen%';

-- 8
select ORDER_ID, ORDER_DATE, TOTAL_AMOUNT
from Orders
order by TOTAL_AMOUNT desc;

-- 9
select *
from Payment
order by PAYMENT_DATE desc
limit 3;

-- 10
select PRODUCT_ID, PRODUCT_NAME
from Product
limit 3
offset 2;

-- 11
select o.ORDER_ID, c.CUSTOMER_NAME, p.PRODUCT_NAME, o.TOTAL_AMOUNT
from Orders o
join Customer c on o.CUSTOMER_ID = c.CUSTOMER_ID
join Product p on o.PRODUCT_ID = p.PRODUCT_ID
where o.TOTAL_AMOUNT > 1000;

-- 12
select p.PRODUCT_ID, p.PRODUCT_NAME, o.ORDER_ID
from Product p
left join Orders o on p.PRODUCT_ID = o.PRODUCT_ID;

-- 13

-- 14

-- 15
select o.ORDER_ID, c.CUSTOMER_NAME, o.TOTAL_AMOUNT
from Orders o
join Customer c on o.CUSTOMER_ID = c.CUSTOMER_ID
where o.TOTAL_AMOUNT > (
    select avg(TOTAL_AMOUNT)
    from Orders
);

-- 16
select distinct c.CUSTOMER_NAME, c.CUSTOMER_PHONE
from Customer c
join Orders o on o.CUSTOMER_ID = c.CUSTOMER_ID
join Product p on o.PRODUCT_ID = p.PRODUCT_ID
join Payment pay on o.ORDER_ID = pay.ORDER_ID
where  pay.PAYMENT_STATUS = 'Paid'
	and p.CATEGORY = 'Electronics';

-- 17
select o.ORDER_ID, c.CUSTOMER_NAME, p.PRODUCT_NAME, pay.PAYMENT_METHOD, pay.PAYMENT_STATUS
from Orders o
join Customer c on o.CUSTOMER_ID = c.CUSTOMER_ID
join Product p on o.PRODUCT_ID = p.PRODUCT_ID
join Payment pay on o.ORDER_ID = pay.ORDER_ID;

