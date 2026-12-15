CREATE TABLE products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    size TEXT NOT NULL,
    price REAL NOT NULL,
    stock INTEGER NOT NULL
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    order_date TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products (name, category, size, price, stock) VALUES
('Classic Cotton T-Shirt', 'Tops', 'M', 19.99, 50),
('Oversized Street Hoodie', 'Hoodies', 'L', 45.00, 30),
('Slim Fit Denim Jeans', 'Pants', '32', 55.00, 25),
('Vintage Denim Jacket', 'Outerwear', 'M', 69.99, 15),
('Cargo Jogger Pants', 'Pants', 'L', 39.50, 40),
('Knitted Winter Sweater', 'Sweaters', 'M', 49.00, 20);

-- Query 1: Get all clothing products
SELECT * FROM products;

-- Query 2: Find clothing items cheaper than $50
SELECT name, price FROM products WHERE price < 50.00;

-- Query 3: Show all products sorted from highest to lowest price
SELECT name, category, price FROM products ORDER BY price DESC;

-- Query 4: Join orders, users, and products to see who bought what
SELECT users.username, products.name, orders.quantity, orders.order_date
FROM orders
JOIN users ON orders.user_id = users.user_id
JOIN products ON orders.product_id = products.product_id;
