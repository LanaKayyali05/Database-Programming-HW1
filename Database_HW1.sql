-------------------------------------------------
Student Name:Lana Kayyali
University ID: 202310914
Course: Database Programming
Assignment: Homework #1
University: Amman Arab University (AAU)
-------------------------------------------------

-- Q1: Basic SQL Operations

1. Calculating the total number of orders placed by each individual customer
SELECT customer_id, COUNT(order_id) AS Orders_Count
FROM Orders
GROUP BY customer_id;

 2. Finding customers who exceeded the overall average order volume
SELECT customer_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id) > (
    SELECT AVG(sub.cnt) 
    FROM (SELECT COUNT(order_id) AS cnt FROM Orders GROUP BY customer_id) AS sub
);

3. Optimization: Index creation for faster searching by customer
CREATE INDEX idx_order_cust_id ON Orders (customer_id);

4. Transaction Management (Atomic Order Entry)
BEGIN TRANSACTION;
    -- Inserting the parent order record
    INSERT INTO Orders (order_id, customer_id, order_date, total_amount)
    VALUES (7001, 5, '2026-04-14', 85.75);

    -- Inserting the specific line item
    INSERT INTO Order_Items (item_id, order_id, product_name, quantity, price)
    VALUES (9001, 7001, 'Wireless Mouse', 1, 85.75);
COMMIT;

 5. ACID Properties Overview:
 Atomicity: Ensures the transaction is treated as a single unit (all or nothing).
 Consistency: Maintains database rules and integrity before and after operations.
 Isolation: Prevents transactions from interfering with each other concurrently.
 Durability: Guarantees that committed data is permanently saved, even during crashes.

--------------------------------------------------

 Q2: Advanced SQL Window Functions

 Using the SUM() OVER function to calculate the running total (cumQty) for the demand table
SELECT 
    day, 
    qty, 
    SUM(qty) OVER (ORDER BY day) AS Cumulative_Quantity
FROM demand;