CREATE DATABASE BTTH;
USE BTTH;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0912345678', 'Hanoi', 'VIP'),
('Tran Thi B', '0987654321', 'HCM', 'VIP'),
('Le Van C', '0123456789', 'Da Nang', 'Normal'),
('Pham Minh D', '0222333444', 'Can Tho', 'Normal'),
('Hoang An E', '0555666777', 'Hai Phong', 'Normal'),
('Do Chi F', '0888999000', 'Hue', 'Normal'), -- Khách chưa mua hàng
('Bui Thu G', '0444555666', 'Vinh', 'Normal');  -- Khách chưa mua hàng

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua Tuoi', 'Dairy', 20000, 50),
('Sua Chua', 'Dairy', 5000, 100),
('Banh Mi', 'Bakery', 15000, 30),
('Banh Bong Lan', 'Bakery', 45000, 20),
('Keo Deo', 'Snack', 10000, 15),
('Kho Bo', 'Snack', 50000, 10),
('Nuoc Suoi', 'Drink', 5000, 0), 
('Coca Cola', 'Drink', 10000, 40),
('Pepsi', 'Drink', 10000, 35),
('Sting', 'Drink', 12000, 25);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-20', 'completed'),
(2, '2026-04-21', 'completed'),
(3, '2026-04-22', 'cancelled'), 
(4, '2026-04-23', 'completed'),
(5, '2026-04-24', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000), 
(1, 2, 5, 25000), 
(1, 3, 1, 15000), 
(2, 4, 1, 45000), 
(2, 5, 2, 20000),                
(3, 6, 1, 50000), 
(4, 8, 2, 20000), 
(4, 9, 3, 30000), 
(4, 10, 1, 12000),
(5, 1, 1, 20000), 
(5, 4, 1, 45000), 
(5, 6, 1, 50000);

-- Cập nhật stock sản phẩm
UPDATE products
SET stock = stock - 5
WHERE id = 1;

-- Lấy sản phẩm 'nước giải khát' giá 10000-50000, còn hàng
SELECT * FROM products 
WHERE category = 'Drink' 
  AND price BETWEEN 10000 AND 50000 
  AND stock > 0;
  
-- Khác hàng họ 'Nguyễn' hoặc ở 'Hà nội'
SELECT * FROM customers 
WHERE full_name LIKE 'Nguyen%' 
   OR address = 'Hanoi';
   
-- Danh sách tổng quan Đơn hàng( Ngày mới nhất lên đầu)   
SELECT 
    o.id AS 'Mã Đơn', 
    o.order_date AS 'Ngày Mua', 
    o.status AS 'Trạng thái', 
    c.full_name AS 'Tên Khách Hàng'
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- Biên lai chi tiết hóa đơn
SELECT 
    c.full_name AS 'Tên khách hàng', 
    o.order_date AS 'Ngày mua', 
    p.product_name AS 'Tên sản phẩm', 
    od.quantity AS 'Số lượng', 
    p.price AS 'Đơn giá'
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.id 
JOIN products p ON od.product_id = p.id;


-- Khách hàng chưa từng mua bất cứ đơn hàng nào
SELECT c.id, c.full_name, c.phone, c.address
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;
  
