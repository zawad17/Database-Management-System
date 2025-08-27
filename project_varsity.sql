
IF DB_ID('CourseManagementDB') IS NULL
BEGIN
    CREATE DATABASE CourseManagementDB;
END
GO

-- Select the database to use
USE CourseManagementDB;
GO
--Departments
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName NVARCHAR(100) NOT NULL  --For multi language support 
);

GO
-- Students
CREATE TABLE Students (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    DateOfBirth DATE,
    Gender NVARCHAR(10),
    DepartmentID INT,
    CONSTRAINT FK_Students_Departments FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 3. Instructors
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    DepartmentID INT,
    CONSTRAINT FK_Instructors_Departments FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 4. Courses
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY IDENTITY(1,1),
    CourseName NVARCHAR(100) NOT NULL,
    Credits INT NOT NULL,
    DepartmentID INT,
    CONSTRAINT FK_Courses_Departments FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 5. Enrollments
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY IDENTITY(1,1),
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Enrollments_Students FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT FK_Enrollments_Courses FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- 6. Results
CREATE TABLE Results (
    ResultID INT PRIMARY KEY IDENTITY(1,1),
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    Grade VARCHAR(2),
    Semester NVARCHAR(20),
    CONSTRAINT FK_Results_Students FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT FK_Results_Courses FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- 7. ClassSchedules
CREATE TABLE ClassSchedules (
    ScheduleID INT PRIMARY KEY IDENTITY(1,1),
    CourseID INT NOT NULL,
    InstructorID INT NOT NULL,
    DayOfWeek NVARCHAR(15),
    StartTime TIME,
    EndTime TIME,
    RoomNo NVARCHAR(20),
    CONSTRAINT FK_Schedules_Courses FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    CONSTRAINT FK_Schedules_Instructors FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID)
);

-- Assignments Table: প্রতিটি কোর্সের জন্য অ্যাসাইনমেন্ট বা কুইজ
CREATE TABLE Assignments (
    AssignmentID INT PRIMARY KEY IDENTITY(1,1),
    CourseID INT NOT NULL,
    Title NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500),
    DueDate DATE,
    TotalMarks INT,
    CONSTRAINT FK_Assignments_Courses FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- Submissions Table: ছাত্র/student কে কোন অ্যাসাইনমেন্ট জমা দিয়েছে
CREATE TABLE Submissions (
    SubmissionID INT PRIMARY KEY IDENTITY(1,1),
    AssignmentID INT NOT NULL,
    StudentID INT NOT NULL,
    SubmissionDate DATETIME,
    ObtainedMarks INT,
    FilePath NVARCHAR(255),
    CONSTRAINT FK_Submissions_Assignments FOREIGN KEY (AssignmentID) REFERENCES Assignments(AssignmentID),
    CONSTRAINT FK_Submissions_Students FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
-- Departments
INSERT INTO Departments (DepartmentName) VALUES
('Computer Science'), ('Business Administration'), ('Electrical Engineering'), ('Civil Engineering'), ('English'), ('Mathematics');

-- Students
INSERT INTO Students (FullName, Email, DateOfBirth, Gender, DepartmentID) VALUES
('Ayesha Rahman', 'ayesha@student.com', '2002-03-04', 'Female', 1),
('Sakib Hasan', 'sakib@student.com', '2001-05-10', 'Male', 2),
('Tania Islam', 'tania@student.com', '2002-07-21', 'Female', 1),
('Rafiq Ahmed', 'rafiq@student.com', '2000-11-15', 'Male', 3),
('Mithila Chowdhury', 'mithila@student.com', '2001-09-17', 'Female', 4),
('Fahim Alom', 'fahim@student.com', '2002-01-22', 'Male', 5),
('Shahriar Kabir', 'shahriar@student.com', '2001-12-13', 'Male', 1),
('Nasrin Akter', 'nasrin@student.com', '2002-02-28', 'Female', 6),
('Mehedi Hasan', 'mehedi@student.com', '2002-06-18', 'Male', 1),
('Jannatul Ferdous', 'jannatul@student.com', '2003-03-13', 'Female', 1),
('Nabil Khan', 'nabil@student.com', '2001-04-15', 'Male', 2),
('Tuhin Rahman', 'tuhin@student.com', '2002-08-05', 'Male', 3);

-- Instructors
INSERT INTO Instructors (FullName, Email, DepartmentID) VALUES
('Dr. Mahbubur Rahman', 'mahbub@faculty.com', 1),
('Dr. Tasnim Jahan', 'tasnim@faculty.com', 1),
('Dr. Hossain Ali', 'hossain@faculty.com', 3),
('Dr. Salma Khatun', 'salma@faculty.com', 2),
('Dr. Rasheda Begum', 'rasheda@faculty.com', 4),
('Mr. Imran Aziz', 'imran@faculty.com', 1),
('Ms. Farzana Sultana', 'farzana@faculty.com', 5),
('Dr. Kazi Mamun', 'mamun@faculty.com', 6),
('Mr. Abdullah Noor', 'abdullah@faculty.com', 2),
('Ms. Shirin Akter', 'shirin@faculty.com', 1);

-- Courses
INSERT INTO Courses (CourseName, Credits, DepartmentID) VALUES
('Database Systems', 3, 1),
('Data Structures', 3, 1),
('Marketing Fundamentals', 3, 2),
('Digital Logic Design', 3, 3),
('Concrete Technology', 3, 4),
('Modern Poetry', 3, 5),
('Calculus I', 3, 6),
('Microprocessor', 3, 3),
('Software Engineering', 3, 1),
('Financial Accounting', 3, 2),
('Research Methodology', 3, 2),
('Statics', 3, 4);

-- Enrollments (StudentID, CourseID)
INSERT INTO Enrollments (StudentID, CourseID) VALUES
(1, 1), (1, 2), (1, 9), (2, 3), (2, 10), (3, 1), (3, 2), (3, 9), (4, 4), (4, 8),
(5, 5), (6, 6), (7, 1), (7, 2), (7, 9), (8, 7), (8, 6), (9, 1), (9, 2), (9, 9);

-- Results (StudentID, CourseID, Grade, Semester)
INSERT INTO Results (StudentID, CourseID, Grade, Semester) VALUES
(1, 1, 'A', 'Spring 2024'),
(1, 2, 'A-', 'Spring 2024'),
(1, 9, 'B+', 'Spring 2024'),
(2, 3, 'B', 'Spring 2024'),
(2, 10, 'A', 'Spring 2024'),
(3, 1, 'A', 'Spring 2024'),
(3, 2, 'B+', 'Spring 2024'),
(3, 9, 'B', 'Spring 2024'),
(4, 4, 'A-', 'Spring 2024'),
(4, 8, 'B+', 'Spring 2024'),
(5, 5, 'A', 'Spring 2024'),
(6, 6, 'A', 'Spring 2024'),
(7, 1, 'B', 'Spring 2024'),
(7, 2, 'B+', 'Spring 2024'),
(7, 9, 'A-', 'Spring 2024');

-- ClassSchedules (CourseID, InstructorID, DayOfWeek, StartTime, EndTime, RoomNo)
INSERT INTO ClassSchedules (CourseID, InstructorID, DayOfWeek, StartTime, EndTime, RoomNo) VALUES
(1, 1, 'Sunday', '09:00', '10:30', 'CSE-101'),
(2, 2, 'Monday', '11:00', '12:30', 'CSE-102'),
(3, 4, 'Tuesday', '14:00', '15:30', 'BBA-201'),
(4, 3, 'Wednesday', '10:00', '11:30', 'EEE-301'),
(5, 5, 'Thursday', '13:00', '14:30', 'CE-401'),
(6, 7, 'Sunday', '15:00', '16:30', 'ENG-101'),
(7, 8, 'Monday', '09:00', '10:30', 'MATH-201'),
(8, 3, 'Wednesday', '12:00', '13:30', 'EEE-302'),
(9, 6, 'Tuesday', '11:00', '12:30', 'CSE-104'),
(10, 9, 'Thursday', '10:00', '11:30', 'BBA-202');

-- 1. সব Students দেখাও
SELECT * FROM Students;

-- 2. সব Instructors দেখাও
SELECT * FROM Instructors;

-- 3. সব Courses দেখাও
SELECT * FROM Courses;

-- 4. Students-এর নাম, ডিপার্টমেন্টসহ দেখাও
SELECT S.FullName, D.DepartmentName FROM Students S
JOIN Departments D ON S.DepartmentID = D.DepartmentID;

-- 5. Instructors-এর নাম, ডিপার্টমেন্টসহ দেখাও
SELECT I.FullName, D.DepartmentName FROM Instructors I
JOIN Departments D ON I.DepartmentID = D.DepartmentID;

-- 6. Courses & তাদের ডিপার্টমেন্ট
SELECT C.CourseName, D.DepartmentName FROM Courses C
JOIN Departments D ON C.DepartmentID = D.DepartmentID;

-- 7. কে কোন কোর্সে ভর্তি
SELECT S.FullName, C.CourseName FROM Enrollments E
JOIN Students S ON E.StudentID = S.StudentID
JOIN Courses C ON E.CourseID = C.CourseID;

-- 8. একটি নির্দিষ্ট Student-এর সব কোর্স
SELECT S.FullName, C.CourseName FROM Enrollments E
JOIN Students S ON E.StudentID = S.StudentID
JOIN Courses C ON E.CourseID = C.CourseID
WHERE S.StudentID = 1;

-- 9. Department অনুযায়ী কতজন Student
SELECT D.DepartmentName, COUNT(S.StudentID) AS TotalStudents
FROM Departments D
LEFT JOIN Students S ON D.DepartmentID = S.DepartmentID
GROUP BY D.DepartmentName;

-- 10. Instructor-রা কোন কোন কোর্স নিচ্ছেন
SELECT I.FullName, C.CourseName FROM ClassSchedules S
JOIN Instructors I ON S.InstructorID = I.InstructorID
JOIN Courses C ON S.CourseID = C.CourseID;

-- 11. কোনো কোর্সে কতজন Student ভর্তি
SELECT C.CourseName, COUNT(E.StudentID) AS EnrolledStudents
FROM Courses C
LEFT JOIN Enrollments E ON C.CourseID = E.CourseID
GROUP BY C.CourseName;

-- 12. Best Grade পাওয়া Students (A পেয়েছে)
SELECT S.FullName, C.CourseName, R.Grade FROM Results R
JOIN Students S ON R.StudentID = S.StudentID
JOIN Courses C ON R.CourseID = C.CourseID
WHERE R.Grade = 'A';

-- 13. Instructor, তার ডিপার্টমেন্ট, এবং নেওয়া কোর্স
SELECT I.FullName, D.DepartmentName, C.CourseName FROM ClassSchedules S
JOIN Instructors I ON S.InstructorID = I.InstructorID
JOIN Courses C ON S.CourseID = C.CourseID
JOIN Departments D ON I.DepartmentID = D.DepartmentID;

-- 14. কোন দিনে কোন ক্লাস হয়
SELECT C.CourseName, S.DayOfWeek, S.StartTime, S.EndTime, S.RoomNo
FROM ClassSchedules S
JOIN Courses C ON S.CourseID = C.CourseID;

-- 15. নির্দিষ্ট Instructor এর নিচ্ছে এমন কোর্সের List
SELECT I.FullName, C.CourseName FROM ClassSchedules S
JOIN Instructors I ON S.InstructorID = I.InstructorID
JOIN Courses C ON S.CourseID = C.CourseID
WHERE I.InstructorID = 1;

-- 16. Department অনুযায়ী কোর্স সংখ্যা
SELECT D.DepartmentName, COUNT(C.CourseID) AS TotalCourses
FROM Departments D
LEFT JOIN Courses C ON D.DepartmentID = C.DepartmentID
GROUP BY D.DepartmentName;

-- 17. নির্দিষ্ট Semester-এর ফলাফল
SELECT S.FullName, C.CourseName, R.Grade FROM Results R
JOIN Students S ON R.StudentID = S.StudentID
JOIN Courses C ON R.CourseID = C.CourseID
WHERE R.Semester = 'Spring 2024';

-- 18. ক্লাস সিডিউল কোথায় হচ্ছে (Room wise)
SELECT S.RoomNo, C.CourseName, S.DayOfWeek FROM ClassSchedules S
JOIN Courses C ON S.CourseID = C.CourseID;

-- 19. Student-এর Enrollment Date
SELECT S.FullName, C.CourseName, E.EnrollmentDate FROM Enrollments E
JOIN Students S ON E.StudentID = S.StudentID
JOIN Courses C ON E.CourseID = C.CourseID;

-- 20. Student, তার Department, এবং সব Grade
SELECT S.FullName, D.DepartmentName, C.CourseName, R.Grade
FROM Results R
JOIN Students S ON R.StudentID = S.StudentID
JOIN Departments D ON S.DepartmentID = D.DepartmentID
JOIN Courses C ON R.CourseID = C.CourseID;

-- 21. Students যারা কোনো কোর্সে Enroll হয়নি
SELECT * FROM Students S
WHERE S.StudentID NOT IN (SELECT StudentID FROM Enrollments);

-- 22. Courses যেগুলোতে কোনো Instructor নেই
SELECT * FROM Courses
WHERE CourseID NOT IN (SELECT CourseID FROM ClassSchedules);

-- 23. Department অনুযায়ী Instructor সংখ্যা
SELECT D.DepartmentName, COUNT(I.InstructorID) AS TotalInstructors
FROM Departments D
LEFT JOIN Instructors I ON D.DepartmentID = I.DepartmentID
GROUP BY D.DepartmentName;

-- 24. Instructor যিনি সবচেয়ে বেশি কোর্স নিচ্ছেন
SELECT TOP 1 I.FullName, COUNT(S.CourseID) AS TotalCourses
FROM ClassSchedules S
JOIN Instructors I ON S.InstructorID = I.InstructorID
GROUP BY I.FullName
ORDER BY TotalCourses DESC;

-- 25. Students-এর সংখ্যা যারা 'A' গ্রেড পেয়েছে
SELECT COUNT(DISTINCT StudentID) AS TotalAStudents
FROM Results
WHERE Grade = 'A';

-- 26. Instructor এর নাম ও তার ক্লাসের সময়সূচী
SELECT I.FullName, C.CourseName, S.DayOfWeek, S.StartTime
FROM ClassSchedules S
JOIN Instructors I ON S.InstructorID = I.InstructorID
JOIN Courses C ON S.CourseID = C.CourseID;

-- 27. দুটি Department-এর Students-এর সংখ্যা compare
SELECT D.DepartmentName, COUNT(S.StudentID) AS TotalStudents
FROM Departments D
LEFT JOIN Students S ON D.DepartmentID = S.DepartmentID
WHERE D.DepartmentID IN (1,2)
GROUP BY D.DepartmentName;

-- 28. Students, যারা Spring 2024-এ B+ পেয়েছে
SELECT S.FullName, C.CourseName FROM Results R
JOIN Students S ON R.StudentID = S.StudentID
JOIN Courses C ON R.CourseID = C.CourseID
WHERE R.Grade = 'B+' AND R.Semester = 'Spring 2024';

-- 29. প্রতি কোর্সের গড় Grade (A=4, A-=3.7, B+=3.3, B=3, ...)
SELECT C.CourseName, AVG(
    CASE 
        WHEN R.Grade='A' THEN 4.0
        WHEN R.Grade='A-' THEN 3.7
        WHEN R.Grade='B+' THEN 3.3
        WHEN R.Grade='B' THEN 3.0
        ELSE 0
    END
) AS AverageGPA
FROM Results R
JOIN Courses C ON R.CourseID = C.CourseID
GROUP BY C.CourseName;

-- 30. Enrolled Students-এর সংখ্যা প্রতি Instructor-এর জন্য
SELECT I.FullName, COUNT(E.StudentID) AS TotalEnrolled
FROM ClassSchedules S
JOIN Instructors I ON S.InstructorID = I.InstructorID
JOIN Enrollments E ON S.CourseID = E.CourseID
GROUP BY I.FullName;

-- 31. Students, যারা কমপক্ষে ৩টি কোর্সে Enroll করেছে
SELECT S.FullName, COUNT(E.CourseID) AS TotalCourses
FROM Enrollments E
JOIN Students S ON E.StudentID = S.StudentID
GROUP BY S.FullName
HAVING COUNT(E.CourseID) >= 3;

-- 32. Instructor-এর ক্লাসের সময়সূচী (সপ্তাহের কোন দিনে কয়টা ক্লাস)
SELECT I.FullName, S.DayOfWeek, COUNT(S.ScheduleID) AS ClassesPerDay
FROM ClassSchedules S
JOIN Instructors I ON S.InstructorID = I.InstructorID
GROUP BY I.FullName, S.DayOfWeek;

-- 33. Department-এর Courses-এর নাম Alphabetically
SELECT D.DepartmentName, C.CourseName
FROM Courses C
JOIN Departments D ON C.DepartmentID = D.DepartmentID
ORDER BY D.DepartmentName, C.CourseName;

-- 34. Students, যারা Math Department-এ পড়ে
SELECT S.FullName FROM Students S
JOIN Departments D ON S.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Mathematics';

-- 35. Instructor-এর নাম ও তিনি কোন কোন Department-এ পড়ান
SELECT DISTINCT I.FullName, D.DepartmentName
FROM Instructors I
JOIN Departments D ON I.DepartmentID = D.DepartmentID;

-- 36. Students, যারা Business Administration-এর কোনো কোর্সে Enroll করেছে
SELECT DISTINCT S.FullName FROM Enrollments E
JOIN Students S ON E.StudentID = S.StudentID
JOIN Courses C ON E.CourseID = C.CourseID
JOIN Departments D ON C.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Business Administration';

-- 37. Instructor-দের email list
SELECT Email FROM Instructors;

-- 38. Students, যারা কোনো English কোর্সে নেই
SELECT S.FullName FROM Students S
WHERE S.StudentID NOT IN (
    SELECT E.StudentID FROM Enrollments E
    JOIN Courses C ON E.CourseID = C.CourseID
    JOIN Departments D ON C.DepartmentID = D.DepartmentID
    WHERE D.DepartmentName = 'English'
);

-- 39. Students, যারা কোনো Instructor-এর ক্লাস নেয় না (Exceptional)
SELECT S.FullName FROM Students S
WHERE S.StudentID NOT IN (
    SELECT E.StudentID FROM Enrollments E
    JOIN ClassSchedules CS ON E.CourseID = CS.CourseID
);

-- 40. প্রতিটি কক্ষ (RoomNo)-এ কতটা ক্লাস হয়
SELECT RoomNo, COUNT(ScheduleID) AS TotalClasses
FROM ClassSchedules
GROUP BY RoomNo;

-- ১. সব Assignment দেখাও
SELECT * FROM Assignments;

-- ২. নির্দিষ্ট কোর্সের সব Assignment দেখাও (যেমন: CourseID = 1)
SELECT * FROM Assignments WHERE CourseID = 1;

-- ৩. নির্দিষ্ট Assignment-এ কারা কে Submission দিয়েছে
SELECT S.SubmissionID, St.FullName, S.SubmissionDate, S.ObtainedMarks
FROM Submissions S
JOIN Students St ON S.StudentID = St.StudentID
WHERE S.AssignmentID = 1;

-- ৪. নির্দিষ্ট ছাত্র (StudentID = 5) কোন কোন Assignment সাবমিট করেছে
SELECT S.SubmissionID, A.Title, S.SubmissionDate, S.ObtainedMarks
FROM Submissions S
JOIN Assignments A ON S.AssignmentID = A.AssignmentID
WHERE S.StudentID = 5;

-- ৫. কোনো Assignment-এ Highest Marks কার
SELECT TOP 1 St.FullName, S.ObtainedMarks
FROM Submissions S
JOIN Students St ON S.StudentID = St.StudentID
WHERE S.AssignmentID = 1
ORDER BY S.ObtainedMarks DESC;

-- ৬. কোনো Assignment-এ যারা এখনো সাবমিট করে নাই
SELECT St.FullName
FROM Students St
WHERE St.StudentID NOT IN (
    SELECT StudentID FROM Submissions WHERE AssignmentID = 1
);

-- ৭. প্রতিটি Assignment-এ কয়জন সাবমিশন দিয়েছে
SELECT A.Title, COUNT(S.SubmissionID) AS TotalSubmissions
FROM Assignments A
LEFT JOIN Submissions S ON A.AssignmentID = S.AssignmentID
GROUP BY A.Title;