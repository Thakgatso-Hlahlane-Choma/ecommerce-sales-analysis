import pandas as pd
from sqlalchemy import create_engine
from urllib.parse import quote_plus

# Step 1: Load CSV files into DataFrames
df_Customer = pd.read_csv("df_Customers.csv")
df_Orderitems = pd.read_csv("df_OrderItems.csv")
df_Orders = pd.read_csv("df_Orders.csv")
df_Payments = pd.read_csv("df_Payments.csv")
df_Products = pd.read_csv("df_Products.csv")

# Step 2: Encode password safely
raw_password = "Thak@2023@15043@1426@Tokoza"
encoded_password = quote_plus(raw_password)

# Step 3: Connect to PostgreSQL
# Make sure your DB name is correct (e.g., 'ecommerce_db')
engine = create_engine(f"postgresql://postgres:{encoded_password}@localhost:5432/ecommerce.db")

# Step 4: Load data into PostgreSQL
df_Customer.to_sql("customers", engine, if_exists="replace", index=False)
df_Orderitems.to_sql("order_items", engine, if_exists="replace", index=False)
df_Orders.to_sql("orders", engine, if_exists="replace", index=False)
df_Payments.to_sql("payments", engine, if_exists="replace", index=False)
df_Products.to_sql("products", engine, if_exists="replace", index=False)

print("✅ All tables successfully loaded into PostgreSQL!")
