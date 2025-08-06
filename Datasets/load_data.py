import sqlite3
import pandas as pd
import os

# Connect to SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('ecommerce.db')

# List of CSV files and their target table names
csv_files = {
    "orders": "df_Orders.csv",
    "order_items": "df_Orderitems.csv",
    "customers": "df_Customers.csv",
    "products": "df_Products.csv",
    "payments": "df_Payments.csv",
}

# Load each CSV into a table
for table, file in csv_files.items():
    if os.path.exists(file):
        df = pd.read_csv(file)
        df.to_sql(table, conn, if_exists='replace', index=False)
        print(f"✅ Loaded {table} table")
    else:
        print(f"❌ File not found: {file}")

# Close the connection
conn.close()
