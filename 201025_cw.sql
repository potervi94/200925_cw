
-- -- Відділення (Departments)
-- -- ■ Ідентифікатор (Id). Унікальний ідентифікатор відділення.
-- -- ▷ Тип даних — int.
-- -- ▷ Автоприріст.
-- -- ▷ Не містить null-значення.
-- -- ▷ Первинний ключ.
-- -- ■ Корпус (Building). Номер корпусу, в якому знаходиться
-- -- відділення.
-- -- ▷ Тип даних — int.
-- -- ▷ Не містить null-значення.
-- -- ▷ Має бути в діапазоні від 1 до 5.
-- -- ■ Фінансування (Financing). Фонд фінансування відділення.
-- -- ▷ Тип даних для зберігання грошових значень.
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути менше, ніж 0.
-- -- ▷ Значення за замовчуванням — 0.
-- -- ■ Назва (Name). Назва відділення.
-- -- ▷ Тип даних — varchar(100).
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути порожньою.
-- -- ▷ Має бути унікальною
--
--
-- CREATE TABLE DEPARTMENTS (
-- 	DEPARTMENT_ID SERIAL NOT NULL PRIMARY KEY,
-- 	BUILDING INT NOT NULL CHECK(BUILDING BETWEEN 1 AND 5),
-- 	FINANCING INT  NOT NULL CHECK(FINANCING >= 0),
-- 	DEPARTMENT_NAME VARCHAR(100) NOT NULL UNIQUE
-- );
--
-- INSERT INTO DEPARTMENTS (BUILDING, FINANCING, DEPARTMENT_NAME) VALUES
-- (1, 500000, 'Кардіологія'),
-- (2, 350000, 'Неврологія'),
-- (3, 200000, 'Хірургія'),
-- (4, 150000, 'Терапія'),
-- (1, 400000, 'Педіатрія'),
-- (5, 180000, 'Ортопедія'),
-- (2, 250000, 'Акушерство та гінекологія');
--
-- SELECT *
-- FROM DEPARTMENTS;
-- -- ¾ Захворювання (Diseases)
-- -- ■ Ідентифікатор (Id). Унікальний ідентифікатор
-- -- захво-рювання.
-- -- ▷ Тип даних — int.
-- -- ▷ Автоприріст.
-- -- ▷ Не містить null-значення.
-- -- ▷ Первинний ключ.
-- -- ■ Назва (Name). Назва захворювання.
-- -- ▷ Тип даних — varchar(100).
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути порожньою.
-- -- ▷ Має бути унікальною.
-- -- ■ Ступінь тяжкості (Severity). Ступінь тяжкості захво-
-- -- рювання.
-- -- ▷ Тип даних — int.
-- -- ▷ Не містить null-значення.
-- -- Практичне завдання
-- -- 4
-- -- ▷ Не може бути менше, ніж 1.
-- -- ▷ Значення за замовчуванням — 1.
-- CREATE TABLE DISEASES(
-- 	ID SERIAL NOT NULL PRIMARY KEY,
-- 	NAME VARCHAR(100) NOT NULL CHECK(NAME != '') UNIQUE,
-- 	SEVERITY INT NOT NULL CHECK(SEVERITY >= 1) DEFAULT 1
-- );
--
--
-- INSERT INTO DISEASES (NAME, SEVERITY) VALUES
-- ('Грип', 2),
-- ('Пневмонія', 4),
-- ('Мігрень', 3),
-- ('Діабет', 5),
-- ('Гіпертонія', 3),
-- ('Астма', 4),
-- ('Бронхіт', 3),
-- ('Отит', 2),
-- ('Апендицит', 4),
-- ('Анемія', 3);
--
-- -- INSERT INTO DISEASES(NAME, SEVERITY)
-- -- VALUES ('Инсульт', 4);
--
-- SELECT *
-- FROM DISEASES;
--
--
-- -- ¾ Лікарі (Doctors)
-- -- ■ Ідентифікатор (Id). Унікальний ідентифікатор
-- -- лікаря.
-- -- ▷ Тип даних — int.
-- -- ▷ Автоприріст.
-- -- ▷ Не містить null-значення.
-- -- ▷ Первинний ключ.
-- -- ■ Ім’я (Name). Ім’я лікаря.
-- -- ▷ Тип даних — varchar(255).
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути порожнє.
-- -- ■ Телефон (Phone). Телефонний номер лікаря.
-- -- ▷ Тип даних — char(10).
-- -- ▷ Може містити null-значення.
-- -- ■ Ставка (Salary). Ставка лікаря.
-- -- ▷ Тип даних для зберігання грошових значень.
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути меншою або дорівнювати 0.
-- -- ■ Прізвище (Surname). Прізвище лікаря.
-- -- ▷ Тип даних — varchar(255).
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути порожнє
-- CREATE TABLE DOCTORS(
-- 	ID SERIAL NOT NULL  PRIMARY KEY,
-- 	NAME VARCHAR(255) NOT NULL CHECK(NAME != ''),
-- 	PHONE CHAR(10),
-- 	SALARY INT NOT NULL CHECK(SALARY > 0),
-- 	SURNAME VARCHAR(255) NOT NULL CHECK(SURNAME != '')
-- );
--
--
--
-- INSERT INTO DOCTORS (NAME, SURNAME, PHONE, SALARY) VALUES
-- ('Олег', 'Петренко', '0671234567', 25000),
-- ('Марина', 'Іванова', '0976543210', 27000),
-- ('Ігор', 'Савченко', '0502345678', 31000),
-- ('Олена', 'Коваленко', '0638765432', 29000),
-- ('Сергій', 'Бондар', '0931239876', 26000),
-- ('Наталія', 'Мельник', '0689988776', 24000),
-- ('Василь', 'Шевченко', '0661122334', 33000),
-- ('Інна', 'Ткаченко', '0954433221', 28000),
-- ('Павло', 'Григоренко', '0739988123', 27000),
-- ('Ірина', 'Данилюк', '0976655443', 30000),
-- ('Михайло', 'Кравець', '0507766554', 26000),
-- ('Світлана', 'Романюк', '0639988775', 29000),
-- ('Андрій', 'Литвин', '0678899001', 25000),
-- ('Катерина', 'Дорошенко', '0937788990', 31000),
-- ('Володимир', 'Сидоренко', '0965544332', 27000),
-- ('Тетяна', 'Мазур', '0503322119', 26000),
-- ('Богдан', 'Кучер', '0736655778', 30000),
-- ('Юлія', 'Поліщук', '0675544338', 24000),
-- ('Олександр', 'Зінченко', '0689988774', 31000),
-- ('Людмила', 'Остапчук', '0956677889', 27000),
-- ('Руслан', 'Гордієнко', '0637788995', 28000),
-- ('Ганна', 'Рибак', '0976677885', 29000),
-- ('Дмитро', 'Ковалишин', '0508899776', 32000),
-- ('Ілона', 'Павленко', '0933344557', 26000),
-- ('Ростислав', 'Терещенко', '0667788992', 25000),
-- ('Оксана', 'Луценко', '0978899007', 30000),
-- ('Мирослава', 'Жук', '0501122335', 27000),
-- ('Євген', 'Семенюк', '0683344556', 31000),
-- ('Аліна', 'Марченко', '0958899778', 26000),
-- ('Григорій', 'Панченко', '0635544331', 28000),
-- ('Дарина', 'Мороз', '0678899112', 27000),
-- ('Максим', 'Войтенко', '0506655443', 32000),
-- ('Ольга', 'Кириленко', '0937766554', 29000),
-- ('Артур', 'Дубровський', '0689988001', 24000),
-- ('Роман', 'Герасимчук', '0661122445', 31000),
-- ('Лариса', 'Білан', '0959988770', 25000),
-- ('Іван', 'Тимощук', '0633344112', 28000),
-- ('Софія', 'Кушнір', '0734455667', 29000),
-- ('Юрій', 'Дяченко', '0976655332', 31000),
-- ('Вероніка', 'Богач', '0507766889', 27000);
--
-- SELECT *
-- FROM DOCTORS;
-- -- ¾ Обстеження (Examinations)
-- -- ■ Ідентифікатор (Id). Унікальний ідентифікатор
-- -- обсте-ження.
-- -- Практичне завдання
-- -- 5
-- -- ▷ Тип даних — int.
-- -- ▷ Автоприріст.
-- -- ▷ Не містить null-значення.
-- -- ▷ Первинний ключ.
-- -- ■ День тижня (DayOfWeek). День тижня, коли прово-
-- -- диться обстеження.
-- -- ▷ Тип даних — int.
-- -- ▷ Не містить null-значення.
-- -- ▷ Має бути в діапазоні від 1 до 7.
-- -- ■ Час завершення (EndTime). Час завершення обстеження.
-- -- ▷ Тип даних для зберігання часу.
-- -- ▷ Не містить null-значення.
-- -- ▷ Має бути більше, ніж час початку обстеження.
-- -- ■ Назва (Name). Назва обстеження.
-- -- ▷ Тип даних — varchar(100).
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути порожньою.
-- -- ▷ Має бути унікальною.
-- -- ■ Час початку (StartTime). Час початку обстеження.
-- -- ▷ Тип даних для зберігання часу.
-- -- ▷ Не містить null-значення.
-- -- ▷ Має бути в діапазоні від 8:00 до 18:00.
-- CREATE TABLE EXAMINATIONS(
-- 	ID  SERIAL  NOT NULL PRIMARY KEY,
-- 	DAYOFWEEK INT NOT NULL CHECK(DAYOFWEEK BETWEEN 1 AND 7),
-- 	ENDTIME TIME NOT NULL CHECK(ENDTIME > STARTTIME),
-- 	NAME VARCHAR(100) NOT NULL CHECK(NAME != '') UNIQUE,
-- 	STARTTIME TIME NOT NULL CHECK(STARTTIME BETWEEN '08:00' AND '18:00')
-- );
--
-- INSERT INTO EXAMINATIONS (DAYOFWEEK, ENDTIME, NAME, STARTTIME) VALUES
-- (1, '09:00', 'Огляд терапевта', '08:00'),
-- (1, '10:30', 'Консультація кардіолога', '09:30'),
-- (1, '11:30', 'Огляд педіатра', '10:30'),
-- (2, '09:45', 'Прийом хірурга', '09:00'),
-- (2, '11:15', 'Консультація невропатолога', '10:30'),
-- (2, '12:30', 'Огляд ортопеда', '11:30'),
-- (3, '10:00', 'Огляд окуліста', '09:00'),
-- (3, '11:00', 'Консультація гастроентеролога', '10:00'),
-- (3, '12:15', 'Огляд дерматолога', '11:15'),
-- (4, '09:30', 'Консультація ендокринолога', '08:30'),
-- (4, '10:45', 'Огляд ЛОРа', '09:45'),
-- (4, '12:00', 'Огляд ревматолога', '11:00'),
-- (5, '09:50', 'Огляд стоматолога', '09:00'),
-- (5, '11:10', 'Консультація алерголога', '10:10'),
-- (5, '12:20', 'Прийом психотерапевта', '11:20'),
-- (6, '09:40', 'Огляд уролога', '09:00'),
-- (6, '10:55', 'Огляд гінеколога', '10:00'),
-- (6, '12:10', 'Консультація офтальмолога', '11:10'),
-- (7, '10:15', 'Огляд отоларинголога', '09:15'),
-- (7, '11:45', 'Огляд фтизіатра', '10:45');
--
-- SELECT *
-- FROM EXAMINATIONS;
--
--
--
--
--
--
--
--
-- -- ¾ Палати (Wards)
-- -- ■ Ідентифікатор (Id). Унікальний ідентифікатор.
-- -- ▷ Тип даних — int.
-- -- ▷ Автоприріст.
-- -- ▷ Не містить null-значення.
-- -- Практичне завдання
-- -- 6
-- -- ▷ Первинний ключ.
-- -- ■ Корпус (Building). Номер корпусу, де знаходиться
-- -- палата.
-- -- ▷ Тип даних — int.
-- -- ▷ Не містить null-значення.
-- -- ▷ Має бути в діапазоні від 1 до 5.
-- -- ■ Поверх (Floor). Номер поверху, на якому
-- -- знаходиться палата.
-- -- ▷ Тип даних — int.
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути менше, ніж 1.
-- -- ■ Назва (Name). Назва палати.
-- -- ▷ Тип даних — varchar(20).
-- -- ▷ Не містить null-значення.
-- -- ▷ Не може бути порожньою.
-- -- ▷ Має бути унікальною.
--
-- CREATE TABLE WARDS (
-- 	ID SERIAL NOT NULL PRIMARY KEY,
-- 	DEPARTMENT_ID INT NOT NULL REFERENCES DEPARTMENTS(DEPARTMENT_ID),
-- 	FLOOR INT NOT NULL CHECK(FLOOR >= 1),
-- 	NAME VARCHAR(20) NOT NULL CHECK(NAME != '') UNIQUE
-- );
--
--
-- INSERT INTO WARDS (DEPARTMENT_ID, FLOOR, NAME) VALUES
-- 	(1, 1, 'Палата №101'),
-- 	(1, 2, 'Палата №102'),
-- 	(1, 3, 'Палата №103'),
-- 	(2, 1, 'Палата №201'),
-- 	(2, 2, 'Палата №202'),
-- 	(2, 3, 'Палата №203'),
-- 	(3, 1, 'Палата №301'),
-- 	(3, 2, 'Палата №302'),
-- 	(3, 3, 'Палата №303'),
-- 	(4, 1, 'Палата №401'),
-- 	(4, 2, 'Палата №402'),
-- 	(5, 1, 'Палата №501'),
-- 	(5, 2, 'Палата №502'),
-- 	(5, 3, 'Палата №503'),
-- 	(6, 1, 'Палата №601'),
-- 	(6, 2, 'Палата №602'),
-- 	(7, 1, 'Палата №701'),
-- 	(7, 2, 'Палата №702'),
-- 	(7, 3, 'Палата №703');
--
--
--
--
-- -- Завдання 2
-- -- Для бази даних «Таблиця» створіть такі запити:
-- -- 1. Вивести вміст таблиці палат.
-- SELECT *
-- FROM WARDS;
--
--
--
-- -- 2. Вивести прізвища та телефони усіх лікарів.
-- SELECT SURNAME, PHONE
-- FROM DOCTORS;
--
--
--
-- -- 3. Вивести усі поверхи без повторень, де розміщуються
-- -- палати.
-- SELECT DISTINCT FLOOR
-- FROM WARDS;
--
--
-- -- 4. Вивести назви захворювань під назвою « N a me of Disease» та ступінь їхньої тяжкості під назвою «Severity of Disease».
-- SELECT NAME  AS "Name of Disease", SEVERITY AS "Severity of Disease"
-- FROM DISEASES;
--
--
-- -- 5. Вивести назви відділень, які знаходяться у корпусі 5
-- -- з фондом фінансування меншим, ніж 30000.
-- SELECT *
-- FROM DEPARTMENTS;
--
--
-- SELECT DEPARTMENT_NAME, BUILDING
-- FROM DEPARTMENTS
-- WHERE BUILDING = 5 AND  FINANCING < 300000;
--
--
-- -- 6. Вивести назви відділень, які знаходяться у корпусі 3 з
-- -- фондом фінансування у діапазоні від 12000 до 15000.
-- SELECT DEPARTMENT_NAME, BUILDING
-- FROM DEPARTMENTS
-- WHERE BUILDING = 3 AND  FINANCING BETWEEN 120000 AND  1500000;
--
--
--
--
--
--
--
--
-- -- 9. Вивести назви, корпуси та фонди фінансування від-
-- -- ділень, які знаходяться у корпусах 3 або 1 та мають
-- -- фонд фінансування менший, ніж 11000 або більший
-- -- за 25000.
-- SELECT DEPARTMENT_NAME, BUILDING, FINANCING
-- FROM DEPARTMENTS
-- WHERE (BUILDING = 3 OR BUILDING = 1) AND (FINANCING < 110000 OR FINANCING > 250000 );
--
-- SELECT *
-- FROM DEPARTMENTS;
--
--
-- -- 10. Вивести прізвища лікарів, зарплата с (ума ставки та
-- -- надбавки 1200) яких перевищує 15000.
-- SELECT *
-- FROM DOCTORS;
--
-- SELECT SURNAME, SALARY
-- FROM DOCTORS
-- WHERE SALARY + 1200 >= 15000;
--
--
--
-- -- 11. Вивести прізвища лікарів, у яких половина зарплати
-- -- перевищує триразову надбавку у вигляді 5000.
-- SELECT SURNAME, SALARY
-- FROM DOCTORS
-- WHERE SALARY / 2 >= 5000 * 3;
--
--
--
-- -- 12. Вивести назви обстежень без повторень, які прово-
-- -- дяться у перші три дні тижня з 10:00 до 13:00.
-- SELECT *
-- FROM EXAMINATIONS;
--
-- SELECT   NAME, DAYOFWEEK, STARTTIME, ENDTIME
-- FROM EXAMINATIONS
-- WHERE DAYOFWEEK BETWEEN 1 AND 3 AND STARTTIME >= '10:00' AND ENDTIME <= '13:00';
--
--
-- -- 13. Вивести назви та номери корпусів відділень, які зна-
-- -- ходяться у корпусах 1, 3, 8 або 10.
-- SELECT BUILDING, DEPARTMENT_NAME
-- FROM  DEPARTMENTS
-- WHERE BUILDING IN (1, 3, 8, 10) ;
--
-- -- 14. Вивести назви захворювань усіх ступенів тяжкості,
-- -- крім 1-го та 2-го.
-- SELECT *
-- FROM DISEASES;
--
--
-- SELECT NAME, SEVERITY
-- FROM DISEASES
-- WHERE SEVERITY NOT IN (1, 2);
--
--
--
-- -- 15. Вивести назви відділень, які не знаходяться у
-- -- першому або третьому корпусі.
-- SELECT BUILDING, DEPARTMENT_NAME
-- FROM  DEPARTMENTS
-- WHERE BUILDING  NOT IN (3, 1);
--
-- -- 16. Вивести назви відділень, які знаходяться у першому
-- -- або третьому корпусі.
-- SELECT BUILDING, DEPARTMENT_NAME
-- FROM  DEPARTMENTS
-- WHERE BUILDING   IN (3, 1);
--
--
-- -- 17. Вивести прізвища лікарів, що починаються з літери
-- -- «N».
-- SELECT *
-- FROM DOCTORS;
--
-- SELECT SURNAME
-- FROM DOCTORS
-- WHERE SURNAME ILIKE 'П%';
--
-- -- 8. Вивести назви палат, які знаходяться у корпусах 4 та
-- -- 5 на 1-му поверсі.
-- SELECT *
-- FROM DEPARTMENTS;
--
-- SELECT *
-- FROM WARDS;
--
-- SELECT COUNT(*)
-- FROM DEPARTMENTS;--7
--
-- SELECT COUNT(*)
-- FROM WARDS;--19
--
-- SELECT *
-- FROM DEPARTMENTS, WARDS;
--
-- SELECT COUNT(*)
-- FROM DEPARTMENTS, WARDS;
--
-- SELECT *
-- FROM DEPARTMENTS JOIN WARDS ON DEPARTMENTS.DEPARTMENT_ID = WARDS.DEPARTMENT_ID;
--
-- SELECT WARDS.NAME, DEPARTMENTS.BUILDING, WARDS.FLOOR
-- FROM DEPARTMENTS JOIN WARDS ON DEPARTMENTS.DEPARTMENT_ID = WARDS.DEPARTMENT_ID
-- WHERE BUILDING IN (5, 4) AND FLOOR = 1;
--
-- INSERT INTO DEPARTMENTS (BUILDING, FINANCING, DEPARTMENT_NAME) VALUES
-- 	(3, 150000, 'Стоматологія');
--
--
-- SELECT *
-- FROM DEPARTMENTS LEFT JOIN WARDS ON DEPARTMENTS.DEPARTMENT_ID = WARDS.DEPARTMENT_ID;
--
--
--
-- SELECT *
-- FROM DISEASES;
--
-- --ВИВЕСТИ КІЛЬКІСТЬ ЗАХВЮРУВАНЬ ДЛЯ КОЖНОГО СТУПІНЯ ТЯЖКОСТІ
--
-- SELECT COUNT(*), SEVERITY
-- FROM DISEASES
-- GROUP BY SEVERITY
-- ORDER BY SEVERITY DESC;
--
--
-- --ВИВЕСТИ КІЛЬКІСТЬ ЗАХВЮРУВАНЬ ДЛЯ КОЖНОГО СТУПІНЯ ТЯЖКОСТІ  ОКРІМ 3-ГО
-- SELECT COUNT(*), SEVERITY, string_agg(NAME, ', ')
-- FROM DISEASES
-- WHERE SEVERITY != 3
-- GROUP BY SEVERITY
-- ORDER BY SEVERITY DESC;

