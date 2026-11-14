IF OBJECT_ID('Study_plan', 'U') IS NOT NULL DROP TABLE Study_plan;
IF OBJECT_ID('Teacher_discipline', 'U') IS NOT NULL DROP TABLE Teacher_discipline;
IF OBJECT_ID('Teacher', 'U') IS NOT NULL DROP TABLE Teacher;
IF OBJECT_ID('Job_position', 'U') IS NOT NULL DROP TABLE Job_position;
IF OBJECT_ID('Discipline', 'U') IS NOT NULL DROP TABLE Discipline;
IF OBJECT_ID('Specialty', 'U') IS NOT NULL DROP TABLE Specialty;

-- Таблица Должность
CREATE TABLE Job_position (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL UNIQUE,
    lecture_hours_norm INT NOT NULL CHECK (lecture_hours_norm >= 0),
    practice_hours_norm INT NOT NULL CHECK (practice_hours_norm >= 0)
);

-- Таблица Преподаватель
CREATE TABLE Teacher (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    full_name NVARCHAR(150) NOT NULL,
    job_position_id BIGINT NOT NULL REFERENCES Job_position(id) ON DELETE NO ACTION
);

-- Таблица Дисциплина
CREATE TABLE Discipline (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(150) NOT NULL UNIQUE
);

-- Таблица Преподаватель-Дисциплина (какие дисциплины может вести преподаватель)
CREATE TABLE Teacher_discipline (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    teacher_id BIGINT NOT NULL REFERENCES Teacher(id) ON DELETE CASCADE,
    discipline_id BIGINT NOT NULL REFERENCES Discipline(id) ON DELETE CASCADE,
    UNIQUE (teacher_id, discipline_id)
);

-- Таблица Специальность
CREATE TABLE Specialty (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    code NVARCHAR(8) NOT NULL UNIQUE CHECK (code LIKE '[0-9][0-9].[0-9][0-9].[0-9][0-9]'),
    name NVARCHAR(200) NOT NULL
);

-- Таблица Учебный план
CREATE TABLE Study_plan (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    teacher_id BIGINT NOT NULL REFERENCES Teacher(id) ON DELETE NO ACTION,
    discipline_id BIGINT NOT NULL REFERENCES Discipline(id) ON DELETE NO ACTION,
    specialty_id BIGINT NOT NULL REFERENCES Specialty(id) ON DELETE NO ACTION,
    academic_year NVARCHAR(9) NOT NULL CHECK (academic_year LIKE '[0-9][0-9][0-9][0-9]/[0-9][0-9][0-9][0-9]'),
    course INT NOT NULL CHECK (course BETWEEN 1 AND 6),
    semester INT NOT NULL CHECK (semester IN (1, 2)),
    lecture_hours INT NOT NULL CHECK (lecture_hours >= 0),
    practice_hours INT NOT NULL CHECK (practice_hours >= 0),
    report_type NVARCHAR(20) NOT NULL CHECK (report_type IN (N'Экзамен', N'Зачёт')),
    CHECK (lecture_hours + practice_hours > 0),
    UNIQUE (academic_year, specialty_id, discipline_id, course, semester)
);

INSERT INTO Job_position (name, lecture_hours_norm, practice_hours_norm) VALUES
(N'Ассистент', 0, 850),
(N'Преподаватель', 100, 750),
(N'Старший преподаватель', 250, 550),
(N'Доцент', 350, 450),
(N'Профессор', 400, 350),
(N'Заведующий кафедрой', 300, 300),
(N'Заместитель заведующего кафедрой', 300, 400),
(N'Декан факультета', 150, 150),
(N'Заместитель декана', 200, 250),
(N'Преподаватель-совместитель', 50, 250);

INSERT INTO Teacher (full_name, job_position_id) VALUES
(N'Иванов Сергей Петрович', 5),
(N'Петрова Анна Викторовна', 4),
(N'Смирнов Алексей Игоревич', 3),
(N'Кузнецова Мария Олеговна', 2),
(N'Соколов Дмитрий Андреевич', 1),
(N'Попова Елена Сергеевна', 6),
(N'Лебедев Николай Владимирович', 4),
(N'Новикова Ольга Дмитриевна', 3),
(N'Морозов Игорь Николаевич', 8),
(N'Волкова Татьяна Александровна', 9),
(N'Фёдоров Артём Максимович', 10),
(N'Зайцева Ирина Павловна', 4);

