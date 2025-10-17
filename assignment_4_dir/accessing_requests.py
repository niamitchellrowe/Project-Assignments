import requests

BASE_URL = "http://127.0.0.1:5000/"

get_endpoint = "get_transactions"
post_endpoint = "post_transactions"

#Clientside Get Response
response = requests.get(BASE_URL + "get_transactions")
print("GET RESPONSE:")
print(response.json())
print("--------------------")

#Clientside Post Response
new_transaction_data = {"message":"new transaction"}
post_response = requests.post(BASE_URL + "post_transactions", json=new_transaction_data)
print("POST RESPONSE:")
print(post_response.json())
print("------------------------------")

#Clientside Put Response
new_invoice_data = {"message":"new invoice created"}
put_response = requests.put(BASE_URL + "put_invoice", json=new_invoice_data)
print("PUT RESPONSE:")
print(put_response.json())
print("-----------------------------")

#Clientside Delete Response
delete_response = requests.delete(BASE_URL + "delete_transactions")
print("DELETE RESPONSE:")
print(delete_response.json())
print("-----------------------------")