-- Таблиця спеціалізацій
CREATE TABLE IF NOT EXISTS Specializations (
    Id SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE,
    CHECK (char_length(trim(Name)) > 0)
);

-- Базовий набір спеціалізацій (15 штук)
INSERT INTO Specializations (Name) VALUES
('Терапевт'),
('Кардіолог'),
('Хірург'),
('Педіатр'),
('Невролог'),
('Ендокринолог'),
('Офтальмолог'),
('Отоларинголог'),
('Дерматолог'),
('Ортопед'),
('Уролог'),
('Онколог'),
('Гастроентеролог'),
('Пульмонолог'),
('Ревматолог')
ON CONFLICT (Name) DO NOTHING;

-- Лікарі
CREATE TABLE IF NOT EXISTS Doctors (
    Id SERIAL PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Surname VARCHAR(255) NOT NULL,
    Phone CHAR(10),
    Salary DECIMAL(12,2) NOT NULL CHECK (Salary > 0),
    CHECK (char_length(trim(Name)) > 0),
    CHECK (char_length(trim(Surname)) > 0),
    CHECK (Phone IS NULL OR Phone ~ '^[0-9]{10}$')
);

-- Додати колонку Premium з перевіркою та значенням за замовчуванням
ALTER TABLE Doctors
ADD COLUMN IF NOT EXISTS Premium INT NOT NULL CHECK (Premium >= 0) DEFAULT 0;

