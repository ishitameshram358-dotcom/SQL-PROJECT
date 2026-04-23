create DATABASE Flipkart;
use Flipkart;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(10),
    city VARCHAR(50),
    registered_date DATE
);



drop table sellers;

CREATE TABLE Sellers (
    seller_id INT PRIMARY KEY,
    seller_name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    brand VARCHAR(50),
    price DECIMAL(10,2),
    seller_id INT,
    FOREIGN KEY (seller_id) REFERENCES Sellers(seller_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id INT  PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(30),
    amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE Delivery (
    delivery_id INT PRIMARY KEY,
    order_id INT,
    delivery_date DATE,
    delivery_status VARCHAR(30),
    city VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Customers (customer_id,first_name,last_name,email,phone,city,registered_date) VALUES
(21,'Aman','Sharma','aman1@flipkart.com','987610001','Delhi','2023-01-10'),
(22,'Riya','Verma','riya@flipkart.com','987610002','Mumbai','2023-01-12'),
(23,'Arjun','Singh','arjun@flipkart.com','987610003','Kolkata','2023-01-13'),
(24,'Neha','Kapoor','neha@flipkart.com','987610004','Chennai','2023-01-14'),
(31,'Kabir','Mishra','kabir@flipkart.com','987610005','Delhi','2023-01-15'),
(30,'Priya','Jain','priya@flipkart.com','987610006','Pune','2023-01-16'),
(29,'Rohit','Seth','rohit@flipkart.com','987610007','Hyderabad','2023-01-17'),
(28,'Simran','Bhatia','simran@flipkart.com','987610008','Delhi','2023-01-18'),
(27,'Karan','Gupta','karan@flipkart.com','987610009','Bangalore','2023-01-19'),
(26,'Anjali','Mehta','anjali@flipkart.com','987610010','Pune','2023-01-20'),
(25,'Aarav','Gill','aarav@flipkart.com','987610011','Mumbai','2023-01-21'),
(36,'Zoya','Ali','zoya@flipkart.com','987610012','Delhi','2023-01-22'),
(35,'Raj','Thakur','raj@flipkart.com','987610013','Kolkata','2023-01-23'),
(37,'Sana','Malik','sana@flipkart.com','987610014','Chennai','2023-01-24'),
(38,'Tanya','Joshi','tanya@flipkart.com','987610015','Delhi','2023-01-25'),
(39,'Veer','Chauhan','veer@flipkart.com','987610016','Bangalore','2023-01-26'),
(40,'Mahi','Khan','mahi@flipkart.com','987610017','Hyderabad','2023-01-27'),
(41,'Ravi','Reddy','ravi@flipkart.com','987610018','Pune','2023-01-28'),
(42,'Anushka','Rao','anushka@flipkart.com','987610019','Chennai','2023-01-29'),
(43,'Nikhil','Patel','nikhil@flipkart.com','987610020','Mumbai','2023-01-30');

INSERT INTO Orders (order_id,customer_id,order_date,status) VALUES
(50,21,'2024-01-10','Delivered'),
(51,22,'2024-01-11','Delivered'),
(52,23,'2024-01-12','Pending'),
(53,24,'2024-01-13','Delivered'),
(54,31,'2024-01-14','Shipped'),
(55,30,'2024-01-15','Delivered'),
(56,29,'2024-01-16','Cancelled'),
(57,28,'2024-01-17','Delivered'),
(58,27,'2024-01-18','Delivered'),
(59,26,'2024-01-19','Pending'),
(60,25,'2024-01-20','Delivered'),
(61,36,'2024-01-21','Delivered'),
(62,35,'2024-01-22','Delivered'),
(63,37,'2024-01-23','Delivered'),
(64,38,'2024-01-24','Pending'),
(65,39,'2024-01-25','Delivered'),
(66,40,'2024-01-26','Delivered'),
(67,41,'2024-01-27','Delivered'),
(68,42,'2024-01-28','Pending'),
(69,43,'2024-01-29','Delivered');

INSERT INTO Payments (payment_id,order_id,payment_date,payment_method,amount,status) VALUES
(70,50,'2024-01-10','Card',79999,'Paid'),
(71,51,'2024-01-11','UPI',72999,'Paid'),
(72,52,'2024-01-12','Card',59999,'Pending'),
(73,53,'2024-01-13','UPI',24999,'Paid'),
(74,54,'2024-01-14','Card',4999,'Paid'),
(75,55,'2024-01-15','Cash',6999,'Paid'),
(76,56,'2024-01-16','UPI',3499,'Refunded'),
(77,57,'2024-01-17','Card',999,'Paid'),
(78,58,'2024-01-18','UPI',2999,'Paid'),
(79,59,'2024-01-19','Card',61999,'Paid'),
(80,60,'2024-01-20','UPI',39999,'Paid'),
(81,61,'2024-01-21','Card',54999,'Paid'),
(82,62,'2024-01-22','UPI',2499,'Paid'),
(83,63,'2024-01-23','Cash',1499,'Paid'),
(84,64,'2024-01-24','UPI',2599,'Pending'),
(85,65,'2024-01-25','Card',499,'Paid'),
(86,66,'2024-01-26','Cash',799,'Paid'),
(87,67,'2024-01-27','UPI',899,'Pending'),
(88,68,'2024-01-28','Card',3499,'Paid'),
(89,69,'2024-01-29','UPI',4999,'Paid');

INSERT INTO Sellers (seller_id,seller_name,phone,email,city) VALUES
(20,'TechWorld','900110001','tech@flipkart.com','Delhi'),
(19,'FashionHub','900110002','fashion@flipkart.com','Mumbai'),
(18,'HomeStyle','900110003','home@flipkart.com','Bangalore'),
(17,'BookHouse','900110004','book@flipkart.com','Kolkata'),
(16,'ApplianceMart','900110005','appliance@flipkart.com','Delhi'),
(15,'BeautyStore','900110006','beauty@flipkart.com','Chennai'),
(14,'ToyTown','900110007','toys@flipkart.com','Pune'),
(13,'WatchWorld','900110008','watch@flipkart.com','Mumbai'),
(12,'KitchenKing','900110009','kitchen@flipkart.com','Delhi'),
(11,'SportsGear','900110010','sports@flipkart.com','Hyderabad'),
(10,'HealthPlus','900110011','health@flipkart.com','Delhi'),
(9,'MobileWorld','900110012','mobile@flipkart.com','Delhi'),
(8,'StyleCorner','900110013','style@flipkart.com','Chennai'),
(7,'FoodMart','900110014','food@flipkart.com','Bangalore'),
(6,'GameZone','900110015','game@flipkart.com','Mumbai'),
(5,'EliteDecor','900110016','decor@flipkart.com','Kolkata'),
(4,'ElectroMart','900110017','electro@flipkart.com','Pune'),
(3,'SmartTech','900110018','smart@flipkart.com','Delhi'),
(2,'LensKartPartner','900110019','lens@customerscustomersdeliverypaymentsflipkart.com','Hyderabad'),
(1,'BookHeaven','900110020','heaven@flipkart.com','Mumbai');


INSERT INTO Products (product_id,product_name,category,brand,price,seller_id) VALUES
(10,'iPhone 14','Mobiles','Apple',79999,1),
(9,'Samsung Galaxy','Mobiles','Samsung',72999,1),
(8,'HP Laptop','Electronics','HP',59999,17),
(7,'Washing Machine','Appliances','LG',24999,5),
(6,'Nike Shoes','Fashion','Nike',4999,2),
(5,'Titan Watch','Accessories','Titan',6999,8),
(4,'Mixer Grinder','Appliances','Philips',3499,9),
(3,'Teddy Bear','Toys','Funskool',999,7),
(2,'Protein Powder','Health','MuscleBlaze',2999,11),
(1,'Dell Laptop','Electronics','Dell',61999,17),
(20,'Air Conditioner','Appliances','Voltas',39999,5),
(19,'PS5 Console','Gaming','Sony',54999,15),
(18,'Kurti Set','Fashion','Biba',2499,13),
(17,'Wall Clock','Home Decor','Ajanta',1499,16),
(16,'Cooker','Kitchen','Prestige',2599,9),
(15,'Book - Atomic Habits','Books','Penguin',499,4),
(14,'Face Cream','Beauty','Lakme',799,6),
(13,'Football','Sports','Nivia',899,10),
(12,'Rice Cooker','Appliances','Panasonic',3499,9),
(11,'Bluetooth Speaker','Electronics','JBL',4999,18);

INSERT INTO Delivery (delivery_id,order_id,delivery_date,delivery_status,city) VALUES
(90,50,'2024-01-12','Delivered','Delhi'),
(91,51,'2024-01-13','Delivered','Mumbai'),
(92,52,NULL,'Pending','Kolkata'),
(93,53,'2024-01-14','Delivered','Chennai'),
(94,54,'2024-01-16','Shipped','Pune'),
(95,55,'2024-01-17','Delivered','Delhi'),
(96,56,NULL,'Cancelled','Hyderabad'),
(97,57,'2024-01-19','Delivered','Bangalore'),
(98,58,'2024-01-20','Delivered','Delhi'),
(99,59,NULL,'Pending','Mumbai'),
(100,60,'2024-01-21','Delivered','Pune'),
(111,61,'2024-01-22','Delivered','Kolkata'),
(112,62,'2024-01-23','Delivered','Delhi'),
(113,63,'2024-01-25','Delivered','Chennai'),
(114,64,NULL,'Pending','Delhi'),
(115,65,'2024-01-26','Delivered','Hyderabad'),
(116,66,'2024-01-27','Delivered','Delhi'),
(117,67,'2024-01-28','Delivered','Bangalore'),
(118,68,NULL,'Pending','Kolkata'),
(119,69,'2024-01-29','Delivered','Mumbai');

INSERT INTO Order_Details (order_detail_id,order_id, product_id, quantity, subtotal) VALUES
(120,50, 10, 1, 79999),      
(121,51, 9, 2, 49998),      
(122,52, 8, 1, 4999),       
(123,53, 7, 1, 59999),      
(124,54, 6, 1, 72999),      
(125,55, 5, 1, 6999),       
(126,56, 4, 2, 6998),       
(127,57, 3, 1, 999),       
(128,58, 2, 1, 2999),       
(129,59, 1, 2, 123998),   
(130,60, 20, 1, 39999),    
(131,61, 19, 1, 54999),    
(132,62, 18, 1, 2499),     
(133,63, 17, 1, 1499),     
(134,64, 16, 1, 2599),     
(135,65, 15, 1, 499),     
(136,66, 14, 1, 799),      
(137,67, 13, 1, 899),      
(138,68, 12, 1, 3499),     
(139,69, 11, 1, 4999);    

drop table payments;
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(30),
    amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Payments (payment_id,order_id,payment_date,payment_method,amount,status) VALUES
(70,50,'2024-01-10','Card',79999,'Paid'),
(71,51,'2024-01-11','UPI',72999,'Paid'),
(72,52,'2024-01-12','Card',59999,'Pending'),
(73,53,'2024-01-13','UPI',24999,'Paid'),
(74,54,'2024-01-14','Card',4999,'Paid'),
(75,55,'2024-01-15','Cash',6999,'Paid'),
(76,56,'2024-01-16','UPI',3499,'Refunded'),
(77,57,'2024-01-17','Card',999,'Paid'),
(78,58,'2024-01-18','UPI',2999,'Paid'),
(79,59,'2024-01-19','Card',61999,'Paid'),
(80,60,'2024-01-20','UPI',39999,'Paid'),
(81,61,'2024-01-21','Card',54999,'Paid'),
(82,62,'2024-01-22','UPI',2499,'Paid'),
(83,63,'2024-01-23','Cash',1499,'Paid'),
(84,64,'2024-01-24','UPI',2599,'Pending'),
(85,65,'2024-01-25','Card',499,'Paid'),
(86,66,'2024-01-26','Cash',799,'Paid'),
(87,67,'2024-01-27','UPI',899,'Pending'),
(88,68,'2024-01-28','Card',3499,'Paid'),
(89,69,'2024-01-29','UPI',4999,'Paid');

-- waqtd the total number of customers from each city
select city, count(customer_id) as total_customers
from customers
group by city;

-- waqtd the average price of products in each category
select category, avg(price) as average_price
from products
group by category;

alter table order_details
rename  to OrderDetails;

-- WAQTD the total number of products sold for each category
select p.category, sum(od.quantity) as total_sold
from orderdetails od
join products p on od.product_id = p.product_id
group by p.category;

-- WAQTD the number of orders made by each customer
select c.first_name, count(o.order_id) as total_orders
from customers c
join Orders o ON c.customer_id= o.customer_id
group by c.first_name;

-- WAQTD the total revenue collected from all payments
select sum(amount) as total_revenue
from payments
where status= 'Paid';

-- WAQTD how many times each payment method was used.
select payment_method, count(payment_id) as method_used
from payments 
group by payment_method;

-- WAQTD how many products each seller sells.
select s.seller_name, count(p.product_id) as total_products
from sellers s
left join products p on s.seller_id=p.seller_id
group by s.seller_name;

-- waqtd total quantity sold of each product.
select p.product_name, sum(od.quantity) as total_quantity
from products p 
join orderdetails od on p.product_id = od.product_id
group by p.product_name;

-- WAQTD the total number of orders based on status.
select status, count(order_id) as total_orders
from orders
group by status;

-- WAQTD city-wise number of successful deliveries.
select city, count(delivery_id) as successful_deliveries
from Delivery
where delivery_status = 'Delivered'
group by city;

-- WAQTD customers who have pending payments.
select distinct c.first_name, p.status
from customers c
join orders o on c.customer_id =o.customer_id
join payments p on o.order_id = p.order_id
where p.status = 'pending';

-- WAQTD the highest product price in each category.
select category, max(price) as highest_price
from products 
group by category;

-- WAQTD the average payment amount for each payment method.
select payment_method, avg(amount) as average_amount
from payments
group by payment_method;

-- WAQTD the total orders handled by each delivery city.
select city, count(order_id) as total_deliveries
from Delivery
GROUP BY city;

-- WAQTD customers and how much they have spent in total. 
select c.first_name, sum(p.amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
join payments p on o.order_id = p.order_id
group by c.first_name;

-- WAQTD all products that costs more than 10000.
select product_name, price
from products
where price >10000;

-- WAQTD all orders with customer name and payment method
SELECT O.order_id, C.first_name, P.payment_method
FROM Orders O
JOIN Customers C ON O.customer_id = C.customer_id
JOIN Payments P ON O.order_id = P.order_id;

-- WAQTD each seller with their average product price
SELECT S.seller_name, AVG(P.price) AS avg_price
FROM Sellers S
JOIN Products P ON S.seller_id = P.seller_id
GROUP BY S.seller_name;

-- WAQTD the total payment recieved from each city.
SELECT d.city, SUM(p.amount) AS total_payment
FROM Delivery d
JOIN Payments p ON d.order_id = p.order_id
GROUP BY d.city;

-- WAQTD the most expensive product
SELECT product_name, price
from products
order by price desc
limit 1;

-- waqtd all customers who live in Mumbai
SELECT first_name, last_name, city
FROM Customers
WHERE city = 'Mumbai';

-- WAQTD how many sellers are from Delhi
SELECT COUNT(*) AS sellers_from_delhi
FROM Sellers
WHERE city = 'Delhi';
 
 -- WAQTD all orders which are not yet delivered
 SELECT *
FROM Orders
WHERE status != 'Delivered';

-- waqtd products that cost more than the average price
SELECT product_name, price
FROM Products
WHERE price > (SELECT AVG(price) 
                FROM Products);
                
-- WAQTD customers who live in the same city as any seller
SELECT first_name, city
FROM Customers
WHERE city IN (SELECT city 
               FROM Sellers);
               
-- List products that have been ordered by customers
SELECT product_name
FROM Products
WHERE product_id IN (SELECT product_id FROM OrderDetails);

-- waqtd customers who live in cities where there are no sellers
SELECT first_name, city
FROM Customers
WHERE city NOT IN (SELECT city FROM Sellers);

SELECT seller_name
FROM Sellers
WHERE seller_id IN (
  SELECT seller_id
  FROM Products
  WHERE brand = 'Apple'
);

SELECT seller_name
FROM Sellers
WHERE city IN (SELECT city FROM Customers);


