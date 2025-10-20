-- Створення бази даних (за потреби)
-- CREATE DATABASE HOSPITAL;

-- ======================== Схема ========================

-- Відділення
CREATE TABLE IF NOT EXISTS Departments (
    Id SERIAL PRIMARY KEY,
    Building INT NOT NULL CHECK (Building BETWEEN 1 AND 5),
    Financing DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (Financing >= 0),
    Name VARCHAR(100) NOT NULL UNIQUE,
    CHECK (char_length(trim(Name)) > 0)
);

-- Історія фінансування (прив’язка до відділення)
CREATE TABLE IF NOT EXISTS Financing (
    Id SERIAL PRIMARY KEY,
    DepartmentId INT NOT NULL REFERENCES Departments(Id) ON DELETE CASCADE,
    Name VARCHAR(100) NOT NULL,
    Financing DECIMAL(12,2) NOT NULL CHECK (Financing >= 0),
    PeriodFrom DATE NOT NULL,
    PeriodTo   DATE,
    CHECK (char_length(trim(Name)) > 0),
    CHECK (PeriodTo IS NULL OR PeriodFrom <= PeriodTo)
);
CREATE UNIQUE INDEX IF NOT EXISTS ux_financing_dept_period ON Financing(DepartmentId, PeriodFrom);

-- Ступені тяжкості
CREATE TABLE IF NOT EXISTS Severity (
    Id SERIAL PRIMARY KEY,
    Level INT NOT NULL UNIQUE CHECK (Level >= 1),
    Name  VARCHAR(50) NOT NULL UNIQUE,
    CHECK (char_length(trim(Name)) > 0)
);

-- Захворювання
CREATE TABLE IF NOT EXISTS Diseases (
    Id SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE,
    SeverityLevel INT NOT NULL REFERENCES Severity(Id),
    CHECK (char_length(trim(Name)) > 0)
);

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

-- Обстеження
CREATE TABLE IF NOT EXISTS Examinations (
    Id SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE,
    DayOfWeek INT NOT NULL CHECK (DayOfWeek BETWEEN 1 AND 7),
    StartTime TIME NOT NULL CHECK (StartTime >= TIME '08:00' AND StartTime <= TIME '18:00'),
    EndTime   TIME NOT NULL,
    CHECK (EndTime > StartTime),
    CHECK (char_length(trim(Name)) > 0)
);

-- Палати (місткість 1..10: 1=VIP, 10=general)
CREATE TABLE IF NOT EXISTS Wards (
    Id SERIAL PRIMARY KEY,
    Building INT NOT NULL CHECK (Building BETWEEN 1 AND 5),
    Floor INT NOT NULL CHECK (Floor >= 1),
    Name VARCHAR(20) NOT NULL UNIQUE,
    Capacity INT NOT NULL CHECK (Capacity BETWEEN 1 AND 10),
    Occupied INT NOT NULL DEFAULT 0 CHECK (Occupied >= 0 AND Occupied <= Capacity),
    CHECK (char_length(trim(Name)) > 0)
);

-- Пацієнти
CREATE TABLE IF NOT EXISTS Patients (
    Id SERIAL PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName  VARCHAR(100) NOT NULL,
    BirthDate DATE NOT NULL,
    Sex CHAR(1) NOT NULL CHECK (Sex IN ('M','F')),
    Phone CHAR(10),
    WardId INT NOT NULL REFERENCES Wards(Id),
    DepartmentId INT NOT NULL REFERENCES Departments(Id),
    DoctorId INT NOT NULL REFERENCES Doctors(Id),
    DiseaseId INT NOT NULL REFERENCES Diseases(Id),
    SeverityLevel INT NOT NULL REFERENCES Severity(Id),
    ExaminationId INT REFERENCES Examinations(Id),
    AdmitDate DATE NOT NULL,
    DischargeDate DATE,
    Notes TEXT,
    CHECK (char_length(trim(FirstName)) > 0),
    CHECK (char_length(trim(LastName)) > 0),
    CHECK (AdmitDate <= COALESCE(DischargeDate, AdmitDate)),
    CHECK (Phone IS NULL OR Phone ~ '^[0-9]{10}$')
);

-- дозволити NULL у колонці
ALTER TABLE Patients ALTER COLUMN DoctorId DROP NOT NULL;

-- перевизначити FK
ALTER TABLE Patients
DROP CONSTRAINT patients_doctorid_fkey,
ADD  CONSTRAINT patients_doctorid_fkey
FOREIGN KEY (DoctorId) REFERENCES Doctors(Id) ON DELETE SET NULL;
-- ======================== Базові дані ========================

