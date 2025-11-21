create database Training_Management;
use Training_Management;
create table course (
 Course_id varchar(10) primary key,
Course_name varchar(100) not null,
category_name varchar(100) not null,
start_date date  not null ,
end_date date not null,
fee decimal(10,2) not null
);
create table student(
 student_id varchar(10) primary key,
student_full_name varchar(150) not null,
stuent_email varchar(255) not null,
student_phone varchar(10) not null unique,
student_dob date not null,
gender enum('male','female','other')
);
create table Enrollment(
 enrollment_id int primary key auto_increment,
student_id varchar(10) not null,
course_id varchar(50) not null,
enroll_date date not null,
enrollment_status enum('Confirmed','Cancelled','Pending'),
slot_count integer NOT NULL DEFAULT(1)
);
create table Payment(
 payment_id INT PRIMARY KEY AUTO_INCREMENT,
enrollment_id INT not null,
payment_method ENUM('Credit Card', 'Bank Transfer', 'Cash') not null,
payment_amount decimal(10,2) NOT NULL,
payment_date DATE NOT NULL,
payment_status ENUM('Success','Failed', 'Pending') not null 
);
--- thêm mỗi bảng tổi thiêu rmooix bảng có 5 dữ liệu
 insert into  course(course_id, course_name, category, start_date, end_date, fee) 
VALUES
 ('C001', 'SQL Cơ bản và Nâng cao', 'Database', '2025-10-01', '2025-11-15', 3500000),
('C002', 'Lập trình Web ', 'Programming', '2025-09-01', '2025-12-01', 7800000),
('C003', 'Phân tích Dữ liệu Chuyên sâu', 'Data Science', '2025-11-20', '2026-01-30', 4200000),
('C004', 'Thiết kế đồ hoạ', 'Design', '2025-10-15', '2025-12-15', 5000000),
('C005', 'Tiếng Anh Giao tiếp Cơ bản', 'Language', '2025-09-10', '2025-11-10', 2500000);

INSERT INTO Student (student_id, student_full_name, student_email, student_phone, student_dob, gender) 
VALUES
 ('S001', 'Nguyễn Văn An', 'an.nv@testmail.com', '0901234567', '2000-05-15', 'Male'),
('S002', 'Trần Thị Bình', 'binh.tt@testmail.com', '0907654321', '1999-11-20', 'Female'),
('S003', 'Lê Hoàng Cường', 'cuong.lh@testmail.com', '0912345678', '2001-08-01', 'Male'),
('S004', 'Phạm Thu Dung', 'dung.pt@testmail.com', '0987654321', '2000-02-28', 'Female'),
('S005', 'Hoàng Ngọc Em', 'em.hn@testmail.com', '0900112233', '2002-04-10', 'Other');

INSERT INTO Enrollment (student_id, course_id, enroll_date, enrollment_status, slot_count) VALUES
 ('STU001', 'CS001', '2024-01-10', 'Confirmed', 1),
('STU002', 'CS001', '2024-01-11', 'Confirmed', 1),
('STU003', 'CS002', '2024-01-25', 'Confirmed', 2),
('STU004', 'CS001', '2024-01-09', 'Cancelled', 1),
('STU005', 'CS004', '2024-02-25', 'Pending', 1);

INSERT INTO Payment (enrollment_id, payment_method, payment_amount, payment_date, payment_status) VALUES
 (1, 'Bank Transfer', 2500000, '2024-01-08', 'Success'),
(2, 'Credit Card', 4500000, '2024-01-10', 'Success'),
(3, 'Cash', 2500000, '2024-01-09', 'Success'),
(5, 'Bank Transfer', 6000000, '2024-01-20', 'Success'),  -- 2 slots x 3000000
(6, 'Credit Card', 2800000, '2024-02-03', 'Pending');

--- 3.Viết câu UPDATE cho phép cập nhật trạng thái thanh toán trong bảng
  USE Training_Management;
UPDATE Payment
SET payment_status = 
case
        WHEN payment_amount > 0 AND payment_method = 'Credit Card' THEN 'Success'
        WHEN payment_method = 'Bank Transfer' AND payment_amount < 100 THEN 'Pending'
        ELSE payment_status
end
WHERE payment_date < CURRENT_DATE();
---  4. Xóa các bản ghi trong bảng Payment 
        DELETE FROM Payment
        WHERE payment_status = 'Pending' 
         AND payment_method = 'Cash';
--- 5,Thực hiện các truy vấn 
 -- 5.1Lấy 5 học viên gồm mã, tên, email, ngày sinh, giới tính, sắp xếp theo tên tăng dần.

   USE Training_Management;
   SELECT 
    student_id, 
	student_full_name
    student_email, 
    student_dob, 
    gender
