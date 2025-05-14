create or replace function number_students()
returns trigger as $$
declare 
    value int; 
    title text;
begin 
    select count(*), s.title into value, title 
    from Students_Subject as ss
    join Subjects as s on s.subject_id = ss.subject_id
    where ss.subject_id = new.subject_id
    group by s.title;

    if value > 100 then 
        raise notice 'Достигнуто максимальное количество студентов для этого предмета';
		return null; 
    else 
        raise notice 'Количество человек на курсе % составляет %', title, value;
		return new; 
    end if; 
end;
$$ language plpgsql;

create or replace trigger add_puple 
before insert on Students_Subject 
for each row 
execute function number_students();

INSERT INTO Students_Subject (student_id, subject_id)
VALUES (3, 2);

create or replace function no_dublicates()
returns trigger as $$
declare 
    puple text;
    course text;
begin
    if exists(
        select 1 
        from Students_Subject
        where student_id = new.student_id and subject_id = new.subject_id
    ) then
        select st.surname, s.title into puple, course
        from Students_Subject as ss
        join Students as st on st.student_id = ss.student_id
        join Subjects as s on ss.subject_id = s.subject_id 
        where ss.student_id = new.student_id and ss.subject_id = new.subject_id;

        raise notice 'Ученик % уже записан на курс %', puple, course;
        return null;
    else 
        raise notice 'Успешно добавлено';
        return new;
    end if;  
end;
$$ language plpgsql;

create or replace trigger check_duplicates
before insert on Students_Subject
for each row
execute function no_dublicates();

INSERT INTO Students_Subject (student_id, subject_id)
VALUES (2, 2);

create or replace function check_ass_date()
returns trigger as $$
begin 
    if new.end_date < new.start_date or new.end_date < current_timestamp then 
        raise notice 'Дата окончания раньше даты начала';
        return null;
    end if;
    return new;
end;
$$ language plpgsql;

create or replace trigger check_dates
before insert on Assignments
for each row
execute function check_ass_date();

INSERT INTO Assignments (subject_id, title, start_date, end_date) VALUES
(1, 'Решение квадратных уравнений', '2024-01-10 09:00:00', '2024-01-17 23:59:00');

create or replace function set_corr_sub_id()
returns trigger as $$
begin 
    if new.corrected_by_submission_id is null then 
        new.corrected_by_submission_id := new.submitted_id;
    end if;
    return new;
end;
$$ language plpgsql;

create trigger set_corr_sub_id_trigger
before insert on Submitted_Assignments
for each row
execute function set_corr_sub_id();


