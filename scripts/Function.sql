-- Процедура добавления дз и назначения рандомных экспертов из этого предмета 

create or replace procedure add_assignment(
    sub_id int, 
    title_sb varchar(150), 
    deadline timestamp, 
    number_exp int default 3) as $$
declare 
    ass_id int;
    ex record;
begin
    insert into Assignments(subject_id, title, start_date, end_date)
    values (sub_id, title_sb, now(), deadline)
    returning assignment_id into ass_id;

    for ex in
        select expert_id
        from experts as e
        where subject_id = e.subject_id
        order by random()
        limit number_exp
    loop
        insert into Assignments_Experts(assignment_id, expert_id)
        values (ass_id, ex.expert_id);
    end loop;
end;
$$ language plpgsql;

call add_assignment(8, 'Планиметрия', '2025-09-15 07:00:00', 2);

select *
from assignments a;

select *
from Assignments_Experts;

-- Функция, считающая количество работ, проверенных экспертов в определенный срок

create or replace function number_checked(
  stud_id int, 
  first_date timestamp, 
  second_date timestamp
) returns int as $$
declare 
  num_works int;
begin 
  select count(*) into num_works
  from Submitted_Assignments sa
  where sa.expert_id = stud_id 
    and sa.submission_date >= first_date 
    and sa.submission_date <= second_date; 
  return num_works; 
end;
$$ language plpgsql;

select number_checked(5, '2024-06-01 00:00:00', '2024-07-01 00:00:00');

-- Количество времени, оставшегося до дедлайна 
create or replace function deadline(
    ass_id int
) returns interval as $$
declare
    end_time timestamp; 
begin 
    select a.end_date into end_time
    from assignments as a
    where a.assignment_id = ass_id; 

    if end_time is null then 
        raise notice 'Задание не найдено';
        return null;
    elsif end_time < now() then 
        raise notice 'Задание просрочено';
        return null;
    else 
        return end_time - now(); 
    end if;
end;
$$ language plpgsql;

select deadline(69);  
