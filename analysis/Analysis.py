import numpy as np
import psycopg2
import random
from datetime import timedelta

# Данные подключения к БД
DB_CONFIG = {
    "dbname": "postgres",
    "user": "postgres",
    "password": "2005",
    "host": "localhost"
}

# Подключение к базе данных
connection = psycopg2.connect(**DB_CONFIG)
cursor = connection.cursor()

# Получение количества студентов, экспертов, заданий и предметов
cursor.execute("SELECT COUNT(*) FROM students")
number_students = cursor.fetchone()[0]

cursor.execute("SELECT COUNT(*) FROM experts")
number_experts = cursor.fetchone()[0]

cursor.execute("SELECT COUNT(*) FROM assignments")
number_assignments = cursor.fetchone()[0]

cursor.execute("SELECT COUNT(*) FROM subjects")
number_subjects = cursor.fetchone()[0]

# Заполнение Students_Subject
for i in range(1, 1000):
    cursor.execute('INSERT INTO Students_Subject (student_id, subject_id) VALUES (%s, %s)',
                   (np.random.randint(1, number_students + 1), np.random.randint(1, number_subjects + 1)))

# Заполнение Assignment_Expert
cursor.execute("SELECT assignment_id FROM Assignments")
assignments_ids = cursor.fetchall()

for assignment_id in assignments_ids:
    assignment_id = int(assignment_id[0])
    
    #Получение предмета по дз
    cursor.execute("SELECT subject_id FROM Assignments WHERE assignment_id = %s", (assignment_id,))
    subject_id = int(cursor.fetchone()[0])
    
    #Получение экспертов, спообных проверять предмет 
    cursor.execute("SELECT expert_id FROM Experts WHERE subject_id = %s", (subject_id,))
    experts_to_assign = cursor.fetchall()
    
    # Проверка на количество доступных экспертов
    if experts_to_assign:
        num_experts_to_assign = max(1, len(experts_to_assign) // 3)
        
        expert_ids = [int(expert[0]) for expert in experts_to_assign]
        selected_experts = np.random.choice(expert_ids, size=num_experts_to_assign, replace=False)

        # Заполнение экспертами
        for expert_id in selected_experts:
            cursor.execute(
                "INSERT INTO Assignments_Experts (assignment_id, expert_id) VALUES (%s, %s)",
                (assignment_id, int(expert_id)))
            
# Заполнение Submitted_Assignments
cursor.execute("SELECT assignment_id, start_date, end_date FROM Assignments")
assignments = cursor.fetchall()

for i in range(1, 1000):
    #Извлекаем дз и считаем время на сдачу
    assignment_id, start_date, end_date = random.choice(assignments)
    delta_days = (end_date - start_date).days
    submission_date = end_date - timedelta(days=random.randint(1, delta_days + 1))

    #Выбираем студентов, которым задано дз
    cursor.execute("SELECT student_id FROM Students_Subject WHERE subject_id = (SELECT subject_id FROM Assignments WHERE assignment_id = %s)", (assignment_id,))
    available_students = cursor.fetchall()
    available_students = [student[0] for student in available_students]

    #Номер предмета 
    cursor.execute("SELECT subject_id FROM Assignments WHERE assignment_id = %s", (assignment_id,))
    subject_id = cursor.fetchone()[0]

    #Выбираем экспертов, способных проверять дз
    cursor.execute("SELECT expert_id FROM Experts WHERE subject_id = %s", (subject_id,))
    available_experts = cursor.fetchall()
    available_experts = [expert[0] for expert in available_experts]

    #Заполняем проверенные дз
    if available_students and available_experts:
        selected_student = random.choice(available_students)
        selected_expert = random.choice(available_experts)

        cursor.execute(
            "INSERT INTO Submitted_Assignments (assignment_id, student_id, expert_id, submission_date, grade, previous_submission_id, corrected_by_submission_id) VALUES (%s, %s, %s, %s, %s, %s, %s)",

            (assignment_id, selected_student, selected_expert, submission_date, np.random.randint(1, 11), 0, None))

# Фиксация изменений и закрытие соединения
connection.commit()
cursor.close()
connection.close()


