# Assignment 4 : My Ecommerce API

I decided to make an API similar to the Paypal API for this assignment. My simple API displays customer names and payment method they used to interact with an ecommerce store. 

This API could be useful for store owners that accept digital cash payment. 

## Requirements:
- mysqlconnector (module)
- Requests (library)
- FLask (library)
- create/update `config.py` file and set up variables USER, HOST AND PASSWORD must be assigned. Use your SQL Workbench details in the file.

## Prerequisites:
- fork or git pull the repo onto your local computer
- install the requirements (Minimum Modules: mysqlconnector, requests library, flask). All modules I have on my computer can be found on the requirements.txt file.


### How to Run the API:
1. copy and paste the assignment_4.sql script into your sql workbench and run the script
2. Update the `config.py` file with your SQL Workbench details and save all file on pycharm
3. re-run the db_utils and app.py files to initiate the program
4. API results can be seen in the `client_side.py` file or within postman


#### GET
The get request retrieves all customer name and payment methods. This is useful if an online store wanted to verify customers and the method they used to pay for goods.

<img width="1438" height="819" alt="Image" src="https://github.com/user-attachments/assets/63ccf9e0-fd26-4a63-bdb1-9def881d6907" />

#### POST
The post request adds a new record to the DB. The post method takes a name and payment method input and posts the record. You can use postman to review this.

<img width="1424" height="859" alt="Image" src="https://github.com/user-attachments/assets/9cf09439-16c7-4926-87b8-e9aaabf337eb" />

#### DELETE
The delete request removes a record from the DB. If an ecommerce store wanted to delete lapsed payments they could use the delete request to remove records from the API.

<img width="1424" height="859" alt="Image" src="https://github.com/user-attachments/assets/85adc4b9-573d-46b3-afd8-b243a57f5c45" />

#### Troubleshooting:
For any issues with the port, adjust line 37 in the main.py file to say post=8080. E.G. `app.run(debug=True,port=8080)`