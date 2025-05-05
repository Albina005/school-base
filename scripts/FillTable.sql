-- Вставка предметов

INSERT INTO Subjects (title, description) VALUES
('Математика (ОГЭ)', 'Подготовка к ОГЭ: алгебра, геометрия, практические задачи.'),
('Русский язык (ОГЭ)', 'Грамматика, изложение, сочинение – подготовка к обязательному экзамену.'),
('Физика (ОГЭ)', 'Основы механики, термодинамики и электродинамики для сдачи ОГЭ.'),
('Химия (ОГЭ)', 'Теория и решение задач по неорганической и органической химии.'),
('Биология (ОГЭ)', 'Подготовка по разделам: ботаника, зоология, анатомия человека.'),
('Обществознание (ОГЭ)', 'Основы права, экономики и политики в рамках экзамена.'),
('Английский язык (ОГЭ)', 'Аудирование, чтение, грамматика и письмо для ОГЭ.'),
('Математика (профильный ЕГЭ)', 'Углубленная подготовка: алгебра, матанализ, геометрия, задачи с параметрами.'),
('Математика (базовый ЕГЭ)', 'Подготовка к обязательному экзамену для тех, кто не сдает профиль.'),
('Русский язык (ЕГЭ)', 'Сочинение, тестовая часть, работа с текстом для высокого балла.'),
('Физика (ЕГЭ)', 'Решение сложных задач по механике, оптике, квантовой физике.'),
('Химия (ЕГЭ)', 'Органическая и неорганическая химия, расчетные задачи.'),
('Биология (ЕГЭ)', 'Генетика, эволюция, анатомия – полный курс для ЕГЭ.'),
('Обществознание (ЕГЭ)', 'Подробный разбор тем: экономика, право, социология.'),
('Английский язык (ЕГЭ)', 'Эссе, устная часть, сложные грамматические конструкции.'),
('Информатика (ЕГЭ)', 'Программирование на Python, алгоритмы, логические задачи.'),
('История (ЕГЭ)', 'Анализ событий, работа с датами, историческое сочинение.'),
('Олимпиадная математика', 'Задачи повышенной сложности для участников олимпиад.'),
('Программирование (Python)', 'Основы кодинга для начинающих и подготовка к ЕГЭ по информатике.');


--Вставка учеников