-- Заповнити випадковими значеннями 0..1000
UPDATE Doctors
SET Premium = FLOOR(random() * 1001)::INT;

-- Перевірка
SELECT Id, Name, Surname, Salary, Premium
FROM Doctors
ORDER BY Id;

-- Лікарі та спеціалізації (DoctorsSpecializations)
CREATE TABLE IF NOT EXISTS DoctorsSpecializations (
    Id SERIAL NOT NULL PRIMARY KEY,
    Doctor_Id INT NOT NULL REFERENCES Doctors(Id),
    Specialization_Id INT NOT NULL REFERENCES Specializations(Id)
);

-- гарантуємо максимум 1 спеціалізацію на лікаря
-- Усунення дублікатів за Doctor_Id перед створенням унікального обмеження
WITH r AS (
  SELECT Id,
         ROW_NUMBER() OVER (PARTITION BY Doctor_Id ORDER BY Id) AS rn
  FROM DoctorsSpecializations
)
DELETE FROM DoctorsSpecializations d
USING r
WHERE d.Id = r.Id AND r.rn > 1;

-- Додатково гарантуємо відсутність NULL (якщо потрібно для унікальності)
-- Використати фактичну умову відповідності до існуючих рядків,
-- наприклад видалити записи з відсутнім посиланням на лікаря
-- (сирітські рядки), коли лікаря не існує в таблиці doctors.
-- Схема: hospital.public (див. визначення об’єктів через get_schema_object_definition)

