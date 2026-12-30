
import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL
from getpass import getpass
from pathlib import Path

# MySQL Configuration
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

# Project directory
project_path = Path(__file__).resolve().parent.parent
data_path = project_path / "data" / "processed"

# Remaining datasets
datasets = {
    "orders": "orders_cleaned.csv",
    "order_items": "order_items_cleaned.csv",
    "order_payments": "order_payments_cleaned.csv",
    "order_reviews": "order_reviews_cleaned.csv",
    "products": "products_cleaned.csv",
    "product_category_name_translation":
        "product_category_name_translation_cleaned.csv",
    "sellers": "sellers_cleaned.csv"
}

try:
    for table_name, file_name in datasets.items():

        print(f"\nImporting: {table_name}")

        csv_path = data_path / file_name

        df = pd.read_csv(csv_path)

        df.to_sql(
            name=table_name,
            con=engine,
            if_exists="replace",
            index=False,
            chunksize=1000
        )

        print(f"Successfully imported: {table_name}")
        print(f"Rows imported: {len(df)}")

    print("\nAll 7 datasets imported successfully!")

except Exception as e:
    print("\nImport Error:", e)

finally:
    engine.dispose()
