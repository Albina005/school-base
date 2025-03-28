import json
import psycopg2
from datetime import datetime

# Данные подключения к БД
DB_CONFIG = {
    "dbname": "postgres",
    "user": "postgres",
    "password": "2005",
    "host": "localhost"
}

# Вариант для чтения из файла JSON
def insert_grades_from_json_file(file_path):
        with open(file_path, 'r') as f:
            data = json.load(f)
            
        conn = psycopg2.connect(**DB_CONFIG)
        cursor = conn.cursor()
        
        insert_query = """
        INSERT INTO Students_Subject (student_id, subject_id)
        VALUES (%s, %s)
        """
        
        for record in data:
            cursor.execute(insert_query, (
                record['student_id'],
                record['subject_id']
            ))
        conn.commit()
        print(f"Успешно вставлено {len(data)} записей из файла {file_path}")
        


insert_grades_from_json_file('stud-sub.json')  # Для чтения из файла
