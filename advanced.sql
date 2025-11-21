-- --------------------------------------------------------------------
-- This file contains all 4 procedures for a complete
-- transaction-safe shopping cart system.
-- --------------------------------------------------------------------

USE inventory_and_billing_system_db;

DROP PROCEDURE IF EXISTS sp_CreateEmptyOrder;
DROP PROCEDURE IF EXISTS sp_AddProductToOrder;
DROP PROCEDURE IF EXISTS sp_FinalizeOrder;
DROP PROCEDURE IF EXISTS sp_CancelOrder;

-- --------------------------------------------------------------------
-- PROCEDURE 1: sp_CreateEmptyOrder
-- Creates a new order and, most importantly, starts the transaction.
-- This is the "Create a Cart" button.
-- --------------------------------------------------------------------
DELIMITER $$
CREATE PROCEDURE sp_CreateEmptyOrder (
    IN in_customer_id INT
)
BEGIN
    -- Start the atomic transaction.
    -- This transaction will stay open until we COMMIT or ROLLBACK.
    START TRANSACTION;
    
    -- Create the parent order with a total of 0 for now.
    INSERT INTO Sales_Orders (customer_id, total_amount)
    VALUES (in_customer_id, 0.00);
    
    -- 2. We return the ID with a SELECT statement instead
    SELECT LAST_INSERT_ID();

END$$
DELIMITER ;


-- --------------------------------------------------------------------
-- PROCEDURE 2: sp_AddProductToOrder
-- Adds a single product to an existing order.
-- This is the "Add to Cart" button.
-- (This procedure runs *inside* the transaction started by sp_CreateEmptyOrder)
-- --------------------------------------------------------------------
DELIMITER $$
CREATE PROCEDURE sp_AddProductToOrder (
    IN in_order_id INT,
    IN in_product_id INT,
    IN in_quantity INT
)
BEGIN
    DECLARE current_stock INT DEFAULT 0;
    DECLARE product_price DECIMAL(10, 2);

    -- Check if there is enough stock
    SELECT stock_level, price INTO current_stock, product_price
    FROM Products
    WHERE product_id = in_product_id;

    IF current_stock >= in_quantity THEN
        -- 1. Enough stock. Add the item to the order.
        INSERT INTO Sales_Order_Details (order_id, product_id, quantity, price_per_unit)
        VALUES (in_order_id, in_product_id, in_quantity, product_price);
        
        -- 2. Update the product's stock level.
        UPDATE Products
        SET stock_level = stock_level - in_quantity
        WHERE product_id = in_product_id;
        
        SELECT 'Product added to order successfully.' AS message;
    ELSE
        -- 3. Not enough stock.
        SELECT 'Error: Not enough stock. Product not added.' AS message;
    END IF;

END$$
DELIMITER ;


-- --------------------------------------------------------------------
-- PROCEDURE 3: sp_FinalizeOrder
-- Calculates the final total and COMMITS the transaction.
-- This is the "Confirm and Pay" button.
-- --------------------------------------------------------------------
DELIMITER $$
CREATE PROCEDURE sp_FinalizeOrder (
    IN in_order_id INT
)
BEGIN
    DECLARE final_total DECIMAL(10, 2);

    -- 1. Calculate the final total from all items in the details table
    SELECT SUM(quantity * price_per_unit)
    INTO final_total
    FROM Sales_Order_Details
    WHERE order_id = in_order_id;
    
    -- 2. Update the main sales order with the correct total
    UPDATE Sales_Orders
    SET total_amount = final_total
    WHERE order_id = in_order_id;
    
    -- 3. Save all changes permanently. This ends the transaction.
    COMMIT;
    
    SELECT 'Order finalized. Total is:' AS message, final_total;

END$$
DELIMITER ;


-- --------------------------------------------------------------------
-- PROCEDURE 4: sp_CancelOrder (NEW)
-- Abandons all changes and ROLLS BACK the transaction.
-- This is the "Abandon Cart" button.
-- --------------------------------------------------------------------
DELIMITER $$
CREATE PROCEDURE sp_CancelOrder (
    IN in_order_id INT  -- The ID is useful for logging, but ROLLBACK is for the whole session
)
BEGIN
    -- 1. Undo all changes made since "START TRANSACTION" was called.
    -- This will:
    --   - Delete the row from Sales_Orders
    --   - Delete all rows from Sales_Order_Details
    --   - Revert all stock level changes in the Products table
    ROLLBACK;
    
    SELECT 'Order cancelled. All changes have been rolled back.' AS message, in_order_id;

END$$
DELIMITER ;