FROM Student
ORDER BY student_full_name ASC 
LIMIT 5;
 -- 5.2Lấy thông tin các khóa học gồm mã, tên, danh mục, sắp xếp theo học phí giảm dần.
     USE Training_Management;
	SELECT
     course_id,
     course_name,
     category,
     fee
     FRom course
	ORDER by  fee desc;
    
--- 5.3Lấy thông tin các học viên gồm mã học viên, tên học viên, khoá học đã đăng ký và trạng thái Enrollment là "Cancelled"
           USE Training_Management;
          SELECT 
              S.student_id, 
              S.student_full_name, 
              C.course_name,
              E.enrollment_status
FROM Student AS S
JOIN Enrollment AS E ON S.student_id = E.student_id
JOIN Course AS C ON E.course_id = C.course_id
WHERE E.enrollment_status = 'Cancelled';

-- 5.4Lấy danh sách các khoá học gồm mã khoá học, mã học viên, khoá học đã đặt, và số lượng slot_count cho các khoá học có trạng thái "Confirmed", sắp xếp theo số lượng slot_count giảm dần

USE Training_Management;

SELECT 
    E.course_id, 
    E.student_id, 
    C.course_name,
    E.slot_count
FROM Enrollment AS E
JOIN Course AS C ON E.course_id = C.course_id
WHERE E.enrollment_status = 'Confirmed'
ORDER BY E.slot_count DESC;

-- 5.5 Lấy danh sách các học viên gồm mã khoá học, tên học viên, khoá học đã ăng ký, và số lượng slot_count cho các học viên có số lượng slot_count trong khoảng từ 2 đến 3, sắp xếp theo tên học viên
  USE Training_Management;

SELECT 
    E.course_id, 
    S.student_full_name, 
    C.course_name,
    E.slot_count
FROM Enrollment AS E
JOIN Student AS S ON E.student_id = S.student_id
JOIN Course AS C ON E.course_id = C.course_id
WHERE E.slot_count BETWEEN 2 AND 3
ORDER BY S.student_full_name ASC;
-- 5.6Lấy danh sách các học viên có ít nhất 2 slot và thanh toán ở trạng thái 'Pending'.
   USE Training_Management;

SELECT DISTINCT
    S.student_id, 
    S.student_full_name
FROM Student AS S
JOIN Enrollment AS E ON S.student_id = E.student_id
JOIN Payment AS P ON E.enrollment_id = P.enrollment_id
WHERE E.slot_count >= 2
  AND P.payment_status = 'Pending';
  -- 5.7 Lấy danh sách các học viên và số tiền đã thanh toán với trạng thái 'Success'.
    USE Training_Management;

SELECT 
    S.student_id, 
    S.student_full_name, 
    P.payment_amount,
    P.payment_date
FROM Student AS S
JOIN Enrollment AS E ON S.student_id = E.student_id
JOIN Payment AS P ON E.enrollment_id = P.enrollment_id
WHERE P.payment_status = 'Success';
-- 5.8Lấy danh sách 5 học viên đầu tiên có số lượng slot_count lớn hơn 1, sắp xếp theo số lượng slot_count giảm dần, gồm mã học viên, tên học viên, số lượng slot_count và trạng thái enrollment

  USE Training_Management;

SELECT 
    S.student_id, 
    S.student_full_name, 
    E.slot_count,
    E.enrollment_status
FROM Student AS S
JOIN Enrollment AS E ON S.student_id = E.student_id
WHERE E.slot_count > 1
ORDER BY E.slot_count DESC
LIMIT 5;
-- 5.9  Lấy thông tin khoá học có số lượng đăng ký nhiều nhất
     USE Training_Management;

SELECT 
    C.course_id, 
    C.course_name,
    COUNT(E.enrollment_id) AS total_enrollments
FROM Course AS C
JOIN Enrollment AS E ON C.course_id = E.course_id
GROUP BY C.course_id, C.course_name
ORDER BY total_enrollments DESC
LIMIT 1; 
-- 5.10 Lấy danh sách các học viên có ngày sinh trước năm 2000 và đã thanh toán thành công.
   USE Training_Management;

SELECT DISTINCT
    S.student_id, 
    S.student_full_name, 
    S.student_dob
FROM Student AS S
JOIN Enrollment AS E ON S.student_id = E.student_id
JOIN Payment AS P ON E.enrollment_id = P.enrollment_id
WHERE 
    -- Ngày sinh trước năm 2000
    S.student_dob < '2000-01-01' 
    -- Đã thanh toán thành công
    AND P.payment_status = 'Success';