INSERT INTO Discipline (name) VALUES
(N'Базы данных'),
(N'Программирование'),
(N'Алгоритмы и структуры данных'),
(N'Математический анализ'),
(N'Линейная алгебра'),
(N'Дискретная математика'),
(N'Операционные системы'),
(N'Компьютерные сети'),
(N'Объектно-ориентированное программирование'),
(N'Web-программирование'),
(N'Информационная безопасность'),
(N'Английский язык');

INSERT INTO Teacher_discipline (teacher_id, discipline_id) VALUES
(1, 4),
(1, 5),
(1, 6),
(2, 1),
(2, 7),
(2, 9),
(3, 2),
(3, 3),
(3, 9),
(4, 4),
(4, 5),
(5, 2),
(5, 10),
(6, 1),
(6, 3),
(7, 7),
(7, 8),
(8, 10),
(8, 9),
(8, 2),
(9, 6),
(10, 12),
(11, 11),
(11, 8),
(12, 11),
(12, 1);

INSERT INTO Specialty (code, name) VALUES
(N'09.03.01', N'Информатика и вычислительная техника'),
(N'09.03.02', N'Информационные системы и технологии'),
(N'09.03.03', N'Прикладная информатика'),
(N'09.03.04', N'Программная инженерия'),
(N'01.03.02', N'Прикладная математика и информатика'),
(N'02.03.03', N'Математическое обеспечение и администрирование информационных систем'),
(N'10.03.01', N'Информационная безопасность'),
(N'38.03.05', N'Бизнес-информатика'),
(N'27.03.04', N'Управление в технических системах'),
(N'01.03.04', N'Прикладная математика');

INSERT INTO Study_plan (teacher_id, discipline_id, specialty_id, academic_year, course, semester, lecture_hours, practice_hours, report_type) VALUES
(1, 4, 4, N'2026/2027', 1, 1, 36, 36, N'Экзамен'),
(1, 5, 4, N'2026/2027', 1, 1, 18, 36, N'Экзамен'),
(3, 2, 4, N'2026/2027', 1, 1, 36, 54, N'Экзамен'),
(10, 12, 4, N'2026/2027', 1, 1, 0, 36, N'Зачёт'),
(9, 6, 4, N'2026/2027', 1, 2, 36, 36, N'Экзамен'),
(5, 2, 4, N'2026/2027', 1, 2, 0, 54, N'Зачёт'),
(10, 12, 4, N'2026/2027', 1, 2, 0, 36, N'Зачёт'),
(3, 3, 4, N'2026/2027', 2, 1, 36, 36, N'Экзамен'),
(8, 9, 4, N'2026/2027', 2, 1, 36, 54, N'Экзамен'),
(7, 7, 4, N'2026/2027', 2, 1, 18, 36, N'Зачёт'),
(2, 1, 4, N'2026/2027', 2, 1, 36, 36, N'Экзамен'),
(7, 8, 4, N'2026/2027', 2, 2, 36, 36, N'Экзамен'),
(5, 10, 4, N'2026/2027', 2, 2, 18, 54, N'Зачёт'),
(6, 1, 1, N'2026/2027', 3, 1, 36, 36, N'Экзамен'),
(2, 7, 1, N'2026/2027', 2, 1, 36, 36, N'Экзамен'),
(1, 4, 1, N'2026/2027', 1, 1, 54, 54, N'Экзамен'),
(4, 5, 1, N'2026/2027', 1, 1, 0, 36, N'Зачёт'),
(12, 1, 2, N'2026/2027', 3, 1, 36, 36, N'Экзамен'),
(8, 10, 2, N'2026/2027', 3, 1, 18, 36, N'Зачёт'),
(11, 11, 7, N'2026/2027', 2, 1, 36, 36, N'Экзамен'),
(12, 11, 7, N'2026/2027', 3, 1, 36, 18, N'Экзамен'),
(11, 8, 7, N'2026/2027', 2, 2, 36, 36, N'Экзамен'),
(4, 4, 5, N'2026/2027', 1, 1, 36, 72, N'Экзамен'),
(1, 6, 5, N'2026/2027', 1, 2, 36, 36, N'Экзамен'),
(6, 3, 6, N'2026/2027', 2, 1, 36, 36, N'Экзамен'),
(2, 9, 3, N'2026/2027', 2, 1, 36, 36, N'Зачёт'),
(10, 12, 8, N'2026/2027', 1, 1, 0, 36, N'Зачёт'),
(8, 2, 8, N'2026/2027', 1, 1, 36, 36, N'Экзамен'),
(7, 8, 9, N'2026/2027', 3, 1, 36, 18, N'Зачёт'),
(4, 5, 10, N'2026/2027', 1, 1, 0, 54, N'Зачёт'),
(9, 6, 10, N'2026/2027', 1, 1, 36, 36, N'Экзамен');