-- Departments
INSERT INTO Departments (Building, Financing, Name) VALUES
(1, 25000.00, 'Кардіологія'),
(1, 18000.00, 'Неврологія'),
(1, 12000.00, 'Ендокринологія'),
(2, 30000.00, 'Хірургія загальна'),
(2, 14500.00, 'Отоларингологія'),
(2, 9000.00,  'Офтальмологія'),
(3, 13000.00, 'Терапія'),
(3, 12500.00, 'Пульмонологія'),
(3, 27000.00, 'Ортопедія'),
(4, 8000.00,  'Дерматологія'),
(4, 15500.00, 'Урологія'),
(4, 26000.00, 'Онкологія'),
(5, 9500.00,  'Ревматологія'),
(5, 11000.00, 'Гастроентерологія'),
(5, 32000.00, 'Акушерство та гінекологія')
ON CONFLICT (Name) DO NOTHING;

-- Severity
INSERT INTO Severity (Level, Name) VALUES
(1, 'Легка'),
(2, 'Помірна'),
(3, 'Середня'),
(4, 'Важка'),
(5, 'Критична')
ON CONFLICT (Name) DO NOTHING;

-- Diseases (SeverityLevel посилається на Severity.Id: 1..5)
INSERT INTO Diseases (Name, SeverityLevel) VALUES
('Грип', 2),
('Пневмонія', 3),
('Мігрень', 2),
('Цукровий діабет', 3),
('Гіпертонічна хвороба', 2),
('Ішемічна хвороба серця', 4),
('Бронхіальна астма', 3),
('Остеоартроз', 2),
('Рак молочної залози', 5),
('COVID-19', 3),
('Гастрит', 1),
('Панкреатит', 3),
('Псоріаз', 2),
('Пієлонефрит', 3),
('Апендицит гострий', 4)
ON CONFLICT (Name) DO NOTHING;

-- Doctors
INSERT INTO Doctors (Name, Surname, Phone, Salary) VALUES
('Іван', 'Петренко', '0671234567', 1800.00),
('Олена', 'Коваль', '0509876543', 2200.50),
('Микола', 'Шевченко', '0931112233', 1950.00),
('Наталія', 'Бондар', NULL, 2050.75),
('Сергій', 'Ткаченко', '0685556677', 2500.00),
('Марія', 'Сидоренко', '0974445566', 1700.00),
('Андрій', 'Гриценко', NULL, 2300.00),
('Юлія', 'Лисенко', '0633332211', 1850.25),
('Роман', 'Білик', '0997778889', 2400.00),
('Тетяна', 'Данилюк', '0952223344', 2000.00)
ON CONFLICT DO NOTHING;

-- Examinations (20)
INSERT INTO Examinations (Name, DayOfWeek, StartTime, EndTime) VALUES
('Загальний аналіз крові', 1, '08:30', '09:00'),
('Біохімічний аналіз крові', 1, '09:15', '10:00'),
('Електрокардіографія (ЕКГ)', 1, '10:30', '11:00'),
('УЗД черевної порожнини', 2, '09:00', '09:40'),
('МРТ головного мозку', 2, '11:00', '12:00'),
('КТ органів грудної клітки', 2, '12:30', '13:10'),
('Рентген грудної клітки', 3, '08:45', '09:05'),
('УЗД щитоподібної залози', 3, '09:20', '09:50'),
('Спірометрія', 3, '10:15', '10:35'),
('ЕхоКГ (УЗД серця)', 4, '08:30', '09:10'),
('Холтерівське моніторування старт', 4, '09:30', '09:40'),
('Глюкозо-толерантний тест старт', 4, '10:00', '10:10'),
('Колоноскопія', 5, '11:00', '12:00'),
('Гастроскопія', 5, '09:00', '09:30'),
('Доплерографія судин шиї', 5, '12:30', '13:00'),
('Аудіометрія', 6, '08:30', '08:55'),
('Отоскопія', 6, '09:10', '09:20'),
('Психологічне тестування MMSE', 6, '10:00', '10:20'),
('Дерматоскопія', 7, '09:00', '09:20'),
('Офтальмоскопія', 7, '09:40', '10:00')
ON CONFLICT (Name) DO NOTHING;

-- Wards (прикладний набір)
INSERT INTO Wards (Building, Floor, Name, Capacity, Occupied) VALUES
(1, 1, 'A101', 1, 0), (1, 1, 'A102', 2, 0), (1, 2, 'A201', 3, 0), (1, 2, 'A202', 4, 0),
(1, 3, 'A301', 5, 0), (1, 3, 'A302', 6, 0), (2, 1, 'B101', 7, 0), (2, 2, 'B201', 8, 0),
(2, 3, 'B301', 9, 0), (3, 1, 'C101', 10, 0), (3, 2, 'C201', 4, 0), (3, 3, 'C301', 6, 0),
(4, 1, 'D101', 8, 0), (4, 2, 'D201', 2, 0), (4, 3, 'D301', 5, 0), (5, 1, 'E101', 3, 0),
(5, 2, 'E201', 7, 0), (5, 3, 'E301', 9, 0)
ON CONFLICT (Name) DO NOTHING;

