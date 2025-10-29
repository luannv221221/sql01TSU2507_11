create database ss7_bai5;
use ss7_bai5;

CREATE TABLE customers (
    customerID INT PRIMARY KEY AUTO_INCREMENT,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    email VARCHAR(100)
);

-- Tạo bảng products
CREATE TABLE products (
    productID INT PRIMARY KEY AUTO_INCREMENT,
    productName VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- Tạo bảng orders
CREATE TABLE orders (
    orderID INT PRIMARY KEY AUTO_INCREMENT,
    customerID INT NOT NULL,
    orderDate DATE NOT NULL,
    totalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customerID) REFERENCES customers(customerID)
);

-- Tạo bảng orderitems
CREATE TABLE orderitems (
    orderItemID INT PRIMARY KEY AUTO_INCREMENT,
    orderID INT NOT NULL,
    productID INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (orderID) REFERENCES orders(orderID),
    FOREIGN KEY (productID) REFERENCES products(productID)
);

-- Tạo bảng sales
CREATE TABLE sales (
    saleID INT PRIMARY KEY AUTO_INCREMENT,
    orderID INT NOT NULL,
    saleDate DATE NOT NULL,
    saleAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (orderID) REFERENCES orders(orderID)
);

INSERT INTO customers(firstName,lastName,email) VALUES 
('Nguyen','A','a@gmail.com'),
('Nguyen','B','b@gmail.com'),
('Nguyen','C','c@gmail.com');

INSERT INTO products (productName,price) VALUES 
('SAN PHAM 1',100),
('SAN PHAM 2',200),
('SAN PHAM 3',300);
-- ONG A MUA HANG 
INSERT INTO orders(customerID,orderDate,totalAmount) VALUES 
(1,'2025-10-29',300);
INSERT INTO orderitems(orderID,productID,quantity,price) VALUES 
(1,3,1,300);

--- INDEXS TIM KIEM KHACH HANG THEO EMAIL 
CREATE UNIQUE INDEX idx_customers_email ON customers(email);

-- Tao view 
CREATE VIEW vw_customer_order_summary
AS
SELECT c.customerID, concat(c.firstName,c.lastName) AS customerName,
		COUNT(o.orderID) AS totalOrders,
        SUM(o.totalAmount) AS totalAmountSpent
FROM customers c 
JOIN orders o ON c.customerID = o.customerID
GROUP BY c.customerID,c.firstName,c.lastName;

SELECT * FROM vw_customer_order_summary WHERE totalAmountSpent > 500;