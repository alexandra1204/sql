--
-- Файл сгенерирован с помощью SQLiteStudio v3.4.4 в Сб июн 1 21:58:53 2024
--
-- Использованная кодировка текста: System
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Таблица: grades
CREATE TABLE IF NOT EXISTS grades (ID INTEGER PRIMARY KEY AUTOINCREMENT, Студент INTEGER REFERENCES students (ID), Предмет INTEGER REFERENCES subjects (ID), Преподаватель INTEGER REFERENCES teachers (ID), Оценка INTEGER, Дата TEXT);
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (1, 1, 1, 2, 3, '01.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (2, 2, 2, 3, 5, '01.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (3, 5, 2, 3, 5, '01.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (4, 4, 1, 1, 5, '01.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (5, 4, 3, 2, 4, '01.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (6, 3, 1, 1, 4, '02.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (7, 6, 3, 3, 5, '02.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (8, 9, 2, 1, 5, '02.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (9, 8, 2, 3, 3, '03.05.2024');
INSERT INTO grades (ID, Студент, Предмет, Преподаватель, Оценка, Дата) VALUES (10, 7, 1, 1, 3, '03.05.2024');

-- Таблица: students
CREATE TABLE IF NOT EXISTS students (ID INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL);
INSERT INTO students (ID, name) VALUES (1, 'Алексей Иванов');
INSERT INTO students (ID, name) VALUES (2, 'Мария Петрова');
INSERT INTO students (ID, name) VALUES (3, 'Иван Смирнов');
INSERT INTO students (ID, name) VALUES (4, 'Ольга Соколова');
INSERT INTO students (ID, name) VALUES (5, 'Дмитрий Кузнецов');
INSERT INTO students (ID, name) VALUES (6, 'Елена Попова');
INSERT INTO students (ID, name) VALUES (7, 'Сергей Лебедев');
INSERT INTO students (ID, name) VALUES (8, 'Анна Морозова');
INSERT INTO students (ID, name) VALUES (9, 'Николай Васильев');
INSERT INTO students (ID, name) VALUES (10, 'Татьяна Михайлова');

-- Таблица: subjects
CREATE TABLE IF NOT EXISTS subjects (ID INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL);
INSERT INTO subjects (ID, name) VALUES (1, 'Основы программирования');
INSERT INTO subjects (ID, name) VALUES (2, 'Базы данных');
INSERT INTO subjects (ID, name) VALUES (3, 'Веб-разработка');

-- Таблица: teachers
CREATE TABLE IF NOT EXISTS teachers (ID INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL);
INSERT INTO teachers (ID, name) VALUES (1, 'Борисов А. М.');
INSERT INTO teachers (ID, name) VALUES (2, 'Коваленко И. Н.');
INSERT INTO teachers (ID, name) VALUES (3, 'Петров Ю. К.');

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
