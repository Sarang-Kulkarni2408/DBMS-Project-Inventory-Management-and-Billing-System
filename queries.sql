use inventory_and_billing_system_db;

select * from categories;
select * from customers;
select * from products;
select * from suppliers;
select * from sales_orders;
select * from sales_order_details;

-- 1. Low Stock Alert [cite: 52]
-- Finds all products with a stock level below 50 (or any threshold you choose).
SELECT product_id, product_name, stock_level
FROM Products
WHERE stock_level < 55
ORDER BY stock_level ASC;

-- 2. Top-Selling Products [cite: 64]
-- Lists the top 10 most popular products based on the total quantity sold.
SELECT p.product_name, SUM(sod.quantity) AS total_quantity_sold
FROM Sales_Order_Details sod
JOIN Products p ON sod.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- 3. Monthly Sales Revenue Report [cite: 63]
-- Calculates the total revenue generated for each month.
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM Sales_Orders
GROUP BY sales_month
ORDER BY sales_month;

-- 4. Customer Purchase History [cite: 60]
-- Gets the complete purchase history for a specific customer (e.g., customer_id = 1).
SELECT 
    so.order_id,
    so.order_date,
    p.product_name,
    sod.quantity,
    sod.price_per_unit,
    (sod.quantity * sod.price_per_unit) AS item_total
FROM Sales_Orders so
JOIN Sales_Order_Details sod ON so.order_id = sod.order_id
JOIN Products p ON sod.product_id = p.product_id
WHERE so.customer_id = 1
ORDER BY so.order_date DESC;

-- 5. High-Value Customers
-- Lists the top 10 customers by total amount spent.
SELECT c.customer_name, SUM(so.total_amount) AS total_spent
FROM Sales_Orders so
JOIN Customers c ON so.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- Creating a sell order 
-- Step 1: Create the cart. (This also runs START TRANSACTION)
-- (We use @order_id to store the ID it gives back to us)
CALL sp_CreateEmptyOrder(8, @order_id);
SELECT @order_id; -- (Let's pretend this shows '11')

-- Step 2: Add items to the cart
CALL sp_AddProductToOrder(@order_id, 20, 50); -- Add 50 of product 20
CALL sp_AddProductToOrder(@order_id, 15, 10); -- Add 10 of product 15

-- Step 3: Confirm the order. (This runs COMMIT)
CALL sp_FinalizeOrder(@order_id);
-- **Result:** A new order (`order_id = 11`) is permanently saved with two items. The stock levels for products 20 and 15 are permanently reduced.

#### Path 2: The "Cancel" Scenario (Abandon Cart)

-- Step 1: Create the cart. (This also runs START TRANSACTION)
CALL sp_CreateEmptyOrder(9, @order_id);
SELECT @order_id; -- (Let's pretend this shows '12')

-- Step 2: Add items to the cart
CALL sp_AddProductToOrder(@order_id, 18, 30); 
CALL sp_AddProductToOrder(@order_id, 12, 5);

-- (At this point, check the tables in a *different* query window. 
-- You won't see these changes yet because they aren't committed!)

-- Step 3: User clicks "Cancel". (This runs ROLLBACK)
CALL sp_CancelOrder(@order_id);
-- **Result:** No new order is created. No stock levels are changed. It's as if the transaction never happened. This proves your database is safe from incomplete or abandoned orders.
