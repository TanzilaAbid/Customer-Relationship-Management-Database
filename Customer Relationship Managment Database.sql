CREATE DATABASE CRM_DB;
USE CRM_DB;
CREATE TABLE Customers (
    customer_id int PRIMARY KEY,
    customer_name VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(50),
    address VARCHAR(100)
);
CREATE TABLE Products (
    product_id int PRIMARY KEY,
    product_name VARCHAR(50),
    price float(10,2)
);
CREATE TABLE Orders (
    order_id int PRIMARY KEY,
    customer_id int,
    product_id int,
    order_date DATE,
    quantity int,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
CREATE TABLE Payments (
    payment_id int PRIMARY KEY,
    order_id int,
    payment_date DATE,
    amount float(10,2),
    payment_method VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
INSERT INTO Customers (customer_id, customer_name, phone, email, address) VALUES
(1, 'Ali Khan', '0300-1112223', 'ali@gmail.com', 'DHA Phase 5, Lahore'),
(2, 'Sara Ahmed', '0321-4445556', 'sara@email.com', 'Gulshan-e-Iqbal, Karachi'),
(3, 'Usman Sheikh', '0333-7778889', 'usman@email.com', 'F-10, Islamabad'),
(4, 'Zainab Bibi', '0345-9990001', 'zainab@email.com', 'Model Town, Gujranwala'),
(5, 'Hamza Malik', '0312-3334442', 'hamza@email.com', 'Samanabad, Faisalabad');
INSERT INTO Products (product_id, product_name, price) VALUES
(101, 'Laptop', 85000.00),
(102, 'Wireless Mouse', 2500.00),
(103, 'Mechanical Keyboard', 5500.00),
(104, 'Gaming Monitor', 45000.00),
(105, 'USB Drive 64GB', 1200.00);
INSERT INTO Orders (order_id, customer_id, product_id, order_date, quantity) VALUES
(501, 1, 101, '2023-11-01', 1),
(502, 2, 102, '2023-11-02', 2),
(503, 3, 104, '2023-11-03', 1),
(504, 4, 105, '2023-11-04', 5),
(505, 5, 103, '2023-11-05', 1);
INSERT INTO Payments (payment_id, order_id, payment_date, amount, payment_method) VALUES
(901, 501, '2023-11-01', 85000.00, 'Bank Transfer'),
(902, 502, '2023-11-02', 5000.00, 'Cash'),
(903, 503, '2023-11-04', 45000.00, 'Credit Card'),
(904, 504, '2023-11-05', 6000.00, 'EasyPaisa'),
(905, 505, '2023-11-06', 5500.00, 'JazzCash');

SELECT c.customer_name, o.order_id, o.order_date
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;
SELECT c.customer_name, SUM(p.amount) AS Total_Paid
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id
GROUP BY c.customer_name;

SELECT 
    O.order_id, 
    C.customer_name, 
    P.product_name, 
    O.quantity, 
    Pay.amount AS Paid_Amount,
    Pay.payment_method
FROM Orders O
JOIN Customers C ON O.customer_id = C.customer_id
JOIN Products P ON O.product_id = P.product_id
JOIN Payments Pay ON O.order_id = Pay.order_id;

drop database CRM_DB;