-- Активные дз на текущий момент 
create or replace view ActiveAssignments as
select 
  a.assignment_id as id,
  a.title as title,
  s.title as subject,
  a.end_date as deadline
  (a.end_date::date - current_date) as days_remaning
  
  from Assignments a
  join Subjects s on a.subject_id = s.subject_id
  join Submitted_Assignments sa on a.assignment_id  = sa.assignment_id
  where a.end_date > current_timestamp
  group by a.assignment_id , a.title, s.title, a.end_date;
  
SELECT * FROM ActiveAssignments 
WHERE subject = 'Математика (ОГЭ)'
ORDER BY deadline;


-- Список студентов по каждому из предметов
create or replace view StudentsSubject as 
select 
  s.title as subject_title,
  st.student_id,
  st.name, 
  st.surname
from Students as st
join Students_Subject as ss on st.student_id = ss.student_id
join Subjects as s on ss.subject_id = s.subject_id
order by subject_title, st.surname, st.name;

select * from StudentsSubject;

