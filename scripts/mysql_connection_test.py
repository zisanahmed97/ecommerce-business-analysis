
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL
from getpass import getpass

username = "root"
host = "localhost"
port = 3306
database = "olist_ecommerce"

# Secure password input
password = getpass("Enter MySQL root password: ")

# Create connection URL
connection_url = URL.create(
    drivername="mysql+pymysql",
    username=username,
    password=password,
    host=host,
    port=port,
    database=database
)

engine = create_engine(connection_url)

try:
    with engine.connect() as connection:
        result = connection.execute(
            text("SELECT VERSION(), DATABASE()")
        )

        row = result.fetchone()

        print("\nMySQL Connection Successful!")
        print("MySQL Version:", row[0])
        print("Database:", row[1])

except Exception as e:
    print("\nConnection Failed:", e)

finally:
    engine.dispose()
