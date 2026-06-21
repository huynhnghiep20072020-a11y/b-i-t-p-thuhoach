CREATE TABLE students(
    student_id INT PRIMARY KEY,         
    full_name VARCHAR(100),             
    gender VARCHAR(10),                 
    age INT                             
);

CREATE TABLE courses(
    course_id INT PRIMARY KEY,         
    course_name VARCHAR(100),          
    tuition_fee DECIMAL(10,2)           
);


CREATE TABLE enrollments(
    enrollment_id INT PRIMARY KEY,     
    student_id INT,                     
    course_id INT,                     
    enroll_date DATE,                  
    score DECIMAL(4,2),                 
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(course_id) REFERENCES courses(course_id)
);

INSERT INTO students VALUES
(1, 'Huynh Nhon Nguyen Nghiep', 'Male', 19),
(2, 'Nguyen Van Hieu', 'Male', 19),
(3, 'Tran Thi Vy', 'Female', 19),
(4, 'Le Van An', 'Male', 20),
(5, 'Pham Thi Binh', 'Female', 21),
(6, 'Hoang Van Cuong', 'Male', 20),
(7, 'Do Thi Dung', 'Female', 22),
(8, 'Ngo Van Em', 'Male', 19),
(9, 'Vu Thi Giang', 'Female', 20),
(10, 'Trinh Van Hung', 'Male', 21);

INSERT INTO courses VALUES
(1, 'Java', 5000000),
(2, 'Python', 4500000),
(3, 'MySQL', 3000000),
(4, 'ReactJS', 4000000),
(5, 'Testing', 3500000);

INSERT INTO enrollments VALUES
(1, 1, 1, '2026-01-10', 8.5),
(2, 1, 3, '2026-01-12', 9.0),
(3, 2, 2, '2026-02-15', 7.5),
(4, 2, 4, '2026-02-20', 8.0),
(5, 3, 1, '2026-01-10', 9.5),
(6, 3, 5, '2026-03-01', 8.0),
(7, 4, 3, '2026-01-12', 6.5),
(8, 5, 2, '2026-02-15', 7.0),
(9, 6, 4, '2026-02-20', 8.5),
(10, 7, 1, '2026-01-10', 5.5),
(11, 8, 5, '2026-03-01', 9.0),
(12, 9, 3, '2026-01-12', 7.0),
(13, 10, 2, '2026-02-15', 6.0),
(14, 1, 4, '2026-02-20', 8.5),
(15, 2, 1, '2026-01-10', 7.0);

-- Câu 1 Hiển thị toàn bộ sinh viên 
SELECT * FROM students;

-- Câu 2 Hiển thị Tên sinh viên, Tuổi sử dụng Alias 
SELECT full_name AS 'Tên sinh viên', age AS 'Tuổi' FROM students;

-- Câu 3 Cập nhật tuổi của một sinh viên bất kỳ theo mã sinh viên 
UPDATE students SET age = 20 WHERE student_id = 1;

-- Câu 4 Xóa một bản ghi đăng ký học 
DELETE FROM enrollments WHERE enrollment_id = 15;

-- Câu 5 Đếm số lượng sinh viên 
SELECT COUNT(*) AS total_students FROM students;

-- Câu 6 Tính Điểm cao nhất, thấp nhất, trung bình 
SELECT 
    MAX(score) AS max_score, 
    MIN(score) AS min_score, 
    AVG(score) AS avg_score 
FROM enrollments;

-- Câu 7 Tính tổng học phí của tất cả khóa học 
SELECT SUM(tuition_fee) AS total_tuition_fee FROM courses;

-- Câu 8 Đếm số sinh viên theo từng khóa học 
SELECT c.course_name, COUNT(e.student_id) AS total_student 
FROM courses c 
LEFT JOIN enrollments e ON c.course_id = e.course_id 
GROUP BY c.course_name;

-- Câu 9 Tính điểm trung bình của từng khóa học 
SELECT c.course_name, AVG(e.score) AS avg_score 
FROM courses c 
JOIN enrollments e ON c.course_id = e.course_id 
GROUP BY c.course_name;

-- Câu 10 Tìm khóa học có trên 2 sinh viên 
SELECT c.course_name 
FROM courses c 
JOIN enrollments e ON c.course_id = e.course_id 
GROUP BY c.course_name 
HAVING COUNT(e.student_id) > 2;

-- Câu 11 Tìm sinh viên có điểm cao nhất 
SELECT s.full_name, e.score 
FROM students s 
JOIN enrollments e ON s.student_id = e.student_id 
WHERE e.score = (SELECT MAX(score) FROM enrollments);

-- Câu 12 Tìm sinh viên có điểm thấp nhất 
SELECT s.full_name, e.score 
FROM students s 
JOIN enrollments e ON s.student_id = e.student_id 
WHERE e.score = (SELECT MIN(score) FROM enrollments);

-- Câu 13 Tìm sinh viên có điểm cao hơn điểm trung bình 
SELECT DISTINCT s.full_name 
FROM students s 
JOIN enrollments e ON s.student_id = e.student_id 
WHERE e.score > (SELECT AVG(score) FROM enrollments);

-- Câu 14 Tìm khóa học có học phí cao nhất 
SELECT * FROM courses 
WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);

-- Câu 15 Hiển thị Tên sinh viên, Tên khóa học, Điểm 
SELECT s.full_name, c.course_name, e.score 
FROM enrollments e 
JOIN students s ON e.student_id = s.student_id 
JOIN courses c ON e.course_id = c.course_id;

-- Câu 16 Hiển thị Tên sinh viên, Tên khóa học, Ngày đăng ký 
SELECT s.full_name, c.course_name, e.enroll_date 
FROM enrollments e 
JOIN students s ON e.student_id = s.student_id 
JOIN courses c ON e.course_id = c.course_id;

-- Câu 17 Đếm số lượng sinh viên theo từng khóa học
SELECT course_id, COUNT(student_id) AS total_students 
FROM enrollments 
GROUP BY course_id;

-- Câu 18 Tính điểm trung bình từng khóa học 
SELECT course_id, AVG(score) AS avg_score 
FROM enrollments 
GROUP BY course_id;

-- Câu 19 Tìm khóa học có nhiều sinh viên nhất 
SELECT c.course_name 
FROM courses c 
JOIN enrollments e ON c.course_id = e.course_id 
GROUP BY c.course_name 
HAVING COUNT(e.student_id) = (
    SELECT MAX(student_count) 
    FROM (SELECT COUNT(student_id) AS student_count FROM enrollments GROUP BY course_id) AS temp
);

-- Câu 20 Tìm sinh viên học nhiều khóa học nhất 
SELECT s.full_name 
FROM students s 
JOIN enrollments e ON s.student_id = e.student_id 
GROUP BY s.full_name 
HAVING COUNT(e.course_id) = (
    SELECT MAX(course_count) 
    FROM (SELECT COUNT(course_id) AS course_count FROM enrollments GROUP BY student_id) AS temp
);

-- Câu 21 Hiển thị sinh viên có điểm cao hơn điểm trung bình của khóa học đang học 
SELECT s.full_name, c.course_name, e.score 
FROM enrollments e 
JOIN students s ON e.student_id = s.student_id 
JOIN courses c ON e.course_id = c.course_id 
WHERE e.score > (
    SELECT AVG(score) 
    FROM enrollments e2 
    WHERE e2.course_id = e.course_id
);