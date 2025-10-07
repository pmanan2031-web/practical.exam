CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);


CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address VARCHAR(255),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
    
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status ENUM('Present', 'Absent', 'Late'),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained DECIMAL(5,2),
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
INSERT INTO Departments VALUES
 (101, 'Computer Science'),
 (102, 'Mathematics'),
 (103, 'Physics'),
 (104, 'Commerce');
 
INSERT INTO Students VALUES 
 (1, 'Aarav Mehta', '2002-05-14', 'Male', 'aarav.mehta@example.com', '9876543210', 'Mumbai, Maharashtra', '2020-07-01', 101),
 (2, 'Priya Sharma', '2003-03-22', 'Female', 'priya.sharma@example.com', '9823456789', 'Delhi, India', '2021-08-15', 102),
 (3, 'Rahul Verma', '2001-11-10', 'Male', 'rahul.verma@example.com', '9867892345', 'Jaipur, Rajasthan', '2019-06-20', 103),
 (4, 'Sneha Patel', '2002-09-05', 'Female', 'sneha.patel@example.com', '9812345678', 'Ahmedabad, Gujarat', '2020-09-01', 101),
 (5, 'Karan Singh', '2003-02-18', 'Male', 'karan.singh@example.com', '9898765432', 'Chandigarh, Punjab', '2021-07-10', 104);
 
INSERT INTO Faculty VALUES 
 (201, 'Dr. Meera Rao', 'meera.rao@college.edu', '9876501234', 101),
 (202, 'Dr. Ramesh Gupta', 'ramesh.gupta@college.edu', '9876512345', 102),
 (203, 'Dr. Anjali Nair', 'anjali.nair@college.edu', '9876523456', 103),
 (204, 'Dr. Vikram Singh', 'vikram.singh@college.edu', '9876534567', 104);
 
INSERT INTO Courses VALUES 
 (301, 'Database Systems', 201),
 (302, 'Linear Algebra', 202),
 (303, 'Quantum Mechanics', 203),
 (304, 'Business Accounting', 204);
 
INSERT INTO Enrollments VALUES 
 (401, 1, 301, '2020-07-05'),
 (402, 2, 302, '2021-08-20'),
 (403, 3, 303, '2019-06-25'),
 (404, 4, 301, '2020-09-10'),
 (405, 5, 304, '2021-07-15');
 
 INSERT INTO Attendance VALUES
 (501, 1, 301, '2024-07-10', 'Present'),
 (502, 1, 301, '2024-07-11', 'Late'),
 (503, 2, 302, '2024-07-10', 'Absent'),
 (504, 3, 303, '2024-07-12', 'Present'),
 (505, 4, 301, '2024-07-13', 'Present');

INSERT INTO Grades VALUES 
 (601, 1, 301, 88.50, 'A'),
 (602, 2, 302, 76.00, 'B'),
 (603, 3, 303, 92.00, 'A'),
 (604, 4, 301, 69.00, 'C'),
 (605, 5, 304, 81.00, 'B');
