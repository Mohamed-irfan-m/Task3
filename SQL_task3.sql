CREATE TABLE producttable (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price FLOAT,
    stock INT,
    created_at DATE
);
INSERT INTO producttable (product_name, category, price, stock, created_at)
VALUES
	('Wireless Mouse', 'Electronics', 25.99, 150, '2024-01-10'),
    ('Laptop Backpack', 'Accessories', 45.00, 80, '2024-03-05'),
    ('USB-C Hub', 'Electronics', 35.50, 120, '2023-11-20'),
    ('Water Bottle', 'Outdoors', 15.00, 200, '2024-06-12'),
    ('Noise Cancelling Headphones', 'Electronics', 99.99, 60, '2024-02-28');

SELECT * FROM producttable; 

SELECT product_name, price FROM producttable; 

SELECT * FROM producttable 
WHERE category = 'Electronics';

SELECT * FROM producttable
WHERE price BETWEEN 20 AND 50;

SELECT * FROM producttable
WHERE stock < 100;

SELECT * FROM producttable 
WHERE product_name LIKE '%Laptop%';

SELECT * FROM producttable
ORDER BY price DESC;

SELECT * FROM producttable 
ORDER BY created_at DESC
LIMIT 3;

SELECT * FROM producttable 
WHERE category = 'Electronics' AND stock > 100
ORDER BY price ASC;