INSERT INTO students (name, surname, social_network) VALUES
('Rupert', 'Appleyard', 'https://vk.com/rupert_appleyard'),
('Bogart', 'Towl', 'https://vk.com/bogart_towl'),
('Vevay', 'Scown', 'https://vk.com/vevay_scown'),
('Stanford', 'Britland', 'https://vk.com/stanford_britland'),
('Revkah', 'Downham', 'https://vk.com/revkah_downham'),
('Billye', 'Allom', 'https://vk.com/billye_allom'),
('Halsey', 'Abrahamsson', 'https://vk.com/halsey_abrahamsson'),
('Prudi', 'Janoschek', 'https://vk.com/prudi_janoschek'),
('Kelsy', 'Brevetor', 'https://vk.com/kelsy_brevetor'),
('Friedrich', 'Quinney', 'https://vk.com/friedrich_quinney'),
('Del', 'Rottgers', 'https://vk.com/del_rottgers'),
('Anselm', 'Eldrett', 'https://vk.com/anselm_eldrett'),
('Merl', 'Fanthome', 'https://vk.com/merl_fanthome'),
('Nathan', 'Marriott', 'https://vk.com/nathan_marriott'),
('Abdel', 'Gordge', 'https://vk.com/abdel_gordge'),
('Jerrine', 'Pitson', 'https://vk.com/jerrine_pitson'),
('Marcellina', 'Lewzey', 'https://vk.com/marcellina_lewzey'),
('Garik', 'Ayshford', 'https://vk.com/garik_ayshford'),
('Dody', 'Lawland', 'https://vk.com/dody_lawland'),
('Filberte', 'Quiney', 'https://vk.com/filberte_quiney'),
('Ivette', 'Noades', 'https://vk.com/ivette_noades'),
('Sherwin', 'Stuehmeier', 'https://vk.com/sherwin_stuehmeier'),
('Rowen', 'Clewer', 'https://vk.com/rowen_clewer'),
('Preston', 'Dakhno', 'https://vk.com/preston_dakhno'),
('Gerhardine', 'Loker', 'https://vk.com/gerhardine_loker'),
('Helene', 'Pavlenkov', 'https://vk.com/helene_pavlenkov'),
('Demeter', 'Novik', 'https://vk.com/demeter_novik'),
('Jeremias', 'Queen', 'https://vk.com/jeremias_queen'),
('Mellie', 'Dykes', 'https://vk.com/mellie_dykes'),
('Joscelin', 'Sercombe', 'https://vk.com/joscelin_sercombe'),
('Lynsey', 'Ferrino', 'https://vk.com/lynsey_ferrino'),
('Thelma', 'Yelding', 'https://vk.com/thelma_yelding'),
('Ethyl', 'Aitken', 'https://vk.com/ethyl_aitken'),
('Brittni', 'Blood', 'https://vk.com/brittni_blood'),
('Ibbie', 'Lilloe', 'https://vk.com/ibbie_lilloe'),
('Griselda', 'Snead', 'https://vk.com/griselda_snead'),
('Cherry', 'McRobbie', 'https://vk.com/cherry_mcrobbie'),
('Alexandro', 'Stoyle', 'https://vk.com/alexandro_stoyle'),
('Donna', 'Wroe', 'https://vk.com/donna_wroe'),
('Ancell', 'Mauchlen', 'https://vk.com/ancell_mauchlen'),
('Sim', 'Moorton', 'https://vk.com/sim_moorton'),
('Whitby', 'Tomaello', 'https://vk.com/whitby_tomaello'),
('Lorilyn', 'Ramsby', 'https://vk.com/lorilyn_ramsby'),
('Allyson', 'Watling', 'https://vk.com/allyson_watling'),
('Daisie', 'Trudgian', 'https://vk.com/daisie_trudgian'),
('Lacee', 'Tatlock', 'https://vk.com/lacee_tatlock'),
('Gothart', 'Leftridge', 'https://vk.com/gothart_leftridge'),
('Lu', 'Sarfat', 'https://vk.com/lu_sarfat'),
('Xenia', 'Legion', 'https://vk.com/xenia_legion'),
('Kevan', 'Muckian', 'https://vk.com/kevan_muckian'),
('Cissiee', 'Danelut', 'https://vk.com/cissiee_danelut'),
('Glendon', 'Boseley', 'https://vk.com/glendon_boseley'),
('Crichton', 'Barbrook', 'https://vk.com/crichton_barbrook'),
('Averell', 'Petracchi', 'https://vk.com/averell_petracchi'),
('Arne', 'Janway', 'https://vk.com/arne_janway'),
('Lyndsey', 'Slark', 'https://vk.com/lyndsey_slark'),
('Cairistiona', 'Lowis', 'https://vk.com/cairistiona_lowis'),
('Monika', 'Marlow', 'https://vk.com/monika_marlow'),
('Frederic', 'Tomaschke', 'https://vk.com/frederic_tomaschke'),
('Elinor', 'Tuminelli', 'https://vk.com/elinor_tuminelli'),
('Bessy', 'Tonkinson', 'https://vk.com/bessy_tonkinson'),
('Vania', 'Zecchii', 'https://vk.com/vania_zecchii'),
('Roshelle', 'Danilovic', 'https://vk.com/roshelle_danilovic'),
('Shea', 'Lindfors', 'https://vk.com/shea_lindfors'),
('Pearce', 'Arpin', 'https://vk.com/pearce_arpin'),
('George', 'Kinsley', 'https://vk.com/george_kinsley'),
('Monty', 'Howlings', 'https://vk.com/monty_howlings'),
('Min', 'Vass', 'https://vk.com/min_vass'),
('Merill', 'Noar', 'https://vk.com/merill_noar'),
('Marcello', 'Lanphere', 'https://vk.com/marcello_lanphere'),
('Clint', 'Mitchley', 'https://vk.com/clint_mitchley'),
('Normy', 'Kincey', 'https://vk.com/normy_kincey'),
('Evelyn', 'Horder', 'https://vk.com/evelyn_horder'),
('Cally', 'Meadmore', 'https://vk.com/cally_meadmore'),
('Cherianne', 'Deeson', 'https://vk.com/cherianne_deeson'),
('Tan', 'Cripin', 'https://vk.com/tan_cripin'),
('Rosana', 'Light', 'https://vk.com/rosana_light'),
('Gwen', 'McCreery', 'https://vk.com/gwen_mccreery'),
('Wildon', 'Mayes', 'https://vk.com/wildon_mayes'),
('Lief', 'Steggles', 'https://vk.com/lief_steggles'),
('Anthiathia', 'Phillp', 'https://vk.com/anthiathia_phillp'),
('Isa', 'Baldrick', 'https://vk.com/isa_baldrick'),
('Constanta', 'Toffanini', 'https://vk.com/constanta_toffanini'),
('Hilary', 'Cacacie', 'https://vk.com/hilary_cacacie'),
('Gusta', 'Watson', 'https://vk.com/gusta_watson'),
('Dan', 'Wilton', 'https://vk.com/dan_wilton'),
('Udall', 'Poulston', 'https://vk.com/udall_poulston'),
('Justine', 'Corss', 'https://vk.com/justine_corss'),
('Micheline', 'Coker', 'https://vk.com/micheline_coker'),
('Pavia', 'Balf', 'https://vk.com/pavia_balf'),
('Rayna', 'Praundl', 'https://vk.com/rayna_praundl'),
('Louise', 'Manser', 'https://vk.com/louise_manser'),
('Rivalee', 'Ivanyushin', 'https://vk.com/rivalee_ivanyushin'),
('Nataline', 'Flatte', 'https://vk.com/nataline_flatte'),
('Larine', 'Adelman', 'https://vk.com/larine_adelman'),
('Bogey', 'Chilton', 'https://vk.com/bogey_chilton'),
('Huntley', 'MacLaig', 'https://vk.com/huntley_maclaig'),
('Brigitta', 'Yakuntzov', 'https://vk.com/brigitta_yakuntzov'),
('Katrinka', 'Hainge', 'https://vk.com/katrinka_hainge'),
('Ruthanne', 'Brixey', 'https://vk.com/ruthanne_brixey');

