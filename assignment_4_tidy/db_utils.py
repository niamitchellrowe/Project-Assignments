import mysql.connector
from config import USER, PASSWORD, HOST

def _connect_to_db():
    return mysql.connector.connect(host=HOST, user=USER, password=PASSWORD, database="ecommerce", auth_plugin='mysql_native_password')

class DbConnectionError(Exception):
    pass

def run_select_query_return_results(query):
    results = ()

    try:
        db_connection = _connect_to_db()
        cur = db_connection.cursor()
        print("Successfully connected! Welcome to my ecommerce API. The API will allow to to review customers and their payment methods.")
        cur.execute(query)
        results = cur.fetchall()

        cur.close()

    except Exception:
        raise DbConnectionError("Failed to read from the DB")

    finally:
        if db_connection:
            db_connection.close()
            print("Closed the connection.")
            return results

def insert_into_db(query):
    try:
        db_connection = _connect_to_db()
        cur = db_connection.cursor()
        cur.execute(query)

        db_connection.commit()

        cur.close()
    except Exception:
        raise DbConnectionError("Failed to retrieve data from the database.")
    finally:
        if db_connection:
            db_connection.close()
            print("closed the connection")


def delete_record(query):
    try:
        db_connection = _connect_to_db()
        cur = db_connection.cursor()
        cur.execute(query)

        db_connection.commit()

        cur.close()
    except Exception:
        raise DbConnectionError("Failed to retrieve data from the database.")
    finally:
        if db_connection:
            db_connection.close()
            print("closed the connection")



if __name__ == '__main__':
    all_results = run_select_query_return_results("SELECT * FROM transactions_data")
    print(all_results)
    insert_into_db("INSERT INTO transactions_data(customer_name, payment_method) VALUES('{}', '{}');".format("Mary Ann", "Paypal"))
    delete_record("DELETE FROM transactions_data WHERE payment_method = 'PayPal'")
    new_results = run_select_query_return_results("SELECT * FROM transactions_data")
    print(new_results)

    #i'm using print statements above to check the results in the terminal.



