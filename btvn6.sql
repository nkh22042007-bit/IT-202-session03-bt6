DROP DATABASE IF EXISTS btvn6;
CREATE DATABASE btvn6;
USE btvn6;

CREATE TABLE products (
    productID VARCHAR(10) PRIMARY KEY,
    productName VARCHAR(100) NOT NULL,
    size CHAR(5) ,
    price DECIMAL(12, 2) NOT NULL
);

INSERT INTO products (productID, productName, size, price)
VALUES
('P01', 'Áo sơ mi trắng', NULL, 250000),
('P02', 'Quần Jean xanh', NULL, 450000),
('P03', 'Áo thun Basic',NULL, 150000),
('P04', 'Áo Hoodie đen', 'XXL', -350000),
('P05', 'Quần Short Kaki', 'M', -180000),
('P06', 'Áo Polo xanh navy', 'L', 220000),
('P07', 'Quần Tây công sở', 'XL', 400000),
('P08', 'Áo khoác Bomber', 'XXL', 550000),
('P09', 'Áo thun Oversize', 'M', 170000),
('P10', 'Quần Jogger nỉ', 'L', 280000);

DELETE FROM products
WHERE productID = 'P02';

DELETE FROM products
WHERE size IS NULL 
OR price < 0;

SELECT * FROM products;
