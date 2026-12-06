create database sales_management;

use sales_management;

create table productlines(
ProductLineID int auto_increment primary key,
ProductCategory varchar(50)
);

create table products(
ProductID int auto_increment primary key,
ProductLineID int,
ProductName varchar(50),
ProductCategory varchar(50),
foreign key(productlineid) references productlines(productlineid)
);

create table customers(
CustomerID int primary key,
CustomerName varchar(20),
CustomerMobileno varchar(10)
);

create table orders(
OrderID int auto_increment primary key,
ProductLineID int,
PRoductID int,
Orderdate date,
foreign key(productlineid) references productlines(productlineid),
foreign key(productid) references products(productid)
);



create table orderdetails(

Orderid int,
productLineID int,
productID int,
productname varchar(50),
CustomerID int,
Customername varchar(20),
foreign key(orderid) references orders(orderid),
foreign key (ProductLineID) references productlines(productlineID),
foreign key(productID) references products(productID),
foreign key(customerID) references customers(customerID)
);


create table payments(

OrderID int,
Amount int,
Payment_method varchar(10)

);


create table employees(
EmployeeID int auto_increment primary key,
EmployeeName varchar(20),
Employee_location varchar(20)
);

create table offices(
office_Location varchar(50) primary key,
City varchar(15),
Country varchar(15)
);

insert into productlines(productlineID, productcategory)
values
(1, 'Electronics'),(2, 'Furniture'),(3, 'Clothing'),(4, 'Books'),(5, 'Sports'),(6, 'Groceries'),(7, 'Toys'),
(8, 'Beauty'),(9, 'Appliances'),(10, 'Stationery');

insert into products(productID, productLineID, Productname, productCategory)
values
(101, 1, 'Laptop', 'Electronics'),(102, 2, 'Office Chair', 'Furniture'),(103, 3, 'T-Shirt', 'Clothing'),
(104, 4, 'SQL Basics', 'Books'),(105, 5, 'Football', 'Sports'),(106, 6, 'Rice Bag', 'Groceries'),
(107, 7, 'Toy Car', 'Toys'),(108, 8, 'Face Cream', 'Beauty'),(109, 9, 'Mixer', 'Appliances'),
(110, 10, 'Notebook', 'Stationery'),(111, 2, 'Wooden Bed', 'Furniture'),(112, 5, 'VolleyBall', 'Sports'),
(113, 10, 'Pencil', 'Stationery'),(114, 3, 'Jeans', 'Clothing'),(115, 6, 'Garam Masala', 'Groceries');

insert into customers(CustomerID,CustomerName,CustomerMobileNo)
values
(3441, 'Arun', '9876543210'),(3442, 'Priya', '9876543211'),(3443, 'Rahul', '9876543212'),
(3444, 'Anita', '9876543213'),(3445, 'Kiran', '9876543214'),(3446, 'Meena', '9876543215'),
(3447, 'Ravi', '9876543216'),(3448, 'Divya', '9876543217'),(3449, 'Kumar', '9876543218'),
(3450, 'Neha', '9876543219');

INSERT INTO orders (OrderID, ProductLineID, ProductID, Orderdate)
VALUES 
(1, 1, 101, '2026-01-10'),(2, 2, 102, '2026-01-11'),(3, 3, 103, '2026-01-12'),(4, 4, 104, '2026-01-13'),
(5, 5, 105, '2026-01-14'),(6, 6, 106, '2026-01-15'),(7, 7, 107, '2026-01-16'),(8, 8, 108, '2026-01-17'),
(9, 9, 109, '2026-01-18'),(10, 10, 110, '2026-01-19');

INSERT INTO orderdetails
    (Orderid, productLineID, productID, productname, CustomerID, Customername)
VALUES
(1, 1, 101, 'Laptop', 3441, 'Arun'),(2, 2, 102, 'Office Chair', 3442, 'Priya'),
(3, 3, 103, 'T-Shirt', 3443, 'Rahul'),(4, 4, 104, 'SQL Basics', 3444, 'Anita'),
(5, 5, 105, 'Football', 3445, 'Kiran'),(6, 6, 106, 'Rice Bag', 3446, 'Meena'),
(7, 7, 107, 'Toy Car', 3447, 'Ravi'),(8, 8, 108, 'Face Cream', 3448, 'Divya'),
(9, 9, 109, 'Mixer', 3449, 'Kumar'),(10, 10, 110, 'Notebook', 3443, 'Neha'),
(11, 4, 101, 'Laptop', 3447, 'Ravi');

