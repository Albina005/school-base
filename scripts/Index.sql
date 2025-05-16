-- Создание индекса для талицы со сданными дз
-- Индексы для поиска заданных дз и студентов

create index if not exists ind_sub_ass_ass_id on Submitted_Assignments(assignment_id);
create index if not exists ind_sub_ass_stud_id on Submitted_Assignments(student_id);

explain analyze
select * 
from Submitted_Assignments
where student_id = 1;

explain analyze
select *
from Submitted_Assignments
where assignment_id = 1;

-- Создание индексов для таблицы с заданиями, за котороые ответствунны эксперты 

create index if not exists ind_as_exp on Assignments_Experts(expert_id);

explain analyze
select *
from Assignments_Experts
where expert_id = 1;