-- ======================== Перегенерація місткості (VIP..General) ========================
-- Якщо потрібно перегенерувати capacity за шаблоном 1..10 залежно від порядкового Id:
UPDATE Wards
SET Capacity = ((Id - 1) % 10) + 1,
    Occupied = 0;

-- ======================== Генерація пацієнтів 0..100% ========================

-- Пул імен (тимчасова таблиця)
DROP TABLE IF EXISTS _name_pool;
CREATE TEMP TABLE _name_pool(firstname TEXT, lastname TEXT);
INSERT INTO _name_pool(firstname, lastname) VALUES
('Іван','Петренко'),('Олена','Коваль'),('Микола','Шевченко'),('Наталія','Бондар'),
('Сергій','Ткаченко'),('Марія','Сидоренко'),('Андрій','Гриценко'),('Юлія','Лисенко'),
('Роман','Білик'),('Тетяна','Данилюк'),('Дмитро','Мельник'),('Ірина','Савчук'),
('Віктор','Захарченко'),('Світлана','Романюк'),('Арсен','Кравченко');

-- Для кожної палати випадковий % заповнення 0..100, далі генеруємо рівно стільки пацієнтів
WITH plan AS (
    SELECT
        w.Id AS ward_id,
        w.Capacity,
        FLOOR(w.Capacity * (random()*1.0))::INT AS target_occupied -- 0..Capacity
    FROM Wards w
),
expanded AS (
    SELECT ward_id, generate_series(1, target_occupied) AS seq
    FROM plan
    WHERE target_occupied > 0
),
new_patients AS (
    SELECT
        e.ward_id,
        n.firstname,
        n.lastname,
        -- дата народження 1940..2015
        DATE '1940-01-01' + (floor(random()*27600))::INT AS birthdate,
        CASE WHEN random() < 0.5 THEN 'M' ELSE 'F' END AS sex,
        LPAD((floor(random()*10000000000))::BIGINT::TEXT, 10, '0') AS phone,
        (SELECT Id FROM Doctors ORDER BY random() LIMIT 1)      AS doctor_id,
        (SELECT Id FROM Departments ORDER BY random() LIMIT 1)  AS dept_id,
        (SELECT Id FROM Diseases ORDER BY random() LIMIT 1)     AS disease_id,
        (SELECT Id FROM Severity ORDER BY random() LIMIT 1)     AS severity_id,
        (SELECT Id FROM Examinations ORDER BY random() LIMIT 1) AS exam_id
    FROM expanded e
    JOIN LATERAL (
        SELECT firstname, lastname
        FROM _name_pool
        ORDER BY random()
        LIMIT 1
    ) n ON TRUE
)
INSERT INTO Patients (
    FirstName, LastName, BirthDate, Sex, Phone,
    WardId, DepartmentId, DoctorId, DiseaseId, SeverityLevel,
    ExaminationId, AdmitDate
)
SELECT
    firstname, lastname, birthdate, sex, phone,
    ward_id, dept_id, doctor_id, disease_id, severity_id,
    exam_id, CURRENT_DATE
FROM new_patients;

-- Оновити фактичну зайнятість
UPDATE Wards w
SET Occupied = COALESCE(p.cnt, 0)
FROM (
    SELECT WardId, COUNT(*)::INT AS cnt
    FROM Patients
    GROUP BY WardId
) p
WHERE w.Id = p.WardId OR p.WardId IS NULL;

-- ======================== Історія фінансування ========================

-- Прив’язати поточні записи для періоду поточного року (якщо відсутні)
WITH base AS (
    SELECT Id, Name, Financing FROM Departments
),
ins_curr AS (
    INSERT INTO Financing (DepartmentId, Name, Financing, PeriodFrom, PeriodTo)
    SELECT b.Id, b.Name, b.Financing,
           make_date(EXTRACT(YEAR FROM CURRENT_DATE)::INT, 1, 1),
           NULL::DATE
    FROM base b
    WHERE NOT EXISTS (
        SELECT 1 FROM Financing f
        WHERE f.DepartmentId = b.Id
          AND f.PeriodFrom = make_date(EXTRACT(YEAR FROM CURRENT_DATE)::INT, 1, 1)
    )
    RETURNING 1
),
ins_prev AS (
    INSERT INTO Financing (DepartmentId, Name, Financing, PeriodFrom, PeriodTo)
    SELECT b.Id, b.Name,
           ROUND(b.Financing * (0.9 + (random()*0.2))::numeric, 2),
           make_date(EXTRACT(YEAR FROM CURRENT_DATE)::INT - 1, 1, 1),
           make_date(EXTRACT(YEAR FROM CURRENT_DATE)::INT - 1, 12, 31)
    FROM base b
    WHERE NOT EXISTS (
        SELECT 1 FROM Financing f
        WHERE f.DepartmentId = b.Id
          AND f.PeriodFrom = make_date(EXTRACT(YEAR FROM CURRENT_DATE)::INT - 1, 1, 1)
    )
    RETURNING 1
)
SELECT 1;

