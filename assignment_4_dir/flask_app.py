from flask import Flask, jsonify, request
import mysql.connector

app = Flask(__name__) #initialise the Flask Application


data = {"message" : "View all payments below"}
# @app.route("/")

# GET
@app.route('/get_transactions/<int:invoice_id>', methods=['GET'])
def get_transactions(invoice_id):
    cur = mysql.connector.cursor()
    cur.execute('SELECT * FROM ecomm_transactions', (invoice_id,))
    invoice_data = cur.fetchall()
    cur.close()
    return jsonify(invoice_data)
# http://127.0.0.1:5000/get_transactions/{id}

#POST
@app.route('/post_transactions', methods=['POST'])
def post_transactions():
    new_transactions = request.json
    data.update(new_transactions)
    return jsonify(data)
#http://127.0.0.1:5000/post_transactions - not accessible via a browser - I will use the requests library to show this.

#PUT
@app.route('/put_invoice', methods=['PUT'])
def put_transactions():
    new_invoice = request.json
    data.update(new_invoice)
    return jsonify(data)


#DELETE
@app.route('/delete_transactions', methods=['DELETE'])
def lapsed_transactions():
    data.clear()
    return jsonify({"message" : "old transaction removed from records"})

if __name__ == "__main__":
    app.run(debug=True) #runs my app + the debug=True allows for error reporting during development