--Вставка экспертов

INSERT INTO Experts (subject_id, name, surname, social_network) VALUES
(1, 'John', 'Smith', 'https://vk.com/john_smith'),
(2, 'Emily', 'Johnson', 'https://vk.com/emily_johnson'),
(3, 'Michael', 'Williams', 'https://vk.com/michael_williams'),
(4, 'Sarah', 'Brown', 'https://vk.com/sarah_brown'),
(5, 'David', 'Jones', 'https://vk.com/david_jones'),
(6, 'Jessica', 'Miller', 'https://vk.com/jessica_miller'),
(7, 'Robert', 'Davis', 'https://vk.com/robert_davis'),
(8, 'Jennifer', 'Garcia', 'https://vk.com/jennifer_garcia'),
(9, 'William', 'Rodriguez', 'https://vk.com/william_rodriguez'),
(10, 'Elizabeth', 'Wilson', 'https://vk.com/elizabeth_wilson'),
(11, 'James', 'Martinez', 'https://vk.com/james_martinez'),
(12, 'Olivia', 'Anderson', 'https://vk.com/olivia_anderson'),
(13, 'Daniel', 'Taylor', 'https://vk.com/daniel_taylor'),
(14, 'Sophia', 'Thomas', 'https://vk.com/sophia_thomas'),
(15, 'Christopher', 'Hernandez', 'https://vk.com/christopher_hernandez'),
(16, 'Ava', 'Moore', 'https://vk.com/ava_moore'),
(17, 'Matthew', 'Martin', 'https://vk.com/matthew_martin'),
(18, 'Isabella', 'Jackson', 'https://vk.com/isabella_jackson'),
(19, 'Andrew', 'Thompson', 'https://vk.com/andrew_thompson'),
(1, 'Joseph', 'White', 'https://vk.com/joseph_white'),
(2, 'Mia', 'Lopez', 'https://vk.com/mia_lopez'),
(3, 'Ryan', 'Lee', 'https://vk.com/ryan_lee'),
(4, 'Charlotte', 'Clark', 'https://vk.com/charlotte_clark'),
(5, 'Nicholas', 'Lewis', 'https://vk.com/nicholas_lewis'),
(6, 'Amelia', 'Robinson', 'https://vk.com/amelia_robinson'),
(7, 'Anthony', 'Walker', 'https://vk.com/anthony_walker'),
(8, 'Harper', 'Hall', 'https://vk.com/harper_hall'),
(9, 'Jonathan', 'Allen', 'https://vk.com/jonathan_allen'),
(10, 'Evelyn', 'Young', 'https://vk.com/evelyn_young'),
(11, 'Joshua', 'King', 'https://vk.com/joshua_king'),
(12, 'Abigail', 'Wright', 'https://vk.com/abigail_wright'),
(13, 'Kevin', 'Scott', 'https://vk.com/kevin_scott'),
(14, 'Ella', 'Green', 'https://vk.com/ella_green'),
(15, 'Thomas', 'Baker', 'https://vk.com/thomas_baker'),
(16, 'Scarlett', 'Adams', 'https://vk.com/scarlett_adams'),
(17, 'Brian', 'Nelson', 'https://vk.com/brian_nelson'),
(18, 'Victoria', 'Carter', 'https://vk.com/victoria_carter'),
(19, 'Steven', 'Mitchell', 'https://vk.com/steven_mitchell'),
(1, 'Emma', 'Perez', 'https://vk.com/emma_perez'),
(2, 'Timothy', 'Roberts', 'https://vk.com/timothy_roberts'),
(3, 'Madison', 'Turner', 'https://vk.com/madison_turner'),
(4, 'Richard', 'Phillips', 'https://vk.com/richard_phillips'),
(5, 'Lily', 'Campbell', 'https://vk.com/lily_campbell'),
(6, 'Benjamin', 'Parker', 'https://vk.com/benjamin_parker'),
(7, 'Grace', 'Evans', 'https://vk.com/grace_evans'),
(8, 'Samuel', 'Edwards', 'https://vk.com/samuel_edwards'),
(9, 'Chloe', 'Collins', 'https://vk.com/chloe_collins'),
(10, 'Nathan', 'Stewart', 'https://vk.com/nathan_stewart'),
(11, 'Zoey', 'Sanchez', 'https://vk.com/zoey_sanchez'),
(12, 'Brandon', 'Morris', 'https://vk.com/brandon_morris'),
(13, 'Hannah', 'Rogers', 'https://vk.com/hannah_rogers'),
(14, 'Alexander', 'Reed', 'https://vk.com/alexander_reed'),
(15, 'Avery', 'Cook', 'https://vk.com/avery_cook');

