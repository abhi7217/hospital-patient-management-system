"""
db_connection.py
Handles the connection to the SQL Server database.
"""

import pyodbc


def get_connection():
    connection_string = (
        "DRIVER={ODBC Driver 17 for SQL Server};"
        "SERVER=localhost;"                # e.g. "localhost\\SQLEXPRESS"
        "DATABASE=HospitalManagementDB;"
        "Trusted_Connection=yes;"           # or use UID/PWD for SQL auth
    )
    return pyodbc.connect(connection_string)
