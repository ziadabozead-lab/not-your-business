-- 1. Wipe old data to ensure a clean slate
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS classes;

-- 2. Create tables
CREATE TABLE classes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    class_name TEXT NOT NULL
);

CREATE TABLE students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_name TEXT NOT NULL,
    class_id INTEGER REFERENCES classes(id),
    math_mark INTEGER,
    science_mark INTEGER,
    english_mark INTEGER,
    ss_mark INTEGER,
    arabic_mark INTEGER
);

-- 3. Populate classes data (Matches IDs 1, 2, and 3)
INSERT INTO classes (id, class_name) VALUES
(1, 'Class A'),
(2, 'Class B'),
(3, 'Class C');

-- 4. Populate students data
INSERT INTO students (student_name, class_id, math_mark, science_mark, english_mark, ss_mark, arabic_mark) VALUES
('Yasmin Adly', 1, 81, 79, 84, 83, 90),
('Khaled Reda', 2, 73, 76, 70, 75, 78),
('Salma Nasser', 3, 91, 89, 93, 88, 92),
('Amr Sobhy', 1, 64, 69, 61, 66, 71),
('Heba Wael', 2, 87, 84, 90, 86, 89),
('Mostafa Anwar', 3, 58, 62, 55, 60, 64),
('Nada Fouad', 1, 96, 94, 97, 95, 98),
('Sherif Gamal', 2, 70, 73, 68, 71, 76),
('Aya Ramadan', 3, 84, 88, 82, 87, 85),
('Mahmoud Zaki', 1, 62, 66, 60, 64, 68),
('Rawan Emad', 2, 93, 90, 95, 92, 96),
('Islam Fawzy', 3, 75, 78, 73, 77, 80),
('Menna Adel', 1, 88, 86, 91, 89, 93),
('Waleed Hamdy', 2, 59, 63, 57, 61, 66),
('Dalia Shawky', 3, 92, 95, 90, 93, 91);