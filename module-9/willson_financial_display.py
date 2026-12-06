# Name: Scott Young, Ajanae Stanback, Jonathan Guadron and Khaile Vallejo
# Group: Gold Group
# Assignment: Module 9.1 - Milestone 2
# Date: November 29, 2026
# Description: Display Willson Financial database records

import mysql.connector
from getpass import getpass

# Connect to the MySQL database
db = mysql.connector.connect(
    host="localhost",
    user=input("Enter MySQL username: "),
    password=getpass("Enter MySQL password: "),
    database="willson_financial"
)

cursor = db.cursor()

# Function to display records from each table
def display_table(table_name):
    print(f"\n-- DISPLAYING {table_name} RECORDS --")

    cursor.execute(f"SELECT * FROM {table_name}")
    records = cursor.fetchall()

    for record in records:
        for column, value in zip(cursor.column_names, record):
            print(f"{column}: {value}")
        print()

    print(f"Total records: {len(records)}")

# Display all five tables
display_table("ADVISOR")
display_table("CLIENT")
display_table("ASSET_VALUATION")
display_table("CLIENT_TRANSACTION")
display_table("INVOICE")

# Close the database connection
cursor.close()
db.close()

print("\nAll database records displayed successfully.")
