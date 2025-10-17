import mysql.connector
from config import USER, PASSWORD, HOST

def _connect_to_db(my_db_name):
    return mysql.connector.connect(host=HOST, user=USER, password=PASSWORD, auth_plugin='mysql_native_password', database=my_db_name)

class DbConnectionError(Exception):
    pass

def run_select_query_full_table(query):
    try:
        db_connection = _connect_to_db("ecommerce")
        cur = db_connection.cursor()
        print("Huzzah!! You're in!")
        cur.execute(query)
        res = cur.fetchall()

        for row in res:
            print(row)

        cur.close()

    except Exception:
        raise DbConnectionError("Failed to read the database")

    finally:
        if db_connection:
            db_connection.close()
            print("closed the connection")
            return res


if __name__ == '__main__':
    run_select_query_full_table('SELECT * FROM ecomm_transactions')
    run_select_query_full_table('SELECT * FROM ecomm_transactions WHERE transaction_type = "refund"')