-- Зафіксувати актуальне значення у Departments з поточного періоду (на випадок змін)
UPDATE Departments d
SET Financing = f.Financing
FROM Financing f
WHERE f.DepartmentId = d.Id
  AND f.PeriodTo IS NULL;

-- ======================== Перевірки (опціонально) ========================
-- SELECT Name, Capacity, Occupied FROM Wards ORDER BY Name;
-- SELECT COUNT(*) AS total_patients FROM Patients;
-- SELECT d.Name, f.PeriodFrom, f.PeriodTo, f.Financing FROM Financing f JOIN Departments d ON d.Id=f.DepartmentId ORDER BY d.Name, f.PeriodFrom;


-------------------------------------------------------------------------------------

-- гарантуємо унікальність ПІБ + дата народження
ALTER TABLE Patients
ADD CONSTRAINT ux_patients_fullname_dob UNIQUE (FirstName, LastName, BirthDate);

-- скільки потрібно місць у кожній палаті (0..Capacity)
WITH plan AS (
    SELECT w.Id AS ward_id,
           FLOOR(w.Capacity * (random()*1.0))::INT AS target_occupied
    FROM Wards w
),
expanded AS (
    SELECT plan.ward_id, generate_series(1, plan.target_occupied) AS seq
    FROM plan
    WHERE plan.target_occupied > 0
),
-- створюємо “надлишок” кандидатів і позначаємо порядковим номером у межах палати
candidates AS (
    SELECT
        e.ward_id,
        np.firstname,
        np.lastname,
        (DATE '1940-01-01' + (floor(random()*27600))::INT) AS birthdate,
        CASE WHEN random() < 0.5 THEN 'M' ELSE 'F' END AS sex,
        LPAD((floor(random()*10000000000))::BIGINT::TEXT, 10, '0') AS phone,
        (SELECT Id FROM Doctors ORDER BY random() LIMIT 1)      AS doctor_id,
        (SELECT Id FROM Departments ORDER BY random() LIMIT 1)  AS dept_id,
        (SELECT Id FROM Diseases ORDER BY random() LIMIT 1)     AS disease_id,
        (SELECT Id FROM Severity ORDER BY random() LIMIT 1)     AS severity_id,
        (SELECT Id FROM Examinations ORDER BY random() LIMIT 1) AS exam_id
    FROM expanded e
    CROSS JOIN LATERAL (
        SELECT firstname, lastname FROM _name_pool ORDER BY random() LIMIT 1
    ) np
    CROSS JOIN generate_series(1, 3) dup -- робимо 3x надлишок
),
-- усередині палати залишаємо тільки першу унікальну комбінацію ПІБ+DOB
dedup AS (
    SELECT *
    FROM (
        SELECT c.*,
               ROW_NUMBER() OVER (
                   PARTITION BY c.ward_id, c.firstname, c.lastname, c.birthdate
                   ORDER BY random()
               ) AS rn_same_name
        FROM candidates c
    ) t
    WHERE t.rn_same_name = 1
),
-- тепер для кожної палати беремо рівно стільки записів, скільки потрібно
target AS (
    SELECT e.ward_id, COUNT(*) AS want
    FROM expanded e
    GROUP BY e.ward_id
),
picked AS (
    SELECT *
    FROM (
        SELECT d.*,
               ROW_NUMBER() OVER (PARTITION BY d.ward_id ORDER BY random()) AS rn_pick
        FROM dedup d
    ) x
    JOIN target t ON t.ward_id = x.ward_id
    WHERE x.rn_pick <= t.want
)
INSERT INTO Patients (
    FirstName, LastName, BirthDate, Sex, Phone,
    WardId, DepartmentId, DoctorId, DiseaseId, SeverityLevel,
    ExaminationId, AdmitDate
)
SELECT
    p.firstname, p.lastname, p.birthdate, p.sex, p.phone,
    p.ward_id, p.dept_id, p.doctor_id, p.disease_id, p.severity_id,
    p.exam_id, CURRENT_DATE
FROM picked p
ON CONFLICT (FirstName, LastName, BirthDate) DO NOTHING;

-- оновити зайнятість
UPDATE Wards w
SET Occupied = COALESCE(p.cnt, 0)
FROM (SELECT WardId, COUNT(*)::INT AS cnt FROM Patients GROUP BY WardId) p
WHERE w.Id = p.WardId;