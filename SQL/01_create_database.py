
import sqlite3
import pandas as pd
from pathlib import Path

# Find the project folder automatically
project_folder = Path(__file__).resolve().parent.parent

# Load the customer churn dataset
csv_path = project_folder / "data" / "Cleaned_Data.csv"
df = pd.read_csv(csv_path)

print("Rows and Columns:", df.shape)
print("\nFirst 5 rows:")
print(df.head())

# Create the database folder if it doesn't exist
database_folder = project_folder / "database"
database_folder.mkdir(parents=True, exist_ok=True)

# Create the SQLite database
database_path = database_folder / "ott.db"

conn = sqlite3.connect(database_path)

try:
    df.to_sql(
        "customers",
        conn,
        if_exists="replace",
        index=False
    )
    print("\nDatabase created successfully!")
    print("Table name: customers")
    print("Database location:", database_path)
finally:
    conn.close()
    
    

import sqlite3
from pathlib import Path

project_folder = Path(__file__).resolve().parent.parent
database_path = project_folder / "database" / "ott.db"

conn = sqlite3.connect(database_path)

cursor = conn.cursor()
cursor.execute("PRAGMA table_info(customers)")

columns = cursor.fetchall()

print("\nColumns in the customers table:")
for column in columns:
    print(column[1])

conn.close()

