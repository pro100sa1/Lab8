--use Lab8;

--CREATE TABLE Student (
--Id INT IDENTITY (1,1) PRIMARY KEY,
--FullName NVARCHAR (100),
--Birthday DATE 
--);

--INSERT INTO Student (FullName, Birthday)
--VALUES 
--('Ali Baba', '2004-05-12'),
--('Bahar Aliyeva', '2003-11-20'),
--('Cavid Hasanov', '2006-01-15'),
--('Leyla Babayeva', '2002-07-08'),
--('Murad Ibrahimov', '2005-09-25'),
--('Nigar Bakhshali', '2001-03-30'),
--('Elvin Abbasov', '2007-12-10'),
--('Aysel Karimova', '2000-04-18'),
--('Orxan Babayev', '2004-06-22'),
--('Sabina Mammadova', '2003-08-05');

--SELECT * FROM Student;

--SELECT * FROM Student 
--WHERE FullName LIKE '%b%';

--SELECT * FROM Student 
--WHERE Birthday <'2005-01-01';

--SELECT * FROM Student 
--WHERE DATEDIFF (YEAR, Birthday, GETDATE()) > 20; 

--ALTER TABLE Student 
--ADD Email NVARCHAR (100); 

--UPDATE STUDENT
--SET Email = LOWER(REPLACE(FullName, ' ', ' ')) + '@mail.com';

--SELECT * FROM Student 

--UPDATE Student 
--SET Email = 'cavid@mail.com'
--WHERE Id = 3;

--DELETE FROM Student 
--WHERE Id = 7;

--SELECT * FROM Student;

--IF OBJECT_ID('Course', 'U') IS NULL
--BEGIN 
--CREATE TABLE Course ( 
--Id INT IDENTITY (1,1) PRIMARY KEY, 
--Name NVARCHAR (50)
--);
--END 

--INSERT INTO Course (NAME) VALUES 
--('Programming'),
--('Math'),
--('Database');

--ALTER TABLE Student 
--ADD CourseId INT;

--ALTER TABLE Student 
--ADD CONSTRAINT FK_Student_Course
--FOREIGN KEY (CourseId) References Course(Id); 

--EXEC sp_fkeys 'Student';

--SELECT 
--s.FullName AS StudentName,
--c.Name as CourseName 
--FROM Student s 
--LEFT JOIN Course c ON s.CourseId = c.Id;

--UPDATE Student 
--SET CourseId = 1 
--Where Id IN (1,2); 

--UPDATE Student 
--SET CourseId = 2
--Where Id IN (3,4);

--SELECT * 
--FROM Student s 
--LEFT JOIN Course c ON s.CourseId = C.Id;

--CREATE TABLE Shop ( 
--Id INT IDENTITY (1,1) PRIMARY KEY,
--Name NVARCHAR (50),
--Location NVARCHAR(50)
--);

--CREATE TABLE Category (
--Id INT IDENTITY (1,1) PRIMARY KEY,
--Name NVARCHAR (50), 
--);

--CREATE TABLE Product (
--Id INT IDENTITY (1,1) PRIMARY KEY, 
--Name NVARCHAR(50),
--Count INT, 
--ShopId INT, 
--CategoryId INT
--);

--INSERT INTO Shop (Name, Location) VALUES 
--('Shop A', 'Baku'),
--('Shop B', 'Nakchivan'),
--('Shop C', 'Ganja');

--INSERT INTO Category (Name) Values 

--('Electronics'),
--('Food'),
--('Clothes');

--INSERT INTO Product (Name, Count, ShopId, CategoryId) VALUES 
--('Laptop', 15, 1, 1),
--('Apple', 30, 1, 2),
--('Jeans', 5, 2, 3),
--('Phone', 20, 3, 1),
--('Bread', 12, 3, 2);

--SELECT * FROM Shop;

--SELECT * FROM Shop 
--WHERE Location = 'Baku';

--SELECT * FROM Product 
--WHERE Count > 10; 

--SELECT * FROM Product 
--ORDER BY Count DESC;

--CREATE TABLE Hospital ( 
--Id INT IDENTITY (1,1) PRIMARY KEY,
--Name NVARCHAR(50),
--Adress NVARCHAR(100)
--);

--CREATE TABLE Speciality ( 
--ID INT IDENTITY (1,1) PRIMARY KEY, 
--Name NVARCHAR(50) 
--);

--CREATE TABLE Doctor ( 
--Id INT IDENTITY (1,1) PRIMARY KEY,
--Name NVARCHAR(50),
--SpecialityId INT NULL,
--HospitalId INT
--);

--INSERT INTO Hospital (Name, Adress) VALUES 
--('Hospital A', 'Baku Street'),
--('Hospital B', 'Nakchivan Street');

--INSERT INTO Speciality (Name) VALUES 
--('Cardiology'),
--('Neurology');

--INSERT INTO Doctor (Name, SpecialityId, HospitalId) VALUES
--('Dr. Ali', 1, 1),
--('Dr. Leyla', NULL, 1),
--('Dr. Murad', 2, 2);

--SELECT d.Name AS Doctor, h.Name AS Hospital, s.Name AS Speciality
--FROM Doctor d 
--LEFT JOIN Hospital h ON d.HospitalId = h.Id
--LEFT JOIN Speciality s ON d.SpecialityId = s.Id;

--SELECT * FROM Doctor 
--WHERE SpecialityId IS NULL;

--SELECT h.Name AS Hospital, COUNT(d.Id) AS DoctorCount
--FROM Hospital h
--LEFT JOIN Doctor d ON h.Id = d.HospitalId
--GROUP BY h.Name;

--CREATE TABLE Branch ( 
--Id INT IDENTITY (1,1) PRIMARY KEY, 
--Name NVARCHAR(50),
--Location NVARCHAR(50)
--); 

--CREATE TABLE CarCategory ( 
--Id INT IDENTITY (1,1) PRIMARY KEY, 
--Name NVARCHAR(50)
--); 

--CREATE TABLE Car ( 
--Id INT IDENTITY (1,1) PRIMARY KEY,
--PlateNumber NVARCHAR(20),
--CategoryId INT,
--BranchId INT
--);

--INSERT INTO Branch (Name, Location) VALUES
--('Branch A','Baku'),
--('Branch B', 'Nakchivan');

--INSERT INTO CarCategory (Name) VALUES
--('Sedan'),
--('SUV');

--INSERT INTO Car (PlateNumber, CategoryId, BranchId) VALUES
--('10-AA-001', 1, 1),
--('10-AA-002', 2, 1),
--('10-BB-003', 1, 2);

--SELECT c.PlateNumber, b.Name AS Branch, cc.Name AS Category
--FROM Car c
--LEFT JOIN Branch b ON c.BranchId = b.Id
--LEFT JOIN CarCategory cc ON c.CategoryId =cc.Id;

--SELECT cc.Name AS Category, COUNT(c.Id) AS CarCount
--FROM CarCategory cc
--LEFT JOIN CAR c ON cc.Id = c.CategoryId
--GROUP BY cc.Name;

--SELECT * FROM Branch 
--Where Id NOT IN (SELECT BranchId FROM Car);











