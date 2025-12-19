--Lab-2	Stored Procedure
--	Part – A 
--1.	INSERT Procedures: CREATE OR ALTER stored procedures to insert records into STUDENT tables (PR_INSERT_STUDENT)
--StuID	Name	Email	Phone	Department	DOB	EnrollmentYear
--10	Harsh Parmar	harsh@univ.edu	9876543218	CSE	2005-09-18	2023
--20	Om Patel	om@univ.edu	9876543211	IT	2002-08-22	2022
CREATE OR ALTER PROCEDURE PR_INSERT_STUDENT
@StuID INT,
@Name VARCHAR(100),
@Email VARCHAR(100),
@Phone VARCHAR(15),
@Department VARCHAR(50),
@DOB DATE,
@EnrollmentYear INT
AS
BEGIN
	INSERT INTO STUDENT (StudentID,StuName,StuEmail,StuPhone,StuDepartment,StuDateOfBirth,StuEnrollmentYear)
	VALUES (@StuID,@Name,@Email,@Phone,@Department,@DOB,@EnrollmentYear);
END;
 
EXEC PR_INSERT_STUDENT @StuID = 10,@Name = 'Harsh Parmar',@Email = 'harsh@univ.edu',@Phone = '9876543218',@Department = 'CSE',@DOB = '2005-09-18', @EnrollmentYear = 2023;
EXEC PR_INSERT_STUDENT @StuID = 20,@Name = 'Om Patel',@Email = 'om@univ.edu',@Phone = '9876543211',@Department = 'IT',@DOB = '2002-08-22',@EnrollmentYear = 2022;

SELECT * FROM STUDENT;

--2.	INSERT Procedures: CREATE OR ALTER stored procedures to insert records into COURSE tables 
--(PR_INSERT_COURSE)
--CourseID	CourseName	Credits	Dept	Semester
--CS330	Computer Networks	4	CSE	5
--EC120	Electronic Circuits	3	ECE	2
CREATE OR ALTER PROCEDURE PR_INSERT_COURSE
    @CourseID VARCHAR(10),
    @CourseName VARCHAR(100),
    @Credits INT,
    @Dept VARCHAR(50),
    @Semester INT
AS
BEGIN
    INSERT INTO COURSE (CourseID, CourseName,CourseCredits,CourseDepartment,CourseSemester)
    VALUES (@CourseID, @CourseName, @Credits, @Dept, @Semester);
END;

EXEC PR_INSERT_COURSE @CourseID='CS330',@CourseName='Computer Networks',@Credits=4,@Dept='CSE',@Semester=5;
EXEC PR_INSERT_COURSE @CourseID='EC120',@CourseName='Electronic Circuits',@Credits=3,@Dept='ECE',@Semester=2;
SELECT * FROM COURSE;

--3.	UPDATE Procedures: CREATE OR ALTER stored procedure PR_UPDATE_STUDENT to update Email and Phone in STUDENT table. (Update using studentID)
CREATE OR ALTER PROCEDURE PR_UPDATE_STUDENT
@Email VARCHAR(100),
@Phone VARCHAR(15),
@StuID INT
AS
BEGIN
    UPDATE STUDENT
    SET StuEmail = @Email , StuPhone = @Phone
    WHERE StudentID = @StuID;
END;

--4.	DELETE Procedures: CREATE OR ALTER stored procedure PR_DELETE_STUDENT to delete records from STUDENT where Student Name is Om Patel.
CREATE OR ALTER PROCEDURE PR_DELETE_STUDENT
@StuName VARCHAR(100)
AS
BEGIN
    DELETE STUDENT
    WHERE StuName = @StuName;
END;

EXEC PR_DELETE_STUDENT 'Om Patel';

--5.	SELECT BY PRIMARY KEY: CREATE OR ALTER stored procedures to select records by primary key (PR_SELECT_STUDENT_BY_ID) from Student table.
CREATE OR ALTER PROCEDURE PR_SELECT_STUDENT_BY_ID
@StudentID INT
AS
BEGIN
    SELECT *
    FROM Student
    WHERE StudentID = @StudentID;
END;

--6.	CREATE OR ALTER a stored procedure that shows details of the first 5 students ordered by EnrollmentYear.
-- Stored Procedure: Show first 5 students ordered by EnrollmentYear
CREATE OR ALTER PROCEDURE PR_SELECT_TOP5_STUDENTS_BY_ENROLLMENTYEAR
AS
BEGIN
    SELECT TOP 5 *
    FROM Student
    ORDER BY StuEnrollmentYear;
END;

--Part – B  
--7.	CREATE OR ALTER a stored procedure which diPRlays faculty designation-wise count.
CREATE OR ALTER PROC PR_FacultyDesignationWiseCount
AS 
BEGIN
    SELECT FacultyDesignation,COUNT(*) AS TotalFaculty
    FROM FACULTY
    GROUP BY FacultyDesignation;
END;
EXEC PR_FacultyDesignationWiseCount;

--8.	CREATE OR ALTER a stored procedure that takes department name as input and returns all students in that department.
CREATE OR ALTER PROC PR_StudentsByDepartment
@DeptName VARCHAR(50)
AS
BEGIN
    SELECT * 
    FROM STUDENT
    WHERE StuDepartment = @DeptName;
END;
    
--Part – C 
--9.	CREATE OR ALTER a stored procedure which diPRlays department-wise maximum, minimum, and average credits of courses.
CREATE OR ALTER PROC PR_MaxMinAvgCredits
AS
BEGIN
    SELECT CourseDepartment, MAX(CourseCredits), MIN(CourseCredits), AVG(CourseCredits)
    FROM COURSE
    GROUP BY CourseDepartment;
END;

--10.	CREATE OR ALTER a stored procedure that accepts StudentID as parameter and returns all courses the student is enrolled in with their grades.
CREATE OR ALTER PROC PR_CoursesOfStudent
@StuID INT
AS
BEGIN
    SELECT *
    FROM COURSE C
    JOIN ENROLLMENT E
    ON C.CourseID = E.CourseID
    WHERE E.StudentID IN (SELECT StudentID
                                        FROM STUDENT
                                        WHERE StudentID = @StuID
                                        );
END;

EXEC PR_CoursesOfStudent 1;
