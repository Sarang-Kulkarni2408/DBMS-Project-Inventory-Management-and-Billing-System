import mysql.connector
import getpass
from decimal import Decimal

# --- CONFIGURATION ---
DB_DATABASE = "inventory_and_billing_system_db"

# --- DATABASE CONNECTION ---
def connect_to_db():
    """
    Connects to the MySQL database and returns a connection object.
    Asks for user/pass. 'root' is a common default username.
    """
    try:
        user = input("Enter database user (e.g., root): ")
        password = getpass.getpass("Enter database password: ")
        
        conn = mysql.connector.connect(
            host="localhost",
            user=user,
            password=password,
            database=DB_DATABASE
        )
        print("--- Connection Successful! ---")
        return conn
    except mysql.connector.Error as err:
        print(f"Error connecting to database: {err}")
        return None

# --- 1. REPORTS MENU FUNCTIONS (from queries.sql) ---
# (This section is unchanged, as it's already complete)

def show_low_stock_report(cursor):
    """ Runs Query 1: Low Stock Alert """
    query = """
        SELECT product_id, product_name, stock_level
        FROM Products
        WHERE stock_level < 55
        ORDER BY stock_level ASC;
    """
    cursor.execute(query)
    results = cursor.fetchall()
    
    print("\n--- LOW STOCK REPORT (Under 55 Units) ---")
    print(f"{'ID':<5} | {'Product Name':<30} | {'Stock':<10}")
    print("-" * 50)
    if not results:
        print("All products are well-stocked.")
    else:
        for (pid, name, stock) in results:
            print(f"{pid:<5} | {name:<30} | {stock:<10}")
    print("-" * 50)

def show_top_selling_report(cursor):
    """ Runs Query 2: Top-Selling Products """
    query = """
        SELECT p.product_name, SUM(sod.quantity) AS total_quantity_sold
        FROM Sales_Order_Details sod
        JOIN Products p ON sod.product_id = p.product_id
        GROUP BY p.product_name
        ORDER BY total_quantity_sold DESC
        LIMIT 10;
    """
    cursor.execute(query)
    results = cursor.fetchall()
    
    print("\n--- TOP 10 SELLING PRODUCTS ---")
    print(f"{'Product Name':<30} | {'Total Sold':<15}")
    print("-" * 50)
    if not results:
        print("No sales data found.")
    else:
        for (name, total_sold) in results:
            print(f"{name:<30} | {total_sold:<15}")
    print("-" * 50)

def show_monthly_revenue_report(cursor):
    """ Runs Query 3: Monthly Sales Revenue """
    query = """
        SELECT 
            DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
            SUM(total_amount) AS monthly_revenue
        FROM Sales_Orders
        GROUP BY sales_month
        ORDER BY sales_month;
    """
    cursor.execute(query)
    results = cursor.fetchall()
    
    print("\n--- MONTHLY REVENUE REPORT ---")
    print(f"{'Month':<10} | {'Total Revenue':<15}")
    print("-" * 30)
    if not results:
        print("No sales data found.")
    else:
        for (month, revenue) in results:
            print(f"{month:<10} | ₹{revenue:<15.2f}")
    print("-" * 30)

def show_customer_purchase_history(cursor):
    """ Runs Query 4: Customer Purchase History (Asks for ID) """
    try:
        cust_id = int(input("Enter Customer ID to get history: "))
    except ValueError:
        print("Invalid ID. Please enter a number.")
        return

    query = """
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
        WHERE so.customer_id = %s
        ORDER BY so.order_date DESC;
    """
    cursor.execute(query, (cust_id,))
    results = cursor.fetchall()
    
    print(f"\n--- PURCHASE HISTORY FOR CUSTOMER {cust_id} ---")
    print(f"{'Order ID':<8} | {'Date':<20} | {'Product':<30} | {'Qty':<5} | {'Price':<10} | {'Total':<10}")
    print("-" * 90)
    if not results:
        print("No purchase history found for this customer.")
    else:
        for (oid, date, name, qty, price, total) in results:
            print(f"{oid:<8} | {str(date):<20} | {name:<30} | {qty:<5} | {price:<10.2f} | {total:<10.2f}")
    print("-" * 90)