DELETE FROM hospital.public.doctorsspecializations ds
USING hospital.public.doctors d
WHERE ds.doctor_id = d.id
  AND d.id IS NULL;

-- Створення унікального індексу CONCURRENTLY (безпечніше для великих таблиць)
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_class c
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE c.relkind = 'i'
      AND c.relname = 'ux_doctorspec_doctor'
      AND n.nspname = 'public'
  ) THEN
    -- CREATE INDEX CONCURRENTLY не можна виконувати всередині функції/DO-блоку.
    -- Створимо звичайний індекс з IF NOT EXISTS поза транзакцією з CONCURRENTLY.
    -- Для безпечного виконання без блокувань, запустіть цей оператор окремо поза DO-блоком:
    -- CREATE UNIQUE INDEX CONCURRENTLY IF NOT EXISTS ux_doctorspec_doctor ON hospital.public.doctorsspecializations (doctor_id);
    -- Оскільки всередині DO не можна використовувати CONCURRENTLY, виконаємо звичайне створення:
    EXECUTE 'CREATE UNIQUE INDEX IF NOT EXISTS ux_doctorspec_doctor ON hospital.public.doctorsspecializations (doctor_id)';
  END IF;
END$$;

-- Додаємо обмеження, якщо ще не додане, використовуючи вже створений індекс
ALTER TABLE DoctorsSpecializations
ADD CONSTRAINT ux_doctorspec_one_per_doctor UNIQUE (Doctor_Id);

