from flask import Flask, jsonify

app = Flask(__name__) #initialise the Flask Application

@app.route("/")

def get_transaction():
    return {'customer_id' : '3'}

def post_transaction():
    return {'invoice_id' : '36748'}

def put_transaction():
    return {'refund_id' : '36748', 'amount': '40.00'}

if __name__ == "__main__":
    app.run(debug=True) #runs my app + the debug=True allows for error reporting during development