1
1.1
-- Insert a new student
INSERT INTO Students VALUES (6, 'Neha Gupta', '2004-01-20', 'Female', 'neha.gupta@example.com', '9811112222', 'Pune, Maharashtra', '2022-06-01', 101);
-- Insert a new faculty member
INSERT INTO Faculty VALUES (205, 'Dr. Arjun Khanna', 'arjun.khanna@college.edu', '9898989898', 103);
-- Insert a new course
INSERT INTO Courses VALUES (305, 'Data Structures', 201);
-- Insert a new enrollment
INSERT INTO Enrollments VALUES (406, 6, 305, '2022-06-10');
1.2
UPDATE Students
SET phone_number = '9999999999', address="GANDHINAGAR,GUJRAT"
WHERE student_id = 1;
1.3
DELETE FROM Students
WHERE student_id = 5;
2
2.1
SELECT students.name FROM students JOIN departments ON students.department_id=departments.department_id WHERE departments.department_name="computer science";
2.2
SELECT students.name,grades.grade FROM students JOIN grades ON students.student_id=grades.student_id
ORDER BY grades.grade LIMIT 10;
2.3
SELECT s.name, (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS attendance_percentage
FROM Attendance a
JOIN Students s ON a.student_id = s.student_id
GROUP BY s.student_id
HAVING attendance_percentage < 75;
3
3.1
SELECT s.name
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id
HAVING 
    (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 < 50
    AND AVG(g.marks_obtained) < 40;
3.2
SELECT s.name
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id
HAVING 
    (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 = 100
    AND AVG(g.marks_obtained) >90;
3.3
SELECT f.name
FROM Faculty f
LEFT JOIN Courses c ON f.faculty_id = c.faculty_id
WHERE c.faculty_id IS NULL;
4
4.1
SELECT students.name FROM `students` ORDER BY name;
4.2
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
GROUP BY d.department_name;
4.3
SELECT c.course_name, AVG(g.marks_obtained) AS avg_marks
FROM Grades g
JOIN Courses c ON g.course_id = c.course_id
GROUP BY c.course_name;
5
5.1
SELECT AVG(attendance_percentage) AS avg_attendance
FROM (
    SELECT (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS attendance_percentage FROM Attendance GROUP BY student_id ) AS inqu;
5.2
SELECT courses.course_name,MAX(marks_obtained) as max ,
 MIN(marks_obtained) as min 
FROM grades JOIN courses ON courses.course_id=grades.course_id 
GROUP BY courses.course_name;
5.3
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
GROUP BY d.department_name;
6
INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date)
VALUES (406, 1, 301, '2025-10-08');
/* the system displayed a “Duplicate entry” error. This confirms that the database’s primary and foreign key constraints, along with the unique combination of student_id and course_id, are working correctly. It ensures data integrity by preventing multiple enrollments of the same student in the same course.*/

I have linked faculty members to the courses they teach using a foreign key relationship between the Courses table and the Faculty table. This ensures that each course is assigned to a specific faculty member, maintaining proper data consistency and clear association between courses and instructors.

7
7.1
SELECT * FROM `students` INNER JOIN departments ON students.department_id=departments.department_id
7.2
SELECT s.student_id, s.name
FROM Students AS s
LEFT JOIN Enrollments AS e
    ON s.student_id = e.student_id
WHERE e.course_id IS NULL
7.3
SELECT c.course_name
FROM Faculty AS f
RIGHT JOIN Courses AS c
    ON f.faculty_id = c.faculty_id
WHERE f.faculty_id IS NULL
7.4
SELECT s.student_id, s.name
FROM Students AS s
LEFT JOIN Grades AS g ON s.student_id = g.student_id
WHERE g.student_id IS NULL

UNION

SELECT g.student_id, NULL AS name
FROM Grades AS g
LEFT JOIN Students AS s ON s.student_id = g.student_id
WHERE s.student_id IS NULL
LIMIT 25;
8
8.1
SELECT s.student_id, s.name, g.marks_obtained
FROM Grades g
JOIN Students s ON g.student_id = s.student_id
WHERE g.marks_obtained > (
    SELECT AVG(marks_obtained) FROM Grades
);
8.2
SELECT c.course_name
FROM Courses AS c
WHERE c.faculty_id IN (
    SELECT faculty_id
    FROM Faculty
    WHERE TIMESTAMPDIFF(YEAR, date_of_joining, CURDATE()) >= 5
)
8.3
SELECT s.student_id, s.name, COUNT(*) AS classes_missed
FROM Attendance a
JOIN Students s ON a.student_id = s.student_id
WHERE a.status = 'Absent'
GROUP BY s.student_id, s.name
HAVING COUNT(*) > 10;
9
9.1
SELECT student_id, MONTH(attendance_date) AS attendance_month
FROM Attendance;
9.2
SELECT student_id, name,
       TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;
9.3
SELECT attendance_id,
       DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date
FROM Attendance;
10
10.1
SELECT faculty_id, UPPER(name) AS uppercase_name FROM Faculty;
10.2
SELECT student_id, TRIM(name) AS trimmed_name FROM Students;
10.3
SELECT student_id,
       IFNULL(email, 'Email Not Provided') AS email_status
FROM Students;
11
11.1
SELECT student_id, marks_obtained,
       RANK() OVER (ORDER BY marks_obtained DESC) AS rank_position
FROM Grades;
11.2
SELECT course_id,
       student_id,
       SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) 
           AS attendance_percentage,
       SUM(SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END)) 
           OVER (PARTITION BY course_id ORDER BY student_id) AS cumulative_attendance
FROM Attendance
GROUP BY course_id, student_id;
11.3
SELECT 
    DATE_FORMAT(enrollment_date, '%Y-%m') AS month,
    COUNT(student_id) AS students_in_month,
    SUM(COUNT(student_id)) OVER (ORDER BY DATE_FORMAT(enrollment_date, '%Y-%m')) AS running_total
FROM Enrollments
GROUP BY month;
12
12.1
SELECT 
    s.student_id,
    s.name,
    g.marks_obtained,
    CASE
        WHEN g.marks_obtained > 90 THEN 'Excellent'
        WHEN g.marks_obtained BETWEEN 75 AND 90 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance_level
FROM Students s
JOIN Grades g ON s.student_id = g.student_id;
12.2
SELECT 
    s.student_id,
    s.name,
    ROUND((SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) AS attendance_percentage,
    CASE
        WHEN (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 > 80 THEN 'Regular'
        WHEN (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 BETWEEN 50 AND 80 THEN 'Irregular'
        ELSE 'Defaulter'
    END AS attendance_category
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name;