-- якщо вже є зайві записи, лишимо одну спеціалізацію на лікаря
WITH ranked AS (
  SELECT Id, Doctor_Id,
         ROW_NUMBER() OVER (PARTITION BY Doctor_Id ORDER BY Id) AS rn
  FROM DoctorsSpecializations
)
DELETE FROM DoctorsSpecializations ds
USING ranked r
WHERE ds.Id = r.Id AND r.rn > 1;

-- Заповнення випадковими унікальними парами
-- INSERT INTO DoctorsSpecializations (Doctor_Id, Specialization_Id)
-- SELECT DISTINCT
--     (floor(random() * (SELECT COUNT(*) FROM Doctors)) + 1)::int  AS doctor_id,
--     (floor(random() * (SELECT COUNT(*) FROM Specializations)) + 1)::int  AS specialization_id
-- FROM generate_series(1, 200)
-- LIMIT 90;

-- Перевірка
-- SELECT s.Name AS specialization, d.Name AS doctor_name, d.Surname AS doctor_surname
-- FROM DoctorsSpecializations ds
-- JOIN Doctors d ON d.Id = ds.Doctor_Id
-- JOIN Specializations s ON s.Id = ds.Specialization_Id
-- ORDER BY s.Name, d.Surname, d.Name;

-- Спонсори (Sponsors)
CREATE TABLE IF NOT EXISTS Sponsors (
    Id SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE,
    CHECK (char_length(trim(Name)) > 0)
);

-- Пожертвування (Donations)
CREATE TABLE IF NOT EXISTS Donations (
    Id SERIAL PRIMARY KEY,
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount >= 0),
    Date DATE NOT NULL DEFAULT CURRENT_DATE CHECK (Date <= CURRENT_DATE),
    DepartmentId INT NOT NULL REFERENCES Departments(Id),
    SponsorId INT NOT NULL REFERENCES Sponsors(Id)
);

-- Відпустки (Vacations)
CREATE TABLE IF NOT EXISTS Vacations (
    Id SERIAL PRIMARY KEY,
    StartDate DATE NOT NULL,
    EndDate   DATE NOT NULL,
    DoctorId  INT NOT NULL REFERENCES Doctors(Id),
    CHECK (EndDate > StartDate)
);

-- додати колонку DepartmentId
ALTER TABLE Wards
ADD COLUMN IF NOT EXISTS DepartmentId INT REFERENCES Departments(Id);

-- заповнити для наявних палат (приклад: розподіл за корпусами)
UPDATE wards w
SET departmentid = d.id
FROM (
  SELECT id, building
  FROM departments
) d
WHERE w.departmentid IS NULL
  AND d.building = w.building;