def show_high_value_customers(cursor):
    """ Runs Query 5: High-Value Customers """
    query = """
        SELECT c.customer_name, SUM(so.total_amount) AS total_spent
        FROM Sales_Orders so
        JOIN Customers c ON so.customer_id = c.customer_id
        GROUP BY c.customer_name
        ORDER BY total_spent DESC
        LIMIT 10;
    """
    cursor.execute(query)
    results = cursor.fetchall()
    
    print("\n--- TOP 10 HIGH-VALUE CUSTOMERS ---")
    print(f"{'Customer Name':<30} | {'Total Spent':<15}")
    print("-" * 50)
    if not results:
        print("No sales data found.")
    else:
        for (name, spent) in results:
            print(f"{name:<30} | ₹{spent:<15.2f}")
    print("-" * 50)

def reports_menu(conn):
    """ Displays the menu for all available reports. """
    cursor = conn.cursor()
    while True:
        print("\n--- Reports Menu ---")
        print("1. Low Stock Report")
        print("2. Top Selling Products")
        print("3. Monthly Revenue Report")
        print("4. Customer Purchase History")
        print("5. High-Value Customers")
        print("6. Back to Main Menu")
        choice = input("Enter your choice: ")
        
        if choice == '1':
            show_low_stock_report(cursor)
        elif choice == '2':
            show_top_selling_report(cursor)
        elif choice == '3':
            show_monthly_revenue_report(cursor)
        elif choice == '4':
            show_customer_purchase_history(cursor)
        elif choice == '5':
            show_high_value_customers(cursor)
        elif choice == '6':
            break
        else:
            print("Invalid choice.")
    cursor.close()

# --- 2. NEW SALE FUNCTIONS (from advanced.sql) ---

def run_new_sale(conn):
    """
    Guides the user through creating a new sale using the 4 stored procedures.
    Includes full error handling with ROLLBACK.
    """
    cursor = conn.cursor(buffered=True) # Buffered cursor to handle multiple result sets
    new_order_id = None # Important: must be defined for the finally/except block
    
    try:
        customer_id = int(input("Enter Customer ID: "))
        
        # --- 1. CALL sp_CreateEmptyOrder ---
        # This will now work because your procedure uses SELECT
        cursor.callproc('sp_CreateEmptyOrder', (customer_id,))
        
        # This code gets the result from the SELECT
        new_order_id = next(cursor.stored_results()).fetchone()[0]
        
        print(f"--- New Order #{new_order_id} created for Customer {customer_id}. ---")
        
        cart = []
        while True:
            print("\n--- Add Products to Cart ---")
            product_id_str = input("  Enter Product ID to add (or 0 to checkout): ")
            
            if product_id_str == '0':
                break
                
            product_id = int(product_id_str)
            quantity = int(input(f"  Enter quantity for Product {product_id}: "))

            # --- 2. CALL sp_AddProductToOrder ---
            cursor.callproc('sp_AddProductToOrder', (new_order_id, product_id, quantity))
            
            # Print the message from the procedure (e.g., "Product added")
            result_msg = next(cursor.stored_results()).fetchone()[0]
            print(f"  > {result_msg}")

            if "successfully" in result_msg:
                cart.append((product_id, quantity))

        if not cart:
            print("\nCart is empty. Cancelling order...")
            # --- 4. CALL sp_CancelOrder (if cart empty) ---
            cursor.callproc('sp_CancelOrder', (new_order_id,))
            result_msg = next(cursor.stored_results()).fetchone()[0]
            print(f"  > {result_msg}")
            return # Exit the function

        print("\n--- Review Order ---")
        print(f"Order: {new_order_id} | Customer: {customer_id}")
        for (pid, qty) in cart:
            print(f"  - Product ID: {pid}, Quantity: {qty}")
            
        confirm = input("Confirm and Finalize order? (y/n): ").lower()
        
        if confirm == 'y':
            # --- 3. CALL sp_FinalizeOrder ---
            print("Finalizing order...")
            cursor.callproc('sp_FinalizeOrder', (new_order_id,))
            result = next(cursor.stored_results()).fetchone()
            print(f"  > {result[0]} {result[1]}")
            print(f"--- Order {new_order_id} Completed. ---")
        else:
            # --- 4. CALL sp_CancelOrder (if user cancels) ---
            print("User cancelled. Rolling back transaction...")
            cursor.callproc('sp_CancelOrder', (new_order_id,))
            result_msg = next(cursor.stored_results()).fetchone()[0]
            print(f"  > {result_msg}")
            
    except ValueError:
        print("\n--- ERROR: Invalid input. Must be a number. ---")
        if new_order_id:
            print("Rolling back transaction...")
            cursor.callproc('sp_CancelOrder', (new_order_id,))
            print(f"  > {next(cursor.stored_results()).fetchone()[0]}")
    except mysql.connector.Error as err:
        print(f"\n--- DATABASE ERROR: {err} ---")
        if new_order_id:
            print("Rolling back transaction...")
            cursor.callproc('sp_CancelOrder', (new_order_id,))
            print(f"  > {next(cursor.stored_results()).fetchone()[0]}")
    except Exception as e:
        print(f"\n--- AN UNEXPECTED ERROR OCCURRED: {e} ---")
        if new_order_id:
            print("Rolling back transaction...")
            cursor.callproc('sp_CancelOrder', (new_order_id,))
            print(f"  > {next(cursor.stored_results()).fetchone()[0]}")
    finally:
        cursor.close()

