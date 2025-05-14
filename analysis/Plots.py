import numpy as np
import psycopg2
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
from datetime import datetime, timedelta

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

# Гипотеза 1: Студенты чаще сдают домашние задания ближе к дедлайну
# Извлечение данных о сданных заданиях и дедлайнах
query1 = """
SELECT 
    (a.end_date - sa.submission_date) AS delta, 
    COUNT(sa.assignment_id) AS submission_count
FROM Assignments a
JOIN Submitted_Assignments sa ON a.assignment_id = sa.assignment_id
WHERE (a.end_date > sa.submission_date)
GROUP BY delta
ORDER BY delta;
"""
cursor.execute(query1)
data1 = cursor.fetchall()
df_deadline = pd.DataFrame(data1, columns=['delta', 'submission_count'])

# Переходим к построению графика 1
plt.figure(figsize=(10, 6))
sns.barplot(x=df_deadline['delta'].dt.days, y=df_deadline['submission_count'], color='skyblue')
plt.title('Количество сданных домашних заданий по количеству дней до дедлайна')
plt.xlabel('Дни до дедлайна')
plt.ylabel('Количество сданных заданий')
plt.xlim(0, 8)
plt.xticks( rotation=45)
plt.grid(axis='y')
plt.show()

# Гипотеза 2: Чем больше экспертов, тем выше процент сданных заданий
# Извлечение данных о количестве экспертов по заданиям
query2 = """
SELECT 
    a.assignment_id,
    COUNT(ae.expert_id) AS expert_count,
    COUNT(sa.submitted_id) AS submitted_count
FROM Assignments a
JOIN Assignments_Experts ae ON a.assignment_id = ae.assignment_id
JOIN Submitted_Assignments sa ON a.assignment_id = sa.assignment_id
GROUP BY a.assignment_id
ORDER BY expert_count;
"""
cursor.execute(query2)
data2 = cursor.fetchall()
df_experts = pd.DataFrame(data2, columns=['assignment_id', 'expert_count', 'submitted_count'])

# Переходим к построению графика 2 с использованием графика точек
plt.figure(figsize=(10, 6))
sns.stripplot(x=df_experts['expert_count'], y=df_experts['submitted_count'], color='lightgreen', alpha=0.7, size=8)
plt.title('Количество экспертов по заданиям и количество сданных заданий')
plt.xlabel('Количество экспертов')
plt.ylabel('Количество сданных заданий')
plt.xticks(rotation=45)
plt.grid(axis='y')
plt.show()

# Гипотеза 3: Студенты, занимающиеся на курсах, связанных с ОГЭ и ЕГЭ выполняют больше домашних заданий
query3 = """
SELECT 
    sub.title AS course, 
    COUNT(sa.assignment_id) AS submission_count
FROM Assignments a
JOIN Subjects sub ON a.subject_id = sub.subject_id 
JOIN Submitted_Assignments sa ON a.assignment_id = sa.assignment_id
GROUP BY sub.title;
"""

cursor.execute(query3)
data_3 = cursor.fetchall()

df_3 = pd.DataFrame(data_3, columns=['course', 'submission_count'])

courses = df_3['course']
counts = df_3['submission_count']

# Построение круговой диаграммы
plt.figure(figsize=(8, 8))
plt.pie(counts, labels=courses, autopct='%1.1f%%', colors=sns.color_palette("pastel"))
plt.title('Процент выполнения домашних заданий по курсам\n')
plt.axis('equal')
plt.show()

# Закрываем соединение с базой данных
cursor.close()
connection.close()
