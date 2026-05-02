CREATE DATABASE day3;
USE day3;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) NOT NULL CHECK (salary > 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL UNIQUE,
    teacher_id INT, 
    credits INT NOT NULL,
    tuition_fee DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    score DECIMAL(3, 1), 
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES 
('Nguyễn Văn A', 15000000),
('Trần Thị B', 20000000),
('Lê Văn C', 12000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES 
('Lập trình Web IT', 1, 3, 3000000),
('Mạng máy tính IT', 1, 3, 3500000),
('Cấu trúc dữ liệu', 2, 4, 4000000),
('Kinh tế cơ sở', 3, 2, 2000000),
('Tiếng Anh giao tiếp', 3, 3, 2500000),
('Kỹ năng mềm', NULL, 1, 1000000);

INSERT INTO students (full_name, date_of_birth, gender) VALUES 
('Nguyễn Văn A', '2005-01-01', 'Nam'), ('Trần Thị B', '2005-02-02', 'Nữ'),
('Lê Văn C', '2005-03-03', 'Nam'), ('Phạm Thị D', '2005-04-04', 'Nữ'),
('Vũ Văn E', '2005-05-05', 'Nam'), ('Hoàng Thị F', '2005-06-06', 'Nữ'),
('Đỗ Văn G', '2005-07-07', 'Nam'), ('Bùi Thị H', '2005-08-08', 'Nữ'),
('Mai Văn I', '2005-09-09', 'Nam'), ('Ngô Thị K', '2005-10-10', 'Nữ');

INSERT INTO enrollments (student_id, course_id, enroll_date, score) VALUES 
(1,1,'2026-05-01', 8.5), (1,2,'2026-05-01', 9.0),
(2,1,'2026-05-01', 7.0), (3,3,'2026-05-01', 8.0),
(4,4,'2026-05-01', 6.5), (5,5,'2026-05-01', 9.5),
(6,1,'2026-05-01', 7.5), (7,2,'2026-05-01', 8.2),
(8,3,'2026-05-01', 6.0), (9,4,'2026-05-01', 5.5),
(10,5,'2026-05-01', 8.8), (1,3,'2026-05-01', 7.0),
(2,4,'2026-05-01', 8.5), 
(3,1,'2026-05-01', NULL), (4,2,'2026-05-01', NULL);

UPDATE teachers 
SET salary = salary * 1.1 
WHERE id IN (
    SELECT DISTINCT teacher_id 
    FROM courses 
    WHERE course_name LIKE '%IT%'
);

-- truy vấn dữ liệu
-- Câu 1:
SELECT c.course_name, t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.id;

-- Câu 2: 
SELECT * FROM students WHERE YEAR(date_of_birth) = 2005;

-- Câu 3: 
SELECT s.full_name, s.id, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Lập trình Web IT'
ORDER BY e.score DESC;

-- Câu 4:
SELECT s.full_name AS student_name, c.course_name, t.full_name AS teacher_name
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
JOIN teachers t ON c.teacher_id = t.id;

-- 1. Thống kê 
SELECT t.full_name, COUNT(c.id) AS course_count
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.full_name;

-- 2. Tính tổng doanh thu 
SELECT c.course_name, SUM(c.tuition_fee) AS total_revenue
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.course_name;

-- 3. Tìm những sinh viên đăng ký từ 3 khóa học trở lên
SELECT s.full_name, COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.full_name
HAVING COUNT(e.course_id) >= 3;

-- 4. Đánh giá chất lượng
SELECT c.course_name, AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.course_name
HAVING AVG(e.score) < 5.0;