# --- 3. NEW: ADMIN & MANAGEMENT MENU ---

def admin_menu(conn):
    """
    Displays the menu for managing products, suppliers, and customers.
    """
    while True:
        print("\n--- Admin & Management Menu ---")
        print("1. Add New Product")
        print("2. Update Product Stock (Restocking)")
        print("3. Add New Customer")
        print("4. View All Suppliers")
        print("5. View All Categories")
        print("6. Back to Main Menu")
        choice = input("Enter your choice: ")
        
        if choice == '1':
            add_new_product(conn)
        elif choice == '2':
            update_product_stock(conn)
        elif choice == '3':
            add_new_customer(conn)
        elif choice == '4':
            view_all_suppliers(conn)
        elif choice == '5':
            view_all_categories(conn)
        elif choice == '6':
            break
        else:
            print("Invalid choice.")

def view_all_suppliers(conn):
    """ Simple SELECT to view all suppliers. """
    cursor = conn.cursor()
    cursor.execute("SELECT supplier_id, supplier_name, contact_person, phone FROM Suppliers")
    results = cursor.fetchall()
    print("\n--- ALL SUPPLIERS ---")
    print(f"{'ID':<5} | {'Name':<30} | {'Contact':<20} | {'Phone':<15}")
    print("-" * 75)
    for (sid, name, contact, phone) in results:
        print(f"{sid:<5} | {name:<30} | {contact:<20} | {phone:<15}")
    print("-" * 75)
    cursor.close()

def view_all_categories(conn):
    """ Simple SELECT to view all categories. """
    cursor = conn.cursor()
    cursor.execute("SELECT category_id, category_name FROM Categories")
    results = cursor.fetchall()
    print("\n--- ALL CATEGORIES ---")
    print(f"{'ID':<5} | {'Name':<30}")
    print("-" * 40)
    for (cid, name) in results:
        print(f"{cid:<5} | {name:<30}")
    print("-" * 40)
    cursor.close()

