# Name: Scott Young, Ajanae Stanback, Jonathan Guadron and Khaile Vallejo
# Group: Gold Group
# Assignment: Module 10.1 - Milestone 3
# Date: December 7, 2026
# Description: Generate three Willson Financial business reports
# to support client growth, asset management, and billing decisions.


import getpass
import mysql.connector
from mysql.connector import Error


def display_report(cursor, title, query):
    """Execute a query and display its results."""
    print("\n" + "=" * 70)
    print(title)
    print("=" * 70)

    cursor.execute(query)

    columns = cursor.column_names
    records = cursor.fetchall()

    print(" | ".join(columns))
    print("-" * 70)

    for record in records:
        print(" | ".join(str(value) for value in record))

    print(f"\nTotal rows: {len(records)}")


def main():
    connection = None

    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password=getpass.getpass("MySQL password: "),
            database="willson_financial"
        )

        cursor = connection.cursor()

        # Report 1: New clients added during the past six months
        report1 = """
            SELECT
                DATE_FORMAT(date_added, '%Y-%m') AS Month,
                COUNT(*) AS New_Clients
            FROM CLIENT
            WHERE date_added >= '2026-06-01'
              AND date_added < '2026-12-01'
            GROUP BY DATE_FORMAT(date_added, '%Y-%m')
            ORDER BY Month
        """

        display_report(
            cursor,
            "REPORT 1: NEW CLIENT GROWTH",
            report1
        )

        # Report 2: Average of each client's latest asset valuation
        report2 = """
            SELECT
                COUNT(*) AS Clients_With_Valuations,
                FORMAT(AVG(a.total_asset_value), 2)
                    AS Average_Client_Assets
            FROM ASSET_VALUATION a
            WHERE a.valuation_date = (
                SELECT MAX(a2.valuation_date)
                FROM ASSET_VALUATION a2
                WHERE a2.client_id = a.client_id
            )
        """

        display_report(
            cursor,
            "REPORT 2: AVERAGE CLIENT ASSETS",
            report2
        )

        # Report 3: Clients with more than 10 monthly transactions
        report3 = """
            SELECT
                c.client_id,
                c.client_name,
                DATE_FORMAT(t.transaction_date, '%Y-%m') AS Month,
                COUNT(*) AS Transaction_Count
            FROM CLIENT c
            INNER JOIN CLIENT_TRANSACTION t
                ON c.client_id = t.client_id
            GROUP BY
                c.client_id,
                c.client_name,
                DATE_FORMAT(t.transaction_date, '%Y-%m')
            HAVING COUNT(*) > 10
            ORDER BY Transaction_Count DESC
        """

        display_report(
            cursor,
            "REPORT 3: HIGH-ACTIVITY CLIENTS",
            report3
        )

        cursor.close()
        print("\nAll three reports generated successfully.")

    except Error as error:
        print(f"Database error: {error}")

    finally:
        if connection is not None and connection.is_connected():
            connection.close()


if __name__ == "__main__":
    main()