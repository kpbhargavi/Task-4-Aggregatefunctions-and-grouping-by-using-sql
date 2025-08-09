create database customers;
use customers;

-- Step 1: Create the table
CREATE TABLE orders (
    customer_id INT,
    order_amount DECIMAL(10, 2),
    order_date DATE
);

-- Step 2: Insert sample data
INSERT INTO orders (customer_id, order_amount, order_date) VALUES
(101, 2500.00, '2025-08-01'),
(102, 4000.00, '2025-08-02'),
(101, 8000.00, '2025-08-03'),
(103, 12000.00, '2025-08-04'),
(102, 7000.00, '2025-08-05'),
(104, 3000.00, '2025-08-06');

-- Step 3: Use aggregate function, GROUP BY, and HAVING
SELECT 
    customer_id,
    SUM(order_amount) AS total_spent
FROM 
    orders
GROUP BY 
    customer_id
HAVING 
    SUM(order_amount) > 10000;