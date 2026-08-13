import mysql.connector

connector = mysql.connector.connect(
            host = "localhost",        # server domin or ip address
            user = "root",
            password = "root",
            database = "company2_db"    # the specific database name
)

if connector.is_connected():

    print("connected")

cursor = connector.cursor()  # to execute in mysql from python - cursor - transilator
cursor.execute("select * from employee")
rows = cursor.fetchall() # to display the output in the console
print(rows)
for i in rows:
    print(i)

cursor.execute("select location,count(*) as total from employee group by location")
result = cursor.fetchall()
# print(cursor.column_names)
for i in result:
    print(i)

new = {}
for i in result:
    # print(i) # ('india',21)
    new[i[0]] = i[1]
print(new)

cursor.execute("select distinct location from employee")
rows = cursor.fetchall()
print([i[0]for i in rows])
