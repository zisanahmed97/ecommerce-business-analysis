
import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL
from getpass import getpass
from pathlib import Path

# Database Configuration
username = "root"
password = getpass("Enter MySQL root password: ")

connection_url = URL.create(
    drivername="mysql+pymysql",
    username=username,
    password=password,
    host="localhost",
    port=3306,
    database="olist_ecommerce"
)

engine = create_engine(connection_url)

# CSV File Path
project_path = Path(__file__).resolve().parent.parent

csv_path = (
    project_path
    / "data"
    / "processed"
    / "customers_cleaned.csv"
)

# Load CSV
df = pd.read_csv(csv_path)

print("CSV Loaded Successfully!")
print("Rows:", len(df))
print("Columns:", len(df.columns))
print(df.head())

# Import into MySQL
df.to_sql(
    name="customers",
    con=engine,
    if_exists="replace",
    index=False,
    chunksize=1000
)

print("\nCustomers table imported successfully!")

# Verify Import
with engine.connect() as connection:
    from sqlalchemy import text

    result = connection.execute(
        text("SELECT COUNT(*) FROM customers")
    )

    print("Imported Rows:", result.scalar())

engine.dispose()
