-- 1) студенты и их средние оценки 

select s.name || ' ' || s.surname as name, sb.title as subject,  avg(sa.grade) as grade
from students s
join submitted_assignments sa on s.student_id = sa.student_id
join assignments a on sa.assignment_id = a.assignment_id
join subjects sb on a.assignment_id = sb.subject_id
group by s.student_id, sb.title
order by grade desc;

-- 2) эксперты, которые проверили больше 1 работы за февраль 

select e.name || ' ' || e.surname as name, count(*) as number_of_works
from experts e 
join submitted_assignments sa on e.expert_id = sa.expert_id
where sa.submission_date >= '2025-02-01' and sa.submission_date <= '2025-02-28'
group by e.expert_id
having count(*)>=2
order by number_of_works desc;

-- 3) Задания, которые заданы позже 2024 года, с просроченной сдачей

select a.title, s.name || ' ' || s.surname as name, sa.submission_date, a.end_date
from submitted_assignments sa 
join assignments a on sa.assignment_id = a.assignment_id
join students s on sa.student_id = s.student_id
where sa.submission_date >= a.end_date and a.assignment_id in 
	(select assignment_id from assignments where start_date >= '2024-01-01');

-- 4) Выбираем по 5 лучших учеников по оценкам в каждом предмете и выводим их ранг по каждому предмету 

with ranked_students as (
    select s.name || ' ' || s.surname as student_name, sb.title as subject, sa.grade,
        dense_rank() over (partition by a.subject_id order by sa.grade desc) as subject_rank
    from students s
    join submitted_assignments sa on s.student_id = sa.student_id 
    join assignments a on sa.assignment_id = a.assignment_id
    join subjects sb on a.subject_id = sb.subject_id
)
select student_name, subject, grade, subject_rank
from ranked_students
where subject_rank <= 5
order by subject, subject_rank;

-- 5) Эксперты, количество заданий, за которые каждый эксперт ответственный и количество проверенных заданий у данного эксперта 
select e.name || ' ' || e.surname as name, 
	(select count(*)
		from assignments_experts ae 
		where ae.expert_id = e.expert_id) as assigned_tasks,
	count(sa.submitted_id) as checked_tasks
from experts e
left join submitted_assignments sa on e.expert_id = sa.expert_id
group by e.expert_id 
order by checked_tasks;

-- 6) Статистика по предметам. Количество учеников, количество заданных заданий, количество сданных заданий. Таблица отсортирована по количеству сданных работ

select sb.title, count(distinct ss.student_id) as students_count, count(distinct a.assignment_id) as assignments_count, count(distinct sa.submitted_id) as submissions_count
from subjects sb
full join students_subject ss on sb.subject_id = ss.subject_id
full join assignments a on sb.subject_id = a.subject_id
full join submitted_assignments sa on a.assignment_id = sa.assignment_id
group by sb.subject_id
order by submissions_count desc;

-- 7) Анализ успеваемости учеников по предметам, сравниваем предыдущие оценки с текущими
with grades as (
	select s.name || ' ' || s.surname as name, sb.title as subject, a.title as assignment, sa.grade, 
		lag(sa.grade, 1) over (partition by s.student_id, sb.subject_id order by submission_date) as previous_grade
	from students s 
	join submitted_assignments sa on s.student_id = sa.student_id 
	join assignments a on sa.assignment_id = a.assignment_id
	join subjects sb on a.subject_id = sb.subject_id
)
select name, subject, assignment, grade, previous_grade
from grades
where previous_grade is not null;

-- 8) Эксперты с самой высокой оценкой, которые они выставляют. Выводим 5 экспертов посчету с 6 по убыванию

select e.name || ' ' || e.surname as name, avg(sa.grade) as given_grade
from experts e 
join submitted_assignments sa  on e.expert_id = sa.expert_id
group by e.expert_id
order by given_grade  desc
limit 5 offset 5;

-- 9) Предметы и ответственные за них эксперты 

select sb.title, count(ae.expert_id) as experts_count
from subjects sb
join experts e on sb.subject_id = e.subject_id
join assignments_experts ae on e.expert_id = ae.expert_id
group by sb.subject_id, sb.title
order by experts_count desc;

 -- 10) Пары учеников, у которых совпадет больше 1 предмета 

select s1.name || ' ' || s1.surname as student1, s2.name || ' ' || s2.surname as student2, count(*) as common_subjects_count
from students_subject ss1
join students_subject ss2 on ss1.subject_id = ss2.subject_id and ss1.student_id < ss2.student_id
join students s1 on ss1.student_id = s1.student_id
join students s2 on ss2.student_id = s2.student_id
group by s1.student_id, student1, s2.student_id, student2
having count(*) >= 2
order by common_subjects_count desc;

-- 11) Ученики, которые сдали работу несколько раз

select s.name || ' ' || s.surname as name, a.title as assignment_title, count(sa.submitted_id) as number 
from submitted_assignments sa 
join students s on sa.student_id = s.student_id
join assignments a on sa.assignment_id = a.assignment_id
where sa.previous_submission_id != 0
group by sa.student_id, s.name, s.surname, a.title
having count(sa.submitted_id) >= 1;
