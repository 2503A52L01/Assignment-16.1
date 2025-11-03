import sqlite3
import os

# Create database
db_name = 'ecommerce.db'
if os.path.exists(db_name):
    os.remove(db_name)

conn = sqlite3.connect(db_name)
cursor = conn.cursor()

# Read and execute schema
with open('ecommerce_schema.sql', 'r') as f:
    schema = f.read()
cursor.executescript(schema)

# Insert sample data
cursor.execute("INSERT INTO Users (name, email) VALUES ('Alice', 'alice@example.com')")
cursor.execute("INSERT INTO Users (name, email) VALUES ('Bob', 'bob@example.com')")
cursor.execute("INSERT INTO Products (name, price) VALUES ('Laptop', 1000.00)")
cursor.execute("INSERT INTO Products (name, price) VALUES ('Mouse', 20.00)")
cursor.execute("INSERT INTO Products (name, price) VALUES ('Keyboard', 50.00)")
cursor.execute("INSERT INTO Orders (user_id, order_date) VALUES (1, '2023-10-01')")
cursor.execute("INSERT INTO Orders (user_id, order_date) VALUES (1, '2023-10-15')")
cursor.execute("INSERT INTO Orders (user_id, order_date) VALUES (2, '2023-10-05')")
cursor.execute("INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES (1, 1, 1)")
cursor.execute("INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES (1, 2, 2)")
cursor.execute("INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES (2, 3, 1)")
cursor.execute("INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES (3, 1, 1)")
cursor.execute("INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES (3, 2, 1)")

conn.commit()

# Read queries
with open('ecommerce_queries.sql', 'r') as f:
    queries = f.read().split(';')

# Execute queries
print("Testing E-commerce Database Queries\n")

# 1. Retrieve all orders by a user (user_id=1)
print("1. All orders by user Alice (user_id=1):")
cursor.execute(queries[0].strip(), (1,))
orders = cursor.fetchall()
for order in orders:
    print(order)

# 2. Most purchased product
print("\n2. Most purchased product:")
cursor.execute(queries[1].strip())
result = cursor.fetchone()
print(f"Product ID: {result[0]}, Name: {result[1]}, Total Quantity: {result[2]}")

# 3. Total revenue in October 2023
print("\n3. Total revenue in October 2023:")
cursor.execute(queries[2].strip(), ('2023-10',))
revenue = cursor.fetchone()[0]
print(f"Total Revenue: ${revenue:.2f}")

conn.close()

print("\nNormalization Suggestions:")
print("- The schema is in 3NF as there are no transitive dependencies.")
print("- Users table: email is unique, no other attributes.")
print("- Products: price depends only on product_id.")
print("- Orders: order_date depends on order_id, user_id is FK.")
print("- OrderDetails: quantity depends on order_detail_id, FKs are direct.")

print("\nQuery Optimization Suggestions:")
print("- Indexes added on FKs: user_id in Orders, order_id and product_id in OrderDetails.")
print("- For revenue query, consider composite index on (order_date, order_id) if needed.")
print("- Use EXPLAIN QUERY PLAN to analyze performance.")