-- перевірка
SELECT w.Name, w.DepartmentId, d.Name AS Department
FROM Wards w LEFT JOIN Departments d ON d.Id = w.DepartmentId
ORDER BY w.Name;

-- Оновлена структура Палат (Wards) за описом:
-- Id, Name (UNIQUE, NOT NULL, non-empty), DepartmentId (FK, NOT NULL)
-- Зберігаємо поточні значення Name, якщо таблиця вже існує – пропустити створення
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.tables
        WHERE table_name = 'wards' AND table_schema = 'public'
    ) THEN
        CREATE TABLE Wards (
            Id SERIAL PRIMARY KEY,
            Name VARCHAR(20) NOT NULL UNIQUE,
            DepartmentId INT NOT NULL REFERENCES Departments(Id),
            CHECK (char_length(trim(Name)) > 0)
        );
    END IF;
END$$;

-- Наповнення довідника спонсорів (приклад)
INSERT INTO Sponsors (Name) VALUES
('Фонд Добра'), ('Медікейр Груп'), ('Компанія ХелсТех'),
('Благодійність UA'), ('Здоров’я разом')
ON CONFLICT (Name) DO NOTHING;

-- Приклади пожертвувань (випадкові суми/зв’язки)
INSERT INTO Donations (Amount, Date, DepartmentId, SponsorId)
SELECT
    ROUND((50 + random()*4950)::numeric, 2) AS amount,
    CURRENT_DATE - ((random()*90)::int)     AS dt,
    (SELECT Id FROM Departments ORDER BY random() LIMIT 1) AS dept_id,
    (SELECT Id FROM Sponsors ORDER BY random() LIMIT 1)    AS sponsor_id
FROM generate_series(1, 20);

-- ALTER TABLE Vacations
-- DROP CONSTRAINT IF EXISTS vacations_doctorid_fkey,
-- ADD  CONSTRAINT vacations_doctorid_fkey
-- FOREIGN KEY (DoctorId) REFERENCES Doctors(Id) ON DELETE CASCADE;
ALTER TABLE Vacations ALTER COLUMN DoctorId DROP NOT NULL;

ALTER TABLE Vacations
DROP CONSTRAINT IF EXISTS vacations_doctorid_fkey,
ADD  CONSTRAINT vacations_doctorid_fkey
FOREIGN KEY (DoctorId) REFERENCES Doctors(Id) ON DELETE SET NULL;

-- Приклади відпусток для лікарів
INSERT INTO Vacations (StartDate, EndDate, DoctorId)
SELECT
    CURRENT_DATE + (gs* -1) - 30 AS start_date,
    CURRENT_DATE + (gs* -1) - 20 AS end_date,
    d.Id
FROM (SELECT Id FROM Doctors ORDER BY random() LIMIT 5) d
CROSS JOIN LATERAL (SELECT (random()*15)::int AS gs) r;


-- хто має більше 1 спеціалізації
SELECT ds.Doctor_Id, COUNT(*) AS cnt, STRING_AGG(s.Name, ', ')
FROM DoctorsSpecializations ds
JOIN Specializations s ON s.Id = ds.Specialization_Id
GROUP BY ds.Doctor_Id
HAVING COUNT(*) > 1;

-- показати всі рядки зв’язку, що створюють дублікати
SELECT d.Id, d.Name, d.Surname, ds.Id AS link_id, s.Name AS spec
FROM Doctors d
JOIN DoctorsSpecializations ds ON ds.Doctor_Id = d.Id
JOIN Specializations s ON s.Id = ds.Specialization_Id
ORDER BY d.Surname;

--дозволити каскадне видалення на рівні схеми
ALTER TABLE DoctorsSpecializations
DROP CONSTRAINT doctorsspecializations_doctor_id_fkey,
ADD  CONSTRAINT doctorsspecializations_doctor_id_fkey
FOREIGN KEY (Doctor_Id) REFERENCES Doctors(Id) ON DELETE CASCADE;

-- залишаємо лише перший рядок на лікаря
WITH r AS (
  SELECT Id,
         ROW_NUMBER() OVER (PARTITION BY Doctor_Id ORDER BY Id) AS rn
  FROM DoctorsSpecializations
)
DELETE FROM DoctorsSpecializations d
USING r
WHERE d.Id = r.Id AND r.rn > 1;


-- 1. Повні імена лікарів та їх спеціалізації (без дублювань)
SELECT d.Id, d.Name || ' ' || d.Surname AS full_name, s.Name AS specialization
FROM Doctors d
LEFT JOIN DoctorsSpecializations ds ON ds.Doctor_Id = d.Id
LEFT JOIN Specializations s ON s.Id = ds.Specialization_Id
ORDER BY d.Id, full_name, specialization;

-- 2. Прізвища та зарплати (ставка + надбавка) лікарів, які не у відпустці
-- (вважаємо, що надбавка = Premium у Doctors; якщо поля немає — додаємо 0)
SELECT d.Surname,
       (d.Salary + COALESCE(d.Premium, 0)) AS total_salary
FROM Doctors d
LEFT JOIN Vacations v
  ON v.DoctorId = d.Id
 AND CURRENT_DATE BETWEEN v.StartDate AND v.EndDate
WHERE v.Id IS NULL
ORDER BY d.Surname;

-- 3. Назви палат у відділенні «Intensive Treatment»

-- перейменувати відділення, якщо існує
UPDATE Departments
SET Name = 'Інтенсивна терапія'
WHERE Name = 'Intensive Treatment';

-- або створити, якщо відсутнє
INSERT INTO Departments (Building, Financing, Name)
SELECT 1, 0, 'Інтенсивна терапія'
WHERE NOT EXISTS (SELECT 1 FROM Departments WHERE Name = 'Інтенсивна терапія');

