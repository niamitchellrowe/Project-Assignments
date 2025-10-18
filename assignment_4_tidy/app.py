from flask import Flask, jsonify, request
from db_utils import run_select_query_return_results, insert_into_db, delete_record

app = Flask(__name__) #initialise the Flask Application

transactions_data = [{'customer_name': 'Angela Yung', 'payment_method': 'Paypal'},{'customer_name': 'Stacy Claire','payment_method':'Debit Card'},{'customer_name': 'Tom Smith','payment_method':'Pay in 4'}]


@app.route('/get_transactions', methods= ['GET'])
def get_transaction():
    results = run_select_query_return_results("SELECT * FROM transactions_data")
#return all results from the table and pass a 200 http status code if successful
    return jsonify(results), 200

@app.route('/add_payment_method', methods=['POST'])
def add_payment_method():
    # new_payment = {'customer_name': 'Susan Luna', 'payment_method': 'Credit Card'}
    # transactions_data.append({'customer_name': 'Susan Luna', 'payment_method': 'Credit Card'})
    insert_into_db("INSERT INTO transactions_data(customer_name, payment_method) VALUES('{}', '{}');".format("Mary Ann", "Paypal"))
    results = run_select_query_return_results("SELECT * FROM transactions_data")
    return jsonify({'message': 'success', 'data': results}), 201

#what to do: check if value exists in list of dictionaries and if it does -replace it with new data

@app.route('/update_payment_method', methods=['PUT'])
def update_payment_method():

    data = request.get_json()
    payment_to_update = data.get('payment_method')
    customer_name = data.get('customer_name')

    payment_method_exists = False
    for payment in transactions_data:
        if payment['payment_method'].lower() == payment_to_update.lower():
            payment_method_exists = True

    if payment_method_exists:
        for payment in transactions_data:
            if payment['payment_method'].lower() == payment_to_update.lower():
                payment['customer_name'] = customer_name
        return jsonify({'message':'success', 'data': transactions_data}), 200
    else:
        transactions_data.append({'customer_name':customer_name, 'payment_method':payment_to_update})

        return jsonify({'message':'successful!', 'data': transactions_data}), 201

@app.route('/delete_record/<payment_method>', methods=['DELETE'])
def delete_record(payment_method):
    data = request.get_json()
    payment_method = data.get('payment_method')
    for entry in transactions_data:
        if entry['payment_method'].lower() == payment_method.lower():
          transactions_data.remove(entry)
          return jsonify({'message': 'successfully deleted', 'data' : transactions_data}), 410

    else:
        return jsonify('Error - entry does not exist in the dictionary!'), 404




if __name__ == "__main__":
    app.run(debug=True)