-- Вставка заданных дз

INSERT INTO Assignments (subject_id, title, start_date, end_date) VALUES
-- Математика (ОГЭ) - subject_id 1
(1, 'Решение квадратных уравнений', '2024-01-10 09:00:00', '2024-01-17 23:59:00'),
(1, 'Задачи на прогрессии', '2024-01-15 09:00:00', '2024-01-20 23:59:00'),
(1, 'Геометрические задачи на окружности', '2024-01-22 09:00:00', '2024-01-28 23:59:00'),
(1, 'Тригонометрические преобразования', '2024-02-05 09:00:00', '2024-02-09 23:59:00'),

-- Русский язык (ОГЭ) - subject_id 2
(2, 'Анализ текста: средства выразительности', '2024-01-11 09:00:00', '2024-01-18 23:59:00'),
(2, 'Сочинение-рассуждение по предложенному тексту', '2024-01-16 09:00:00', '2024-01-22 23:59:00'),
(2, 'Орфографический анализ слов', '2024-02-01 09:00:00', '2024-02-06 23:59:00'),

-- Физика (ОГЭ) - subject_id 3
(3, 'Решение задач на законы Ньютона', '2024-01-12 09:00:00', '2024-01-19 23:59:00'),
(3, 'Расчет электрических цепей', '2024-01-18 09:00:00', '2024-01-23 23:59:00'),
(3, 'Лабораторная работа по термодинамике', '2024-02-07 09:00:00', '2024-02-13 23:59:00'),

-- Химия (ОГЭ) - subject_id 4
(4, 'Составление уравнений реакций', '2024-01-09 09:00:00', '2024-01-16 23:59:00'),
(4, 'Решение задач на молярную массу', '2024-01-17 09:00:00', '2024-01-22 23:59:00'),
(4, 'Окислительно-восстановительные реакции', '2024-02-08 09:00:00', '2024-02-14 23:59:00'),

-- Биология (ОГЭ) - subject_id 5
(5, 'Строение клетки: сравнительный анализ', '2024-01-10 09:00:00', '2024-01-17 23:59:00'),
(5, 'Решение генетических задач', '2024-01-19 09:00:00', '2024-01-24 23:59:00'),
(5, 'Анатомия человека: системы органов', '2024-02-09 09:00:00', '2024-02-15 23:59:00'),

