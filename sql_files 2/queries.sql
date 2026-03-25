USE ecommerce_db;

-- Retrieve combined order details by joining Users, Orders, Products, and Order_Items tables
SELECT Users.name, Orders.order_id, Products.product_name, Order_Items.quantity, Order_Items.unit_price
FROM Order_Items
JOIN Orders ON Order_Items.order_id = Orders.order_id
JOIN Users ON Orders.user_id = Users.user_id
JOIN Products ON Order_Items.product_id = Products.product_id
LIMIT 10;

-- Calculate the total amount for each order
SELECT Orders.order_id, Users.name, SUM(Order_Items.quantity * Order_Items.unit_price) AS total_order_amount
FROM Orders
JOIN Users ON Orders.user_id = Users.user_id
JOIN Order_Items ON Orders.order_id = Order_Items.order_id
GROUP BY Orders.order_id, Users.name
ORDER BY Orders.order_id
LIMIT 10;

-- Find the most sold products using GROUP BY and SUM aggregation
SELECT Products.product_name, SUM(Order_Items.quantity) AS total_sold
FROM Order_Items
JOIN Products ON Order_Items.product_id = Products.product_id
GROUP BY Products.product_name
ORDER BY total_sold DESC
LIMIT 10;

-- Count the number of orders placed by each user
SELECT Users.name, COUNT(Orders.order_id) AS total_orders
FROM Users
JOIN Orders ON Users.user_id = Orders.user_id
GROUP BY Users.name
ORDER BY total_orders DESC
LIMIT 10;

-- Retrieve payment details along with user and order information
SELECT Users.name, Orders.order_id, Payments.payment_method, Payments.amount
FROM Payments
JOIN Orders ON Payments.order_id = Orders.order_id
JOIN Users ON Orders.user_id = Users.user_id
LIMIT 10;

-- Insert a new test user into the Users table
INSERT INTO Users (name, email, phone, address)
VALUES ('Test User', 'testuser@example.com', '+491799999999', 'Berlin, Germany');

-- Retrieve the inserted user to verify the data
SELECT * FROM Users WHERE email = 'testuser@example.com';

-- Update the phone number of the test user
UPDATE Users SET phone = '+491788888888' WHERE email = 'testuser@example.com';

-- Retrieve the user again to check updated data
SELECT * FROM Users WHERE email = 'testuser@example.com';

-- Delete the test user from the Users table
DELETE FROM Users WHERE email = 'testuser@example.com';

-- Retrieve the user again to confirm deletion
SELECT * FROM Users WHERE email = 'testuser@example.com';

-- Calculate the total revenue generated from all payments
SELECT SUM(amount) AS total_revenue FROM Payments;

-- Show the number of orders by status
SELECT order_status, COUNT(*) AS total_orders
FROM Orders
GROUP BY order_status;

-- Show products with low stock
SELECT product_name, stock_quantity
FROM Products
WHERE stock_quantity < 10
ORDER BY stock_quantity ASC
LIMIT 10;

-- Show total revenue by payment method
SELECT payment_method, SUM(amount) AS total_revenue
FROM Payments
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- Show total sales by product category
SELECT Products.category, SUM(Order_Items.quantity * Order_Items.unit_price) AS total_category_sales
FROM Order_Items
JOIN Products ON Order_Items.product_id = Products.product_id
GROUP BY Products.category
ORDER BY total_category_sales DESC;