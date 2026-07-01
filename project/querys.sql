-- Top 3 students in math
SELECT * FROM 
    (SELECT 'Math' AS subject,
    student_name, math_mark AS mark
    FROM students 
    ORDER BY math_mark 
    DESC LIMIT 3);

-- Top 3 students in science
SELECT * FROM 
    (SELECT 'Science' AS subject,
    student_name, science_mark AS mark
    FROM students 
    ORDER BY science_mark 
    DESC LIMIT 3);

-- Top 3 students in English
SELECT * FROM 
    (SELECT 'English' AS subject,
    student_name, english_mark AS mark
    FROM students
    ORDER BY english_mark 
    DESC LIMIT 3);

-- Top 3 students in social studies
SELECT * FROM 
    (SELECT 'Social Studies' AS subject,
    student_name, ss_mark AS mark
    FROM students
    ORDER BY ss_mark
    DESC LIMIT 3);

-- Top 3 students in Arabic
SELECT * FROM (SELECT 'Arabic' AS subject,
    student_name, arabic_mark AS mark
    FROM students
    ORDER BY arabic_mark
    DESC LIMIT 3);

------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------

-- Least 3 students in math
SELECT * FROM 
    (SELECT 'Math' AS subject,
    student_name, math_mark AS mark
    FROM students 
    ORDER BY math_mark 
    ASC LIMIT 3);

-- Least 3 students in science
SELECT * FROM 
    (SELECT 'Science' AS subject,
    student_name, science_mark AS mark
    FROM students 
    ORDER BY science_mark 
    ASC LIMIT 3);

-- Least 3 students in English
SELECT * FROM 
    (SELECT 'English' AS subject,
    student_name, english_mark AS mark
    FROM students
    ORDER BY english_mark 
    ASC LIMIT 3);

-- Least 3 students in social studies
SELECT * FROM 
    (SELECT 'Social Studies' AS subject,
    student_name, ss_mark AS mark
    FROM students
    ORDER BY ss_mark
    ASC LIMIT 3);

-- Least 3 students in Arabic
SELECT * FROM (SELECT 'Arabic' AS subject,
    student_name, arabic_mark AS mark
    FROM students
    ORDER BY arabic_mark
    ASC LIMIT 3);

------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------

-- Math failures
SELECT student_name, math_mark AS mark 
FROM students 
WHERE math_mark < 70;

-- Science failures
SELECT student_name, science_mark AS mark 
FROM students 
WHERE science_mark < 70;

-- English failures
SELECT student_name, english_mark AS mark 
FROM students 
WHERE english_mark < 70;

-- Social Studies failures
SELECT student_name, ss_mark AS mark 
FROM students 
WHERE ss_mark < 70;

-- Arabic failures
SELECT student_name, arabic_mark AS mark 
FROM students 
WHERE arabic_mark < 70;

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Who will repeat the year? (Students who failed in more than 2 subjects)
SELECT *,
       (CASE WHEN math_mark < 70 THEN 1 ELSE 0 END +
        CASE WHEN science_mark < 70 THEN 1 ELSE 0 END +
        CASE WHEN english_mark < 70 THEN 1 ELSE 0 END +
        CASE WHEN ss_mark < 70 THEN 1 ELSE 0 END +
        CASE WHEN arabic_mark < 70 THEN 1 ELSE 0 END) AS failed_subjects
FROM students
WHERE (CASE WHEN math_mark < 70 THEN 1 ELSE 0 END +
       CASE WHEN science_mark < 70 THEN 1 ELSE 0 END +
       CASE WHEN english_mark < 70 THEN 1 ELSE 0 END +
       CASE WHEN ss_mark < 70 THEN 1 ELSE 0 END +
       CASE WHEN arabic_mark < 70 THEN 1 ELSE 0 END) > 2;

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- who will join the summer school? (Students who failed in 1 or 2 subjects)
SELECT *,
       (CASE WHEN math_mark < 70 THEN 1 ELSE 0 END +
        CASE WHEN science_mark < 70 THEN 1 ELSE 0 END +
        CASE WHEN english_mark < 70 THEN 1 ELSE 0 END +
        CASE WHEN ss_mark < 70 THEN 1 ELSE 0 END +
        CASE WHEN arabic_mark < 70 THEN 1 ELSE 0 END) AS SSS
FROM students
WHERE (CASE WHEN math_mark < 70 THEN 1 ELSE 0 END +
       CASE WHEN science_mark < 70 THEN 1 ELSE 0 END +
       CASE WHEN english_mark < 70 THEN 1 ELSE 0 END +
       CASE WHEN ss_mark < 70 THEN 1 ELSE 0 END +
       CASE WHEN arabic_mark < 70 THEN 1 ELSE 0 END) BETWEEN 1 AND 2;

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

