-- Таблица предметы
create table if not exists Subjects (
	subject_id serial primary key,
	title varchar(50) not null,
	description text
);

-- таблица ученики 
create table if not exists Students (
	student_id serial primary key,
	name varchar(50) not null,
	surname varchar(50) not null,
	social_network varchar(100) not null
);

-- таблица эксперты 
create table if not exists Experts (
	expert_id serial primary key,
	subject_id integer references Subjects(subject_id),
	name varchar(50) not null,
	surname varchar(50) not null,
	social_network varchar(100) not null
);

-- таблица с заданными дз
create table if not exists Assignments (
	assignment_id serial primary key,
	subject_id integer references Subjects(subject_id),
	title varchar(150) not null,
	start_date timestamp,
	end_date timestamp not null
);

-- таблица со сданными дз
create table if not exists Submitted_Assignments (
	submitted_id serial primary key,
	assignment_id integer references Assignments(assignment_id),
	student_id integer references Students(student_id),
	expert_id integer references Experts(expert_id),
	submission_date timestamptz not null,
	grade integer,
	
	previous_submission_id integer,
	corrected_by_submission_id integer
	);
	
-- связь заданий и экспертов
create table if not exists Assignments_Experts (
	unique_id serial primary key,
	assignment_id integer references Assignments(assignment_id),
	expert_id integer references Experts(expert_id)
);

-- связь учеников и предметовsubmission_date
create table if not exists Students_Subject (
	unique_id serial primary key,
	student_id integer references Students(student_id),
	subject_id integer references Subjects(subject_id)
);