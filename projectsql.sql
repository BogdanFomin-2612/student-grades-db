DROP TABLE IF EXISTS grades;
DROP TABLE IF EXISTS subjects;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS teachers;

CREATE TABLE teachers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE subjects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    teacher_id INT NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE grades (
    id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    grade INT CHECK (grade BETWEEN 1 AND 5),
    date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (subject_id) REFERENCES subjects(id)
);

INSERT INTO teachers (name) VALUES 
    ('Mateusz Polak'), 
    ('Ola Marciniec'), 
    ('Aleksandra Jankowska'), 
    ('Dominik Wojciechowski'), 
    ('Martyna Kaczmarek'), 
    ('Filip Tomaszewski'), 
    ('Weronika Sadowska'), 
    ('Michał Piotrowski');

INSERT INTO students (name) VALUES 
    ('Marek Wenta'), 
    ('Max Smirnow'), 
    ('Julia Nowak'), 
    ('Adam Kowalski'), 
    ('Natalia Wiśniewska'), 
    ('Piotr Dąbrowski'), 
    ('Anna Lewandowska'), 
    ('Kacper Zieliński'), 
    ('Emilia Woźniak'), 
    ('Bartosz Mazur'), 
    ('Zuzanna Kubiak'), 
    ('Jakub Szymański'),
	('Katarzyna Wolska'),
	('Damian Lisowski'),
	('Szymon Górski'),
	('Monika Pawlak'),
	('Paulina Stępień'),
	('Rafał Adamczyk'),
	('Agnieszka Zawadzka'),
	('Krystian Michalski'),
	('Weronika Baran'),
	('Daniel Ostrowski');

INSERT INTO subjects (name, teacher_id) VALUES 
    ('Matematyka', 1), 
    ('Programowanie', 2), 
    ('Bazy danych', 3), 
    ('Ekonomia', 4),
    ('Dyskretna', 5), 
    ('Algebra', 6);