def add_new_product(conn):
    """
    Adds a new product to the Products table.
    Uses simple INSERT and conn.commit().
    """
    cursor = conn.cursor()
    try:
        print("\n--- Add New Product ---")
        # Helper: Show categories and suppliers so user knows what ID to enter
        view_all_categories(conn)
        view_all_suppliers(conn)
        
        name = input("Product Name: ")
        desc = input("Description: ")
        price = Decimal(input("Price (e.g., 499.99): "))
        stock = int(input("Initial Stock Level: "))
        cat_id = int(input("Category ID: "))
        sup_id = int(input("Supplier ID: "))
        
        query = """
            INSERT INTO Products (product_name, description, price, stock_level, category_id, supplier_id)
            VALUES (%s, %s, %s, %s, %s, %s)
        """
        args = (name, desc, price, stock, cat_id, sup_id)
        
        cursor.execute(query, args)
        conn.commit() # <-- IMPORTANT: Must commit INSERT/UPDATE/DELETE
        
        print(f"SUCCESS: Product '{name}' added with ID {cursor.lastrowid}.")
        
    except (ValueError, mysql.connector.Error) as err:
        print(f"\n--- ERROR: Could not add product. ---")
        print(f"Details: {err}")
        conn.rollback() # Rollback the failed transaction
    finally:
        cursor.close()

def update_product_stock(conn):
    """
    Updates the stock_level for an existing product (e.g., restocking).
    Uses simple UPDATE and conn.commit().
    """
    cursor = conn.cursor()
    try:
        print("\n--- Update Product Stock (Restocking) ---")
        prod_id = int(input("Enter Product ID to update: "))
        add_qty = int(input(f"Enter quantity to ADD to stock (e.g., 50): "))
        
        if add_qty <= 0:
            print("Quantity must be positive.")
            return

        query = """
            UPDATE Products
            SET stock_level = stock_level + %s
            WHERE product_id = %s
        """
        args = (add_qty, prod_id)
        
        cursor.execute(query, args)
        conn.commit() # <-- IMPORTANT: Must commit changes
        
        if cursor.rowcount == 0:
            print(f"ERROR: No product found with ID {prod_id}.")
        else:
            print(f"SUCCESS: Stock updated for Product ID {prod_id}.")
            
    except (ValueError, mysql.connector.Error) as err:
        print(f"\n--- ERROR: Could not update stock. ---")
        print(f"Details: {err}")
        conn.rollback()
    finally:
        cursor.close()

def add_new_customer(conn):
    """
    Adds a new customer to the Customers table.
    Uses simple INSERT and conn.commit().
    """
    cursor = conn.cursor()
    try:
        print("\n--- Add New Customer ---")
        name = input("Customer Name: ")
        phone = input("Phone Number: ")
        email = input("Email (optional): ")
        
        query = """
            INSERT INTO Customers (customer_name, phone, email)
            VALUES (%s, %s, %s)
        """
        args = (name, phone, email if email else None)
        
        cursor.execute(query, args)
        conn.commit() # <-- IMPORTANT
        
        print(f"SUCCESS: Customer '{name}' added with ID {cursor.lastrowid}.")
        
    except (ValueError, mysql.connector.Error) as err:
        print(f"\n--- ERROR: Could not add customer. ---")
        print(f"Details: {err}")
        conn.rollback()
    finally:
        cursor.close()


# --- 4. MAIN MENU (UPDATED) ---
def main_menu(conn):
    """
    The main application loop.
    NOW INCLUDES ADMIN MENU.
    """
    while True:
        print("\n---========= Main Menu =========---")
        print("   1. Show Reports (Manager View)")
        print("   2. Create New Sale (Cashier View)")
        print("   3. Admin & Management (Owner View)")
        print("   4. Exit")
        print("---=============================---")
        choice = input("Enter your choice: ")
        
        if choice == '1':
            reports_menu(conn)
        elif choice == '2':
            run_new_sale(conn)
        elif choice == '3':
            admin_menu(conn) # <-- NEW OPTION
        elif choice == '4':
            print("Goodbye!")
            break
        else:
            print("Invalid choice. Please try again.")

# --- Main execution ---
if __name__ == "__main__":
    db_connection = connect_to_db()
    
    if db_connection and db_connection.is_connected():
        # *** IMPORTANT ***
        # Before we start, we must make sure the correct SQL procedures
        # are loaded. Tell the user to run their scripts.
        print("\n" + "="*50)
        
        main_menu(db_connection)
        
        db_connection.close()
        print("--- Connection Closed. ---")
    else:
        print("Failed to connect to the database. Exiting.")

