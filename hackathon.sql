-- PHẦN 1:
CREATE DATABASE hackathon;
USE hackathon;

-- Bảng category:
CREATE TABLE categories(
	category_id VARCHAR(10) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    descriptions TEXT
);

-- Bảng product:
CREATE TABLE products(
	product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL UNIQUE,
    price DECIMAL(10,2) NOT NULL,
    statuss VARCHAR(50) NOT NULL DEFAULT 'Available', 
    category_id VARCHAR(10),
    FOREIGN KEY(category_id) REFERENCES categories(category_id)
);

-- Bảng orders:
CREATE TABLE orders(
	order_id INT PRIMARY KEY,
    order_date DATETIME NOT NULL,
    total_amount DECIMAL(15, 2) NOT NULL,
    customer_name VARCHAR(100)
);

-- Bảng order_detail:
CREATE TABLE order_detail(
	detail_id INT PRIMARY KEY,
	order_id INT,
    product_id VARCHAR(10),
    quantity INT NOT NULL,
    subtotal DECIMAL(12, 2),
    FOREIGN KEY(order_id) REFERENCES orders(order_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- Thêm dữ liệu bảng category:
INSERT INTO categories
VALUES  ('C01', 'Coffee', 'All types of coffee beans and brews'),
		('C02', 'Tea & Fruit', 'Fresh fruit juices and tea'),
        ('C03', 'Bakery', 'Cakes and  pastries');
        
-- Thêm dữ liệu bảng product:
INSERT INTO products
VALUES  ('P001', 'Espresso', 35000, DEFAULT, 'C01'),
		('P002', 'Matcha Latte', 45000, DEFAULT, 'C02'),
        ('P003', 'Tiramisu', 55000, DEFAULT, 'C03'),
		('P004', 'Cold Brew', 50000, 'Out of Stock', 'C01'),
        ('P005', 'Croissant', 30000, DEFAULT, 'C03');
 
 -- Thêm dữ liệu bảng orders:
INSERT INTO orders
VALUES  (1, '2025-01-01 08:30:00', 80000, 'Mr.An'),
		(2, '2025-01-01 09:15:00', 45000, 'Mr.Hoa'),
        (3, '2025-01-02 14:00:00', 140000, 'Mr.Binh'),
		(4, '2025-01-03 10:00:00', 35000, 'Anontmous'),
        (5, '2025-01-03 11:20:00', 90000, 'Ms.Lan');

-- Thêm dữ liệu bảng order_detail:
INSERT INTO order_detail
VALUES  (1, 1, 'P001', 1, 35000),
		(2, 1, 'P004', 1, 50000),
        (3, 3, 'P002', 3, 135000),
		(4, 3, 'P001', 2, 70000),
        (5, 5, 'P003', 2, 110000);

-- Câu 3:
UPDATE products SET statuss = 'Available'
WHERE product_id = 'P004';

-- Câu 4:
UPDATE products as p SET price = price + (price * 10 / 100)
WHERE category_id = 'C03';

-- Câu 5:
DELETE FROM order_detail
WHERE quantity = 0 OR subtotal < 50000;

-- Phần 2:
-- Câu 6:
SELECT product_id, product_name, price
FROM products
WHERE price > 40000 AND statuss = 'Available';

-- Câu 7:
SELECT order_id, order_date, customer_name 
FROM orders
WHERE customer_name LIKE 'M%';

-- Câu 8:
SELECT product_name, price 
FROM products
ORDER BY price DESC;

-- Câu 9:
SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 3;

-- Câu 10:
SELECT * 
FROM products
OFFSET 3;