-- Обществознание (ОГЭ) - subject_id 6
(6, 'Эссе на тему "Гражданское общество"', '2024-01-11 09:00:00', '2024-01-18 23:59:00'),
(6, 'Анализ экономических систем', '2024-01-22 09:00:00', '2024-01-27 23:59:00'),
(6, 'Права и обязанности гражданина РФ', '2024-02-12 09:00:00', '2024-02-18 23:59:00'),

-- Английский язык (ОГЭ) - subject_id 7
(7, 'Письмо другу (формат ОГЭ)', '2024-01-15 09:00:00', '2024-01-22 23:59:00'),
(7, 'Аудирование с заданиями', '2024-01-23 09:00:00', '2024-01-28 23:59:00'),
(7, 'Грамматический тест: времена глаголов', '2024-02-14 09:00:00', '2024-02-20 23:59:00'),

-- Математика (профильный ЕГЭ) - subject_id 8
(8, 'Задачи с параметрами', '2024-01-16 09:00:00', '2024-01-23 23:59:00'),
(8, 'Стереометрические задачи', '2024-01-24 09:00:00', '2024-01-29 23:59:00'),
(8, 'Производная и ее приложения', '2024-02-15 09:00:00', '2024-02-21 23:59:00'),
(8, 'Комплексные числа', '2024-03-01 09:00:00', '2024-03-05 23:59:00'),

-- Математика (базовый ЕГЭ) - subject_id 9
(9, 'Практические задачи на проценты', '2024-01-17 09:00:00', '2024-01-24 23:59:00'),
(9, 'Геометрические задачи базового уровня', '2024-01-25 09:00:00', '2024-01-30 23:59:00'),
(9, 'Статистика и теория вероятностей', '2024-02-16 09:00:00', '2024-02-22 23:59:00'),

-- Русский язык (ЕГЭ) - subject_id 10
(10, 'Сочинение ЕГЭ по тексту К. Паустовского', '2024-01-18 09:00:00', '2024-01-25 23:59:00'),
(10, 'Тестовая часть: нормы речи', '2024-01-29 09:00:00', '2024-02-02 23:59:00'),
(10, 'Анализ средств выразительности', '2024-02-19 09:00:00', '2024-02-25 23:59:00'),
(10, 'Орфоэпический минимум', '2024-03-04 09:00:00', '2024-03-08 23:59:00'),

-- Физика (ЕГЭ) - subject_id 11
(11, 'Квантовая физика: задачи на фотоэффект', '2024-01-19 09:00:00', '2024-01-26 23:59:00'),
(11, 'Термодинамика: циклы Карно', '2024-01-30 09:00:00', '2024-02-04 23:59:00'),
(11, 'Электромагнитные колебания', '2024-02-20 09:00:00', '2024-02-26 23:59:00'),

-- Химия (ЕГЭ) - subject_id 12
(12, 'Органическая химия: цепочки превращений', '2024-01-22 09:00:00', '2024-01-29 23:59:00'),
(12, 'Расчетные задачи на смеси', '2024-02-01 09:00:00', '2024-02-06 23:59:00'),
(12, 'Электрохимические процессы', '2024-02-21 09:00:00', '2024-02-27 23:59:00'),

-- Биология (ЕГЭ) - subject_id 13
(13, 'Молекулярная биология: ДНК, РНК', '2024-01-23 09:00:00', '2024-01-30 23:59:00'),
(13, 'Эволюционная теория: доказательства', '2024-02-05 09:00:00', '2024-02-10 23:59:00'),
(13, 'Физиология человека: нервная система', '2024-02-22 09:00:00', '2024-02-28 23:59:00'),

-- Обществознание (ЕГЭ) - subject_id 14
(14, 'Эссе по экономике: "Рынок труда"', '2024-01-24 09:00:00', '2024-01-31 23:59:00'),
(14, 'Анализ правовых ситуаций', '2024-02-06 09:00:00', '2024-02-11 23:59:00'),
(14, 'Социологическое исследование', '2024-02-26 09:00:00', '2024-03-03 23:59:00'),

-- Английский язык (ЕГЭ) - subject_id 15
(15, 'Эссе "Современные технологии"', '2024-01-25 09:00:00', '2024-02-01 23:59:00'),
(15, 'Устная часть: описание фото', '2024-02-07 09:00:00', '2024-02-12 23:59:00'),
(15, 'Грамматика: условные предложения', '2024-02-27 09:00:00', '2024-03-04 23:59:00'),

