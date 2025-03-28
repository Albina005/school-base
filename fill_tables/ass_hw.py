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
        INSERT INTO Submitted_Assignments (assignment_id, student_id, expert_id, submission_date, grade)
        VALUES (%s, %s, %s, %s, %s)
        """
        
        for record in data:
            submission_date = datetime.strptime(record['submission_date'], '%Y-%m-%d %H:%M:%S')
            
            cursor.execute(insert_query, (
                record['assignment_id'],
                record['student_id'],
                record['expert_id'],
                submission_date,
                record['grade']
            ))
        
        conn.commit()
        print(f"Успешно вставлено {len(data)} записей из файла {file_path}")
        


insert_grades_from_json_file('hw.json')  # Для чтения из файла
