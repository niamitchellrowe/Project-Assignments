import requests

#I've used caps to name the base_url variable as it won't change
BASE_URL = "http://127.0.0.1:5000/"

get_endpoint = "get_transactions"
post_endpoint = "add_payment_method"
delete_endpoint = "/delete_record/<payment_method>"


#Get Response
response = requests.get(BASE_URL + get_endpoint)
print("---Get Response---")
print(response.json())
print("---End of Get Response---")


#Post Response
response = requests.post(BASE_URL + post_endpoint)
print("---Post Response---")
print(response.json())
print("---End of Post Response---")

#Delete Response
response = requests.delete(BASE_URL + "delete_record/<payment_method>" + ".json")
print("---Delete Response---")
print(response)
response = requests.get(BASE_URL + get_endpoint)
print("---End of Delete Response---")