----------------------------------------------------------------------
-- Створити відділення «Інтенсивна терапія», якщо його ще немає
INSERT INTO Departments (Building, Financing, Name)
SELECT 1, 0, 'Інтенсивна терапія'
WHERE NOT EXISTS (SELECT 1 FROM Departments WHERE Name = 'Інтенсивна терапія');

-- Додати палати до відділення «Інтенсивна терапія»
WITH dep AS (
  SELECT Id FROM Departments WHERE Name = 'Інтенсивна терапія' LIMIT 1
)
INSERT INTO Wards (Name, Building, Floor, Capacity, Occupied, DepartmentId)
SELECT w_name, 1 AS building, fl AS floor, cap AS capacity, 0 AS occupied, dep.Id
FROM dep,
LATERAL (VALUES
  ('IT-101', 1, 4),
  ('IT-102', 1, 6),
  ('IT-201', 2, 4),
  ('IT-202', 2, 6)
) v(w_name, fl, cap)
ON CONFLICT (Name) DO NOTHING;

-- Перевірити палати цього відділення
SELECT w.Name
FROM Wards w
JOIN Departments dep ON dep.Id = w.DepartmentId
WHERE dep.Name = 'Інтенсивна терапія'
ORDER BY w.Name;
----------------------------------------------------------------------

-- приклад запиту палат цього відділення
SELECT w.Name
FROM Wards w
JOIN Departments dep ON dep.Id = w.DepartmentId
WHERE dep.Name = 'Інтенсивна терапія'
ORDER BY w.Name;


-- (добавимо запис відділення, якщо його ще немає)
INSERT INTO Departments (Building, Financing, Name)
SELECT 1, 0, 'Intensive Treatment'
WHERE NOT EXISTS (SELECT 1 FROM Departments WHERE Name = 'Intensive Treatment');

SELECT w.Name
FROM Wards w
JOIN Departments dep ON dep.Id = w.DepartmentId
WHERE dep.Name = 'Intensive Treatment'
ORDER BY w.Name;

-- Відправити лікаря з Id = 1 у відпустку на 10 днів від сьогодні
-- Переконайтесь, що існує лікар із Id=1, і лише після цього додавайте відпустку
WITH ensure_doctor AS (
    INSERT INTO Doctors (Id, Name, Surname, Phone, Salary)
    SELECT 1, 'Тест', 'Лікар', NULL, 1000.00
    WHERE NOT EXISTS (SELECT 1 FROM Doctors WHERE Id = 1)
    ON CONFLICT (Id) DO NOTHING
    RETURNING Id
)
INSERT INTO Vacations (StartDate, EndDate, DoctorId)
VALUES (CURRENT_DATE, CURRENT_DATE + INTERVAL '10 days', 1);


-- 3.test — лікарі, що перебувають у відпустці сьогодні
SELECT DISTINCT
  d.Surname,
  d.Name,
  v.StartDate,
  v.EndDate
FROM Vacations v
JOIN Doctors d ON d.Id = v.DoctorId
WHERE CURRENT_DATE BETWEEN v.StartDate AND v.EndDate
ORDER BY d.Surname, d.Name, v.StartDate;

-- 4. Назви відділень без повторень, які спонсоруються «Umbrella Corporation»
-- (добавимо спонсора, якщо відсутній)
-- Додати спонсора «Umbrella Corporation», якщо нема
INSERT INTO Sponsors (Name)
SELECT 'Umbrella Corporation'
WHERE NOT EXISTS (SELECT 1 FROM Sponsors WHERE Name = 'Umbrella Corporation');

-- Заповнити пожертвуваннями від «Umbrella Corporation» у випадкові відділення
WITH umb AS (
  SELECT Id AS sponsor_id FROM Sponsors WHERE Name = 'Umbrella Corporation' LIMIT 1
),
deps AS (
  SELECT Id FROM Departments ORDER BY random() LIMIT 5  -- скільки відділень залучити
)
INSERT INTO Donations (Amount, Date, DepartmentId, SponsorId)
SELECT
  ROUND((10000 + random()*90000)::numeric, 2) AS amount,   -- 10k..100k
  (CURRENT_DATE - ((random()*60)::int))       AS date,     -- за останні 60 днів
  d.Id, u.sponsor_id
FROM deps d CROSS JOIN umb u;

-- Перевірка: відділення, що спонсоруються «Umbrella Corporation»
SELECT DISTINCT dep.Name
FROM Donations dn
JOIN Departments dep ON dep.Id = dn.DepartmentId
JOIN Sponsors sp ON sp.Id = dn.SponsorId
WHERE sp.Name = 'Umbrella Corporation'
ORDER BY dep.Name;

-- 4.extra — сума пожертв від «Umbrella Corporation» по відділеннях
SELECT
  dep.Name                       AS department,
  SUM(dn.Amount)::numeric(12,2)  AS total_donations,
  COUNT(*)                       AS donations_count
FROM Donations dn
JOIN Departments dep ON dep.Id = dn.DepartmentId
JOIN Sponsors sp ON sp.Id = dn.SponsorId
WHERE sp.Name = 'Umbrella Corporation'
GROUP BY dep.Name
ORDER BY total_donations DESC, department;

-- 5. Усі пожертвування за останній місяць: відділення, спонсор, сума, дата
SELECT dep.Name  AS department,
       sp.Name   AS sponsor,
       dn.Amount AS amount,
       dn.Date   AS donation_date
FROM Donations dn
JOIN Departments dep ON dep.Id = dn.DepartmentId
JOIN Sponsors sp ON sp.Id = dn.SponsorId
WHERE dn.Date >= (CURRENT_DATE - INTERVAL '1 month')::date
ORDER BY dn.Date DESC, dep.Name;

