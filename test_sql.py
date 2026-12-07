
import sqlite3
from pathlib import Path

project_folder = Path(__file__).resolve().parent
database_path = project_folder / "database" / "ott.db"

conn = sqlite3.connect(database_path)

sql_files = [
    "SQL/02_basic_queries.sql",
    "SQL/03_intermediate_queries.sql",
    "SQL/04_advanced_queries.sql",
]

try:
    for file_name in sql_files:
        file_path = project_folder / file_name
        print(f"\nTesting: {file_name}")

        sql_text = file_path.read_text()

        # Execute each SQL statement separately
        statements = [
            statement.strip()
            for statement in sql_text.split(";")
            if statement.strip()
        ]

        for number, statement in enumerate(statements, start=1):
            try:
                conn.execute(statement).fetchall()
            except sqlite3.Error as error:
                print(f"  ERROR in query {number}: {error}")
                break
        else:
            print(f"  All {len(statements)} queries passed!")

finally:
    conn.close()
