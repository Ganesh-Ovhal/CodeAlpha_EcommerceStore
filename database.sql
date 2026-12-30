CREATE DATABASE IF NOT EXISTS codealpha_ecommerce;
USE codealpha_ecommerce;

-- 1. Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    image_url VARCHAR(255),
    stock INT DEFAULT 10
);

-- 3. Orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'Processing',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 4. Order Items table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Add 4 Sample Products
INSERT INTO products (name, description, price, image_url, stock) VALUES
('Wireless Headphones', 'Noise-cancelling over-ear Bluetooth headphones with 30h battery life.', 2499.00, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500', 25),
('Mechanical Keyboard', 'RGB backlit mechanical keyboard with tactile blue switches.', 1899.00, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=500', 15),
('Smart Watch', 'Fitness tracker with heart rate monitor, sleep tracking, and GPS.', 3299.00, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500', 20),
('Laptop Backpack', 'Water-resistant 15.6-inch laptop backpack with USB charging port.', 1199.00, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500', 40);