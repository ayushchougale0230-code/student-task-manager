
import mysql.connector

def get_database_connection():
    connection = mysql.connector.connect(
        host="gateway01.ap-southeast-1.prod.aws.tidbcloud.com",
        port=4000,
        user="2x3khaX8xb6ekaN.root",
        password="Bt9WKSSJjM8YKwHj",
        database="student_task_manager"
    )
    return connection
