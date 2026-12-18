import os

import mysql.connector
from dotenv import load_dotenv

load_dotenv()  # reads the .env file into environment variables


def get_connection():
    """Open a connection using settings from environment variables."""
    return mysql.connector.connect(
        host=os.environ["DB_HOST"],
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database=os.environ["DB_NAME"],
    )


if __name__ == "__main__":
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT DATABASE(), VERSION()")
    print(cursor.fetchone())
    cursor.close()
    conn.close()