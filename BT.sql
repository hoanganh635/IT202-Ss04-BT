CREATE DATABASE HeThongHocTrucTuyen;
USE HeThongHocTrucTuyen;

CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(150) NOT NULL,
    Description TEXT,
    Sessions INT CHECK (Sessions > 0),
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

CREATE TABLE Enrollment (
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Result (
    StudentID INT,
    CourseID INT,
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore >= 0 AND MidtermScore <= 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore >= 0 AND FinalScore <= 10),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

INSERT INTO Instructor (FullName, Email) VALUES 
('Nguyễn Văn Trí', 'trivn@uni.edu.vn'),
('Trần Thị Lan', 'lantt@uni.edu.vn'),
('Lê Hoàng Bách', 'bachlh@uni.edu.vn'),
('Phạm Quang Dũng', 'dungpq@uni.edu.vn'),
('Vũ Bích Ngọc', 'ngocvb@uni.edu.vn');

INSERT INTO Student (FullName, DateOfBirth, Email) VALUES 
('Đinh Trọng Ân', '2003-05-12', 'an.dinh@gmail.com'),
('Bùi Thị Cẩm', '2002-11-23', 'cam.bui@gmail.com'),
('Hồ Anh Đạt', '2004-01-05', 'dat.ho@gmail.com'),
('Lý Gia Hân', '2003-08-19', 'han.ly@gmail.com'),
('Mai Quốc Khánh', '2002-04-30', 'khanh.mai@gmail.com');

INSERT INTO Course (CourseName, Description, Sessions, InstructorID) VALUES 
('Nhập môn Lập trình C', 'Học tư duy lập trình cơ bản', 30, 1),
('Cơ sở Dữ liệu MySQL', 'Thiết kế và truy vấn CSDL', 25, 2),
('Lập trình Web Frontend', 'HTML, CSS và JavaScript', 40, 3),
('Cấu trúc dữ liệu và Giải thuật', 'Thuật toán chuyên sâu', 35, 4),
('Trí tuệ nhân tạo cơ bản', 'Machine Learning căn bản', 45, 5);

INSERT INTO Enrollment (StudentID, CourseID, EnrollmentDate) VALUES 
(1, 1, '2023-09-01'),
(1, 2, '2023-09-05'),
(2, 2, '2023-09-02'),
(3, 3, '2023-09-10'),
(4, 4, '2023-09-15'),
(5, 5, '2023-09-20');

INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) VALUES 
(1, 1, 7.5, 8.0),
(1, 2, 6.0, 7.5),
(2, 2, 8.5, 9.0),
(3, 3, 5.5, 6.5),
(4, 4, 9.0, 9.5);

UPDATE Student 
SET Email = 'an.dinh.new@gmail.com' 
WHERE StudentID = 1;

UPDATE Course 
SET Description = 'Thiết kế, chuẩn hóa và truy vấn CSDL MySQL nâng cao' 
WHERE CourseID = 2;

UPDATE Result 
SET FinalScore = 8.5 
WHERE StudentID = 1 AND CourseID = 2;

DELETE FROM Result 
WHERE StudentID = 3 AND CourseID = 3;

DELETE FROM Enrollment 
WHERE StudentID = 3 AND CourseID = 3;

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT 
    e.EnrollmentDate, 
    s.FullName AS TenSinhVien, 
    c.CourseName AS TenKhoaHoc
FROM Enrollment e
INNER JOIN Student s ON e.StudentID = s.StudentID
INNER JOIN Course c ON e.CourseID = c.CourseID;

SELECT 
    s.FullName AS TenSinhVien, 
    c.CourseName AS TenKhoaHoc, 
    r.MidtermScore AS DiemGiuaKy, 
    r.FinalScore AS DiemCuoiKy
FROM Result r
INNER JOIN Student s ON r.StudentID = s.StudentID
INNER JOIN Course c ON r.CourseID = c.CourseID;