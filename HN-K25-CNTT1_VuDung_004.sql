CREATE DATABASE HACKATHON_CNTT6 ;
USE HACKATHON_CNTT6 ; 

CREATE table Customer(
     customer_id VARCHAR (5) primary key  NOT NULL  ,
     customer_name  VARCHAR (100)  NOT NULL  ,
     customer_email  VARCHAR (100)  NOT NULL  unique,
     customer_phone  VARCHAR (15)  NOT NULL  unique,
     customer_address VARCHAR (255)  NOT NULL 

);

CREATE TABLE Product (
     product_id VARCHAR (5) PRIMARY KEY NOT  NULL ,
	 product_name VARCHAR (50) NOT NULL ,
	 product_price DECIMAL (10,2) NOT NULL ,
     category VARCHAR (20) NOT NULL ,
     stock_quantity INT NOT NULL
);

CREATE TABLE Orders (
     order_id INT primary key not null auto_increment ,
     customer_id VARCHAR (5)  not null   ,
     product_id VARCHAR (5)    NOT NULL ,
     order_date DATE not null ,
     order_quantity INT NOT NULL , 
     total_amount decimal (10,2) NOT NULL 

);

CREATE TABLE payment (
     payment_id INT primary key not null auto_increment ,
     order_id INT    NOT NULL  ,
     payment_method VARCHAR (50) NOT NULL ,
     payment_status VARCHAR (50) NOT NULL 
);

insert into customer (customer_id ,customer_name  ,customer_email ,customer_phone ,  customer_address ) value 
            ('C001' , 'Nguyen Anh Tu', 'tu.nguyen@example.com','0987654321' ,'Hanoi'),
			('C002' , 'Tran Thi Mai', 'mai.tran@example.com','0987654322' ,'Ho Chi Minh'),
			('C003' , 'Le Minh Hoang', 'hoang.le@example.com','0987654323' ,'Danang'),
			('C004' , 'Pham Hoang Nam', 'nam.pham@example.com','0987654324' ,'Hue'),
			('C005' , 'Vu Minh Thu', 'thu.vu@example.com','0987654325' ,'Hai Phong') ; 
            
		
insert into product (product_id, product_name ,  category, product_price , stock_quantity ) value 
            ('P001', 'Laptop Dell','Electronics' , '15000.00', '10' ),
            ('P002', 'iPhone 15 ','Electronics' , '20000.00', '5' ),
            ('P003', 'Laptop Dell','Clothing' , '200.00', '50' ),
            ('P004', 'Laptop Dell','Footwear' , '1500.00', '20' ),
            ('P005', 'Laptop Dell','Furniture' , '500.00', '15' );

insert into orders (order_id , customer_id, product_id , order_date , order_quantity ,total_amount ) value 
            ( '1 ','C001' , 'P001'  , '2025-06-01', 1 , '15000.00'),
            ( '2 ','C002' , 'P003'  , '2025-06-02', 2 , '15000.00'),
            ( '3 ','C003' , 'P002'  , '2025-06-03', 1 , '15000.00'),
            ( '4 ','C004' , 'P004'  , '2025-06-03',1 , '15000.00'),
            ( '5 ','C005' , 'P001'  , '2025-06-04', 2 , '15000.00');
            
insert into Payment (payment_id , order_id , payment_date , payment_method ,payment_status ) value 
            ('1', '1', '2025-06-01','Banking', 'Paid'),
            ('2','2','2025-06-02', 'Cash','Paid'),
            ('3','3','2025-06-03', 'Credit Card','Paid'),
            ('4','4','2025-06-04', 'Banking','Pending'),
            ('5','5','2025-06-05','Credit Card','Paid' );
            
-- cap nhat thong tin 
UPDATE customer
SET customer_phone =  "0999888777"
WHERE customer_id = 'C001'; 

-- xoa tat ca ban ghi 
DELETE FROM Payment 
WHERE payment_status  = 'Pending';

--  Bỏ qua 2, lấy 3 ban ghi  tiếp theo
SELECT product_id, product_name
FROM Product
LIMIT 3 OFFSET 2;

-- danh sach sap xep theo thu tu giam dan 
SELECT order_id, orders_date, total_amount
FROM Orders
ORDER BY total_amount  DESC;

-- lay thong tin tu 3 ban ghi moi nhat 
SELECT *
FROM Payment
WHERE payment_date  = 'DATE'
LIMIT 3;



            



            
            


