-- 1. Create Database
CREATE DATABASE IF NOT EXISTS marketplace;

-- 2. Create Tables & Constraints

-- Tabel users
CREATE TABLE marketplace.users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL
);

-- Tabel product_categories
CREATE TABLE marketplace.product_categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL
);

-- Tabel products
CREATE TABLE marketplace.products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    price DECIMAL(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES product_categories(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Tabel purchases
CREATE TABLE marketplace.purchases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total DECIMAL(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL,
    CONSTRAINT fk_purchases_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Tabel purchase_items
CREATE TABLE marketplace.purchase_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    purchase_id INT NOT NULL,
    product_id INT NOT NULL,
    qty INT NOT NULL,
    total DECIMAL(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL,
    CONSTRAINT fk_purchase_items_purchase
        FOREIGN KEY (purchase_id) REFERENCES purchases(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_purchase_items_product
        FOREIGN KEY (product_id) REFERENCES products(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 3. Insert Sample Data

-- Insert ke users
INSERT INTO marketplace.users (name, email) VALUES
('Budi Santoso', 'budi.santoso@example.com'),
('Siti Aminah', 'siti.aminah@example.com'),
('Andi Wijaya', 'andi.wijaya@example.com'),
('Dewi Lestari', 'dewi.lestari@example.com'),
('Rizky Pratama', 'rizky.pratama@example.com'),
('Nadia Kusuma', 'nadia.kusuma@example.com'),
('Fajar Ramadhan', 'fajar.ramadhan@example.com');

-- Insert ke product_categories
INSERT INTO marketplace.product_categories (category_name) VALUES
('Elektronik'),
('Pakaian'),
('Peralatan Rumah Tangga'),
('Kesehatan & Kecantikan'),
('Olahraga & Hobi'),
('Buku & Alat Tulis');

-- Insert ke products
INSERT INTO marketplace.products (category_id, product_name, stock, price) VALUES
(1, 'Laptop ASUS Vivobook 14', 12, 8500000.00),
(1, 'Mouse Wireless Logitech M331', 45, 185000.00),
(1, 'Mechanical Keyboard Keychron K2', 20, 1250000.00),
(2, 'Kaos Polos Katun Combed 30s', 120, 75000.00),
(2, 'Hoodie Fleece Oversize', 50, 195000.00),
(2, 'Celana Chino Slim Fit', 65, 220000.00),
(3, 'Blender Philips HR2221', 25, 480000.00),
(3, 'Rice Cooker Digital Yong Ma', 0, 650000.00),
(3, 'Setrika Uap Philips', 0, 320000.00),
(4, 'Facial Wash Cetaphil 500ml', 40, 265000.00),
(4, 'Sunscreen SPF 50 PA++++', 80, 95000.00),
(4, 'Serum Vitamin C 20ml', 55, 135000.00),
(5, 'Matras Yoga Anti Slip', 30, 175000.00),
(5, 'Tumbler Insulated 750ml', 70, 145000.00),
(5, 'Raket Badminton Yonex', 15, 790000.00),
(1, 'Webcam Full HD 1080p Logitech C920', 25, 1150000.00),
(3, 'Air Fryer Digital Philips 4.1L', 16, 1390000.00);

-- Insert ke purchases
INSERT INTO marketplace.purchases (user_id, total) VALUES
(1, 8685000.00),  
(2, 470000.00),   
(3, 1435000.00),  
(4, 390000.00),   
(1, 650000.00),   
(6, 515000.00),   
(2, 790000.00),   
(1, 440000.00),   
(2, 320000.00),   
(3, 405000.00),   
(4, 8685000.00),  
(3, 290000.00),   
(6, 1615000.00),  
(4, 270000.00),   
(1, 350000.00),   
(2, 1250000.00),  
(3, 555000.00),   
(4, 480000.00),   
(1, 370000.00),   
(6, 935000.00);   

-- Insert ke purchase_items
INSERT INTO marketplace.purchase_items (purchase_id, product_id, qty, total) VALUES
(1, 1, 1, 8500000.00), 
(1, 2, 1, 185000.00),  
(2, 10, 1, 265000.00), 
(2, 11, 1, 95000.00),  
(2, 4, 1, 75000.00),   
(2, 14, 1, 145000.00), 
(3, 3, 1, 1250000.00), 
(3, 2, 1, 185000.00),  
(4, 5, 2, 390000.00),  
(5, 8, 1, 650000.00),  
(6, 10, 1, 265000.00), 
(6, 12, 1, 135000.00), 
(7, 15, 1, 790000.00), 
(8, 6, 2, 440000.00),  
(9, 9, 1, 320000.00),  
(10, 12, 3, 405000.00),
(11, 1, 1, 8500000.00),
(11, 2, 1, 185000.00), 
(12, 14, 2, 290000.00),
(13, 3, 1, 1250000.00),
(13, 9, 1, 320000.00), 
(14, 12, 2, 270000.00),
(15, 13, 2, 350000.00),
(16, 3, 1, 1250000.00),
(17, 2, 3, 555000.00), 
(18, 7, 1, 480000.00), 
(19, 2, 2, 370000.00), 
(20, 15, 1, 790000.00),
(20, 14, 1, 145000.00),
(2, 11, 1, 95000.00);  

-- 4. Case Study Marketplace Digital Product
-- i. SQL Fundamental

-- Tampilkan seluruh product dari table
SELECT * FROM marketplace.products; 

-- Tampilkan nama dan harga produk saja
SELECT product_name, price FROM marketplace.products;

-- Tampilkan produk dengan harga antara 50.000 sampai dengan 200.000
SELECT * FROM marketplace.products
WHERE price BETWEEN 50000 AND 200000;

-- Tampilkan produk yang memiliki stok 0 ATAU harga di atas 500.000
SELECT * FROM marketplace.products
WHERE (stock = 0) OR (price > 500000);

-- Tampilkan 5 produk dengan harga tertinggi
SELECT * FROM marketplace.products
ORDER BY price DESC
LIMIT 5;

-- ii. Aggregate and Conditional Logic

-- Hitung total users yang terdaftar
SELECT count(*) FROM marketplace.users;

-- Hitung total produk yang tersedia
SELECT count(*) FROM marketplace.products;

-- Hitung jumlah produk per kategori
SELECT category_name, count(p.id) AS products_total FROM marketplace.product_categories pc 
JOIN products p 
ON pc.id = p.category_id 
GROUP BY pc.id
ORDER BY count(p.id) DESC;

-- Tampilkan kategori yang memiliki lebih dari 3 produk
SELECT category_name, count(p.id) AS products_total FROM marketplace.product_categories pc 
JOIN products p 
ON pc.id = p.category_id 
GROUP BY pc.id
HAVING COUNT(p.id) > 3
ORDER BY count(p.id) DESC;

-- iii. Join statements

-- tampilkan daftar produk beserta kategorinya
SELECT p.id AS product_id, product_name, pc.id AS category_id, category_name, stock, price
FROM products p 
JOIN product_categories pc 
ON p.category_id = pc.id;

-- tampilkan semua kategori produk walaupun belum memiliki produk
SELECT category_name, count(p.id) AS products_total FROM marketplace.product_categories pc 
LEFT JOIN products p 
ON pc.id = p.category_id 
GROUP BY pc.id
ORDER BY count(p.id) DESC;

-- tampilkan semua users walaupun belum pernah membeli produk
SELECT u.id AS user_id, u.name, count(p.id) AS purchases_total FROM marketplace.users u 
LEFT JOIN purchases p 
ON u.id = p.user_id
GROUP BY u.id, u.name
ORDER BY count(p.id) DESC;

-- tampilkan daftar transaksi beserta nama buyer
SELECT p.id AS purchase_id, u.name as buyer_name, product_id, qty, p.total FROM marketplace.purchases p
JOIN users u 
ON u.id = p.user_id
JOIN purchase_items pi
ON pi.purchase_id = p.id;

-- tampilkan daftar produk beserta nama user yang mengupload produk tersebut
SELECT p.id AS purchase_id, u.name as buyer_name, product_id, product_name, qty, p.total FROM marketplace.purchases p
JOIN users u 
ON u.id = p.user_id
JOIN purchase_items pi
ON pi.purchase_id = p.id
JOIN products pr
ON pr.id = pi.product_id;