-- Информатика (ЕГЭ) - subject_id 16
(16, 'Программирование: обработка массивов', '2024-01-26 09:00:00', '2024-02-02 23:59:00'),
(16, 'Логические задачи и таблицы истинности', '2024-02-08 09:00:00', '2024-02-13 23:59:00'),
(16, 'Алгоритмы: поиск и сортировка', '2024-02-28 09:00:00', '2024-03-05 23:59:00'),
(16, 'Задачи на системы счисления', '2024-03-06 09:00:00', '2024-03-10 23:59:00'),

-- История (ЕГЭ) - subject_id 17
(17, 'Анализ периода: Эпоха Петра I', '2024-01-29 09:00:00', '2024-02-05 23:59:00'),
(17, 'Историческое сочинение по XIX веку', '2024-02-09 09:00:00', '2024-02-14 23:59:00'),
(17, 'Работа с исторической картой', '2024-03-01 09:00:00', '2024-03-07 23:59:00'),

-- Олимпиадная математика - subject_id 18
(18, 'Комбинаторные задачи', '2024-01-30 09:00:00', '2024-02-06 23:59:00'),
(18, 'Теория чисел: делимость', '2024-02-12 09:00:00', '2024-02-17 23:59:00'),
(18, 'Геометрия: нестандартные подходы', '2024-03-04 09:00:00', '2024-03-10 23:59:00'),

-- Программирование (Python) - subject_id 19
(19, 'Создание калькулятора на Python', '2024-01-31 09:00:00', '2024-02-07 23:59:00'),
(19, 'ООП: классы и объекты', '2024-02-13 09:00:00', '2024-02-18 23:59:00'),
(19, 'Работа с API: запросы к серверу', '2024-03-05 09:00:00', '2024-03-11 23:59:00'),
(19, 'Алгоритмы: рекурсивные функции', '2024-03-07 09:00:00', '2024-03-11 23:59:00');

-- Математика (ОГЭ) - subject_id 1
INSERT INTO Assignments (subject_id, title, start_date, end_date)
VALUES
(1, 'Решение квадратных уравнений', '2025-06-01 09:00:00', '2025-06-05 23:59:00'),
(1, 'Задачи на прогрессии', '2025-06-03 09:00:00', '2025-06-08 23:59:00'),
(1, 'Геометрические задачи на окружности', '2025-06-10 09:00:00', '2025-06-15 23:59:00'),
(1, 'Тригонометрические преобразования', '2025-06-17 09:00:00', '2025-06-22 23:59:00'),
(1, 'Задачи на вероятность', '2025-06-20 09:00:00', '2025-06-25 23:59:00');

-- Заполнение с помощью питона таблицы связи
-- Assignments_Experts

-- Заполнение с помощью питона 
-- Submitted_Assignments

-- Дополнение для тестов
INSERT INTO submitted_assignments 
    (assignment_id, student_id, expert_id, submission_date, grade, previous_submission_id, corrected_by_submission_id)
VALUES
    -- Для assignment_id = 63 (2 работы)
    (63, 1, 5, '2024-06-10 14:30:00+03', 5, 0, 305),
    (63, 2, 5, '2024-06-11 15:45:00+03', 7, 0, 306),
    
    -- Для assignment_id = 64 (3 работы)
    (64, 3, 6, '2024-06-12 10:20:00+03', 9, 0, 307),
    (64, 4, 6, '2024-06-13 11:35:00+03', 1, 0, 308), 
    (64, 5, 6, '2024-06-14 09:15:00+03', 6, 0, 309),
    
    -- Для assignment_id = 65 (2 работы)
    (65, 6, 7, '2024-06-15 16:10:00+03', 8, 0, 310),
    (65, 7, 7, '2024-06-16 13:25:00+03', 7, 0, 311),
    
    -- Для assignment_id = 66 (3 работы)
    (66, 8, 8, '2024-06-17 14:50:00+03', 6, 0, 312),
    (66, 9, 8, '2024-06-18 12:05:00+03', 3, 0, 313),
    (66, 10, 8, '2024-06-19 10:30:00+03', 1, 0, 314),
    
    -- Для assignment_id = 67 (2 работы)
    (67, 11, 9, '2024-06-20 17:15:00+03', 7, 0, 315),
    (67, 12, 9, '2024-06-21 08:40:00+03', 5, 0, 316);

-- Заполнение с помощью питона 
-- Students_Subject