-- 6. Прізвища лікарів і відділення, в яких вони проводять обстеження (лише будні)
-- Припущення: пацієнт пов’язує лікаря з відділенням під час обстеження.

-- Зробити заповнення палат у діапазоні 20..150% від місткості
-- Якщо потрібно, дозволимо Occupied перевищувати Capacity (до 150%)
ALTER TABLE Wards
  DROP CONSTRAINT IF EXISTS wards_occupied_check;

ALTER TABLE Wards
  ADD CONSTRAINT wards_occupied_check
  CHECK (Occupied >= 0 AND Occupied <= GREATEST(Capacity, CEIL(Capacity * 1.5)::int));

-- Очистимо тестових пацієнтів з префіксом "Тест" (опційно)
DELETE FROM Patients WHERE FirstName LIKE 'Тест%';

-- Спланувати цільову зайнятість 20..150% для кожної палати
WITH plan AS (
  SELECT
    w.Id AS ward_id,
    w.Capacity,
    -- 20..150% (округлюємо до цілого)
    GREATEST(1, CEIL(w.Capacity * (0.20 + (random() * 1.30)))::int) AS target_occupied
  FROM Wards w
),
-- розширити до потрібної кількості рядків
expanded AS (
  SELECT ward_id, generate_series(1, target_occupied) AS seq
  FROM plan
),
-- згенерувати пацієнтів під кожну позицію
new_patients AS (
  SELECT
    e.ward_id,
    ('Тест'||e.ward_id||'-'||e.seq)::text AS firstname,
    'Пацієнт'::text AS lastname,
    DATE '1940-01-01' + (floor(random()*27600))::int AS birthdate,
    CASE WHEN random() < 0.5 THEN 'M' ELSE 'F' END AS sex,
    LPAD((floor(random()*10000000000))::bigint::text, 10, '0') AS phone,
    (SELECT Id FROM Doctors ORDER BY random() LIMIT 1)      AS doctor_id,
    (SELECT Id FROM Departments ORDER BY random() LIMIT 1)  AS dept_id,
    (SELECT Id FROM Diseases ORDER BY random() LIMIT 1)     AS disease_id,
    (SELECT Id FROM Severity ORDER BY random() LIMIT 1)     AS severity_id,
    (SELECT Id FROM Examinations
       WHERE DayOfWeek BETWEEN 1 AND 5
       ORDER BY random() LIMIT 1)                          AS exam_id
  FROM expanded e
)
INSERT INTO Patients (
  FirstName, LastName, BirthDate, Sex, Phone,
  WardId, DepartmentId, DoctorId, DiseaseId, SeverityLevel,
  ExaminationId, AdmitDate
)
SELECT
  np.firstname, np.lastname, np.birthdate, np.sex, np.phone,
  np.ward_id, np.dept_id, np.doctor_id, np.disease_id, np.severity_id,
  np.exam_id, CURRENT_DATE
FROM new_patients np
ON CONFLICT (FirstName, LastName, BirthDate) DO NOTHING;

-- Оновити фактичну зайнятість згідно з кількістю пацієнтів у палаті
UPDATE Wards w
SET Occupied = COALESCE(p.cnt, 0)
FROM (
  SELECT WardId, COUNT(*)::int AS cnt
  FROM Patients
  GROUP BY WardId
) p
WHERE w.Id = p.WardId AND COALESCE(p.cnt, 0) <= w.Capacity;

-- Перевірка: показати заповнення у відсотках
SELECT
  w.Name,
  w.Capacity,
  w.Occupied,
  ROUND((w.Occupied::numeric / NULLIF(w.Capacity,0)) * 100, 1) AS occupancy_pct
FROM Wards w
ORDER BY w.Name;

SELECT d.Surname, dep.Name AS department
FROM Patients p
JOIN Doctors d      ON d.Id = p.DoctorId
JOIN Departments dep ON dep.Id = p.DepartmentId
JOIN Examinations e ON e.Id = p.ExaminationId
WHERE e.DayOfWeek BETWEEN 1 AND 5
ORDER BY d.Surname, dep.Name;

-- 7. Відділення, що отримували пожертви > 100000, із зазначенням їх лікарів
SELECT DISTINCT dep.Name AS department, d.Surname AS doctor_surname, d.Name AS doctor_name
FROM Donations dn
JOIN Departments dep ON dep.Id = dn.DepartmentId
JOIN Doctors d ON d.Id IN (
    SELECT DISTINCT p.DoctorId FROM Patients p WHERE p.DepartmentId = dep.Id
)
WHERE dn.Amount > 100000
ORDER BY dep.Name, doctor_surname, doctor_name;

-- 8. Назви відділень, в яких лікарі не отримують надбавки
-- (вважаємо, що відсутність або 0 у колонці Premium означає відсутність надбавки)
SELECT DISTINCT dep.Name
FROM Departments dep
WHERE NOT EXISTS (
    SELECT 1
    FROM Patients p
    JOIN Doctors d ON d.Id = p.DoctorId
    WHERE p.DepartmentId = dep.Id
      AND COALESCE(d.Premium, 0) > 0
)
ORDER BY dep.Name;

-- 9. Назви відділень і назви захворювань, обстеження з яких проводили за останні півроку
SELECT DISTINCT dep.Name AS department, dis.Name AS disease
FROM Patients p
JOIN Departments dep ON dep.Id = p.DepartmentId
JOIN Diseases dis ON dis.Id = p.DiseaseId
JOIN Examinations e ON e.Id = p.ExaminationId
WHERE p.AdmitDate >= (CURRENT_DATE - INTERVAL '6 months')::date
ORDER BY dep.Name, dis.Name;