INSERT INTO grades (student_id, subject_id, grade, date)
VALUES  
    (1, 1, 5, '2024-03-01'), 
    (1, 2, 3, '2024-03-03'),
    (1, 3, 4, '2024-03-02'),
    (1, 4, 2, '2024-02-29'),
    (1, 5, 5, '2024-03-03'),
    (1, 6, 5, '2024-03-01'),
    (2, 1, 4, '2024-03-02'),
    (2, 2, 3, '2024-02-29'),
    (2, 3, 4, '2024-02-29'),
    (2, 4, 2, '2024-02-29'),
    (2, 5, 4, '2024-03-03'),
    (2, 6, 2, '2024-03-01'),
    (3, 1, 5, '2024-03-02'),
    (3, 2, 1, '2024-02-29'),
    (3, 3, 3, '2024-02-29'),
    (3, 4, 4, '2024-03-03'),
    (3, 5, 3, '2024-03-01'),
    (3, 6, 5, '2024-03-02'),
    (4, 1, 3, '2024-03-02'),
    (4, 2, 5, '2024-02-29'),
    (4, 3, 2, '2024-02-29'),
    (4, 4, 1, '2024-03-03'),
    (4, 5, 3, '2024-03-01'),
    (4, 6, 2, '2024-03-02'),
	(5, 1, 2, '2024-03-05'),
    (5, 2, 4, '2024-03-02'),
    (5, 3, 5, '2024-03-04'),
    (5, 4, 2, '2024-03-04'),
    (5, 5, 5, '2024-03-01'),
    (5, 6, 2, '2024-03-03'),
    (6, 1, 5, '2024-02-29'),
    (6, 2, 3, '2024-03-03'),
    (6, 3, 5, '2024-02-29'),
    (6, 4, 3, '2024-03-02'),
    (6, 5, 3, '2024-02-29'),
    (6, 6, 1, '2024-03-01'),
    (7, 1, 1, '2024-03-03'),
    (7, 2, 4, '2024-03-03'),
    (7, 3, 2, '2024-03-02'),
    (7, 4, 4, '2024-02-29'),
    (7, 5, 2, '2024-03-05'),
    (7, 6, 1, '2024-03-01'),
    (8, 1, 3, '2024-02-29'),
    (8, 2, 5, '2024-03-02'),
    (8, 3, 3, '2024-03-04'),
    (8, 4, 5, '2024-03-02'),
    (8, 5, 5, '2024-03-05'),
    (8, 6, 2, '2024-03-03'),
    (9, 1, 1, '2024-02-29'),
    (9, 2, 5, '2024-03-05'),
    (9, 3, 2, '2024-03-01'),
    (9, 4, 2, '2024-03-03'),
    (9, 5, 1, '2024-03-04'),
    (9, 6, 1, '2024-03-04'),
    (10, 1, 3, '2024-03-05'),
    (10, 2, 3, '2024-03-04'),
    (10, 3, 2, '2024-03-05'),
    (10, 4, 2, '2024-03-01'),
    (10, 5, 5, '2024-03-03'),
    (10, 6, 1, '2024-02-29'),
    (11, 1, 5, '2024-03-03'),
    (11, 2, 2, '2024-03-03'),
    (11, 3, 2, '2024-03-03'),
    (11, 4, 5, '2024-03-01'),
    (11, 5, 5, '2024-03-04'),
    (11, 6, 3, '2024-02-29'),
    (12, 1, 1, '2024-03-03'),
    (12, 2, 3, '2024-03-04'),
    (12, 3, 5, '2024-02-29'),
    (12, 4, 1, '2024-03-04'),
    (12, 5, 3, '2024-03-05'),
    (12, 6, 3, '2024-03-01'),
    (13, 1, 4, '2024-02-29'),
    (13, 2, 4, '2024-03-01'),
    (13, 3, 2, '2024-03-01'),
    (13, 4, 3, '2024-03-05'),
    (13, 5, 5, '2024-03-05'),
    (13, 6, 5, '2024-03-05'),
    (14, 1, 1, '2024-03-03'),
    (14, 2, 2, '2024-03-03'),
    (14, 3, 2, '2024-02-29'),
    (14, 4, 5, '2024-03-03'),
    (14, 5, 4, '2024-03-03'),
    (14, 6, 1, '2024-03-02'),
	(15, 1, 4, '2024-03-01'),
    (15, 2, 2, '2024-03-05'),
    (15, 3, 3, '2024-03-04'),
    (15, 4, 5, '2024-02-29'),
    (15, 5, 1, '2024-03-03'),
    (15, 6, 2, '2024-03-02'),
    (16, 1, 3, '2024-03-02'),
    (16, 2, 5, '2024-03-04'),
    (16, 3, 4, '2024-03-05'),
    (16, 4, 2, '2024-03-01'),
    (16, 5, 3, '2024-03-05'),
    (16, 6, 1, '2024-02-29'),
    (17, 1, 1, '2024-03-03'),
    (17, 2, 4, '2024-03-02'),
    (17, 3, 5, '2024-03-05'),
    (17, 4, 3, '2024-02-29'),
    (17, 5, 2, '2024-03-01'),
    (17, 6, 1, '2024-03-03'),
    (18, 1, 2, '2024-02-29'),
    (18, 2, 5, '2024-03-01'),
    (18, 3, 3, '2024-03-04'),
    (18, 4, 4, '2024-03-02'),
    (18, 5, 2, '2024-03-03'),
    (18, 6, 5, '2024-03-05'),
    (19, 1, 4, '2024-03-02'),
    (19, 2, 3, '2024-03-05'),
    (19, 3, 5, '2024-02-29'),
    (19, 4, 2, '2024-03-03'),
    (19, 5, 1, '2024-03-01'),
    (19, 6, 5, '2024-03-04'),
    (20, 1, 2, '2024-03-04'),
    (20, 2, 3, '2024-02-29'),
    (20, 3, 5, '2024-03-05'),
    (20, 4, 1, '2024-03-01'),
    (20, 5, 3, '2024-03-02'),
    (20, 6, 4, '2024-03-03'),
    (21, 1, 1, '2024-02-29'),
    (21, 2, 5, '2024-03-02'),
    (21, 3, 2, '2024-03-03'),
    (21, 4, 4, '2024-03-05'),
    (21, 5, 5, '2024-03-01'),
    (21, 6, 3, '2024-03-04'),
    (22, 1, 2, '2024-03-03'),
    (22, 2, 3, '2024-03-05'),
    (22, 3, 4, '2024-02-29'),
    (22, 4, 1, '2024-03-01'),
    (22, 5, 2, '2024-03-02'),
    (22, 6, 5, '2024-03-04');

SELECT 
-- DENSE_RANK() assigns each student a unique number that repeats across all of that student's rows
    DENSE_RANK() OVER (ORDER BY s.id) AS student_id,
	-- Student name
    s.name AS student_name,
	-- Subject name
    sub.name AS subject_name,
	-- Name of the teacher who teaches the subject
    t.name AS teacher_name,
	-- Student's grade in this subject
    g.grade,
	-- Date the grade was given
    g.date
FROM grades g -- Take data from the grades table
JOIN students s ON g.student_id = s.id -- Join `grades` with `students`
JOIN subjects sub ON g.subject_id = sub.id -- Join `grades` with `subjects`
JOIN teachers t ON sub.teacher_id = t.id; -- Join `subjects` with `teachers`

