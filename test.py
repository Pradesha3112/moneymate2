import mysql.connector

db = mysql.connector.connect(
    host="localhost",
    port=3307,
    user="root",
    password="",
    database="school"
)
print("Connected!", db.is_connected())
db.close()