INSERT INTO payments (OrderID, Amount, Payment_method)
VALUES
(1, 55000, 'Card'),(2, 5000, 'UPI'),(3, 800, 'Cash'),(4, 600, 'Card'),(5, 1200, 'UPI'),
(6, 1500, 'Cash'),(7, 700, 'Card'),(8, 450, 'UPI'),(9, 3500, 'Card'),(10, 100, 'Cash'),
(11, 235, 'Card');

INSERT INTO employees (EmployeeID, EmployeeName, Employee_location)
VALUES
(1001, 'Asha', 'DLF'),(1002, 'Vijay', 'WTC'),(1003, 'Suresh', 'Manyata'),(1004, 'Lakshmi', 'Hitec'),(1005, 'Deepak', 'RMZ'),
(1006, 'John', 'Silicon valley'),(1007, 'Lina', 'One North'),(1008, 'Marie', 'Sophia Antipolis'),
(1009, 'Anil', 'TIDEL'),(1010, 'Sara', 'CyberCity'),(1011, 'Mark', 'DLF'),(1012, 'Franklin', 'WTC'),
(1013, 'Will', 'RMZ'),(1014, 'Jacks', 'One North'),(1015, 'Villiers', 'Hitec'),(1016, 'virat', 'WTC'),
(1017, 'Kohli', 'DLF'),(1018, 'MS Dhoni', 'Silicon Valley');

insert into offices(office_location,City,Country)
values
('DLF','Chennai','India'),('WTC','Chennai','India'),('Manyata','Bangalore','India'),('Hitec','Hyderabad','India'),('RMZ','Chennai','India'),
('Silicon valley','San Diego','USA'),('One North','Singapore','Singapore'),('Sophia Antipolis','Paris','France'),('TIDEL','Chennai','India'),
('Global Info city','Chennai','India'),('CyberCity','Delhi','India'),('Seattle Tech','Manhattan','USA'),
('PSG Tech park','Paris','France'),('Cornell Tech','Manhattan','USA'),('HSR','Bangalore','India')
;

##################################################################################################################################################

select * from orders;
select * from products;
select * from customers;
select * from orderdetails;

select payment_method,
count(*) as payment_count,
sum(amount) as total_amount

from payments

group by payment_method
order by total_amount desc;

 SELECT employee_location,
 COUNT(*) AS employee_count
  FROM employees
  
  group by employee_location;
  
select * from offices;
select * from offices where country='France';
select * from offices where country in ('USA','France') ;

# sort by asc order
select * from offices
order by office_location asc;

# select distinct city in asc order
select distinct city from offices
order by city asc;

select country,
count(country) as country_count
from offices

group by country
order by country_count desc;




##################################################################################################################################################
# aggregate functions

select count(*) as total_offices
from offices;

select sum(amount) as total_amount from payments;

select avg(amount) as avg_amount from payments;

select min(amount) as cheap, max(amount) as costly from payments;


select count(*) as total_ind_offices from offices
where country = 'India';


select payment_method ,max(amount) as maximum_paid, min(amount) as minimum_paid, sum(amount) as total_amount from payments
group by payment_method
order by total_amount desc
;

select city, country,
count(*) as total_count
from offices

group by city,country
order by total_count desc;


SELECT city, country, COUNT(*) AS total_count
FROM offices
GROUP BY city, country
having COUNT(*) > 1;

SELECT city, country, COUNT(*) AS total_offices
FROM offices
WHERE country = 'India'
GROUP BY city, country;

# find total employees in each office

select employee_location, count(*) as total_emp_count from employees
group by employee_location
order by total_emp_count desc;


select country from offices
where office_location in (select count(*) as total_emp_count from employees

);

select payment_method,
count(*) as payment_count,
sum(amount) as total_amount
from payments

group by payment_method
order by total_amount desc;



# second highest payment
select orderId, payment_method, amount from payments
where amount = (
select max(amount) 
from payments
where amount < (
select max(amount) 
from payments)
);


###########################################################################################################################################
# Joins & Grouping

# Count employees based on countries - Inner join
select offices.country, count(employees.employeeID) as employee_count from offices
left join employees 
on offices.office_location = employees.employee_location
group by offices.country
order by employee_count desc;

# List all matching employees with location & country - Inner join
SELECT employees.EmployeeName, offices.office_Location, offices.Country
FROM offices
INNER JOIN employees
    ON employees.Employee_location = offices.office_Location
order by offices.country;

# List the customer Id, name, mobilenumber and name based - Inner join
select customers.customerID, orderdetails.Customername, customers.customermobileno, orderdetails.productname
from customers
inner join orderdetails
on orderdetails.customername = customers.customername
order by customers.customerID
;
