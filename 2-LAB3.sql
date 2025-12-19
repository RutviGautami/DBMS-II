--Lab-3	Advanced Stored Procedure
--Part – A 
--1.	Create a stored procedure that accepts a date and returns all faculty members who joined on that date.
CREATE OR ALTER PROC PR_FacultyJoinedOnDate
@Date DATE
AS 
BEGIN
	SELECT * 
	FROM FACULTY
	WHERE FacultyJoiningDate = @Date;
END;

--2.	Create a stored procedure for ENROLLMENT table where user enters either StudentID and returns EnrollmentID, EnrollmentDate, Grade, and Status.
CREATE OR ALTER PROC PR_DataByStuID
@StuID INT
AS 
BEGIN
	SELECT EnrollmentID, EnrollmentDate, Grade,EnrollmentStatus
	FROM ENROLLMENT
	WHERE StudentID = @StuID;
END;

--3.	Create a stored procedure that accepts two integers (min and max credits) and returns all courses whose credits fall between these values.
CREATE OR ALTER PROC PR_CreditsBetween
@Min INT,
@Max INT
AS
BEGIN
	SELECT *
	FROM COURSE
	WHERE CourseCredits BETWEEN @Min AND @Max;
END;

--4.	Create a stored procedure that accepts Course Name and returns the list of students enrolled in that course.
CREATE OR ALTER PROC PR_studentsByCourse 
@CourseName VARCHAR(100)
AS
BEGIN
	SELECT *
	FROM STUDENT S
	JOIN ENROLLMENT E
	ON S.StudentID = E.StudentID
	JOIN COURSE C
	ON E.CourseID = C.CourseID
	WHERE C.CourseName = @CourseName;
END;

--5.	Create a stored procedure that accepts Faculty Name and returns all course assignments.
CREATE OR ALTER PROC PR_CourseAssignments
@FacultyName VARCHAR(100)
AS
BEGIN
	SELECT *
	FROM COURSE_ASSIGNMENT CA
	JOIN FACULTY F
	ON CA.FacultyID = F.FacultyID
	WHERE FacultyName = @FacultyName;
END;

--6.	Create a stored procedure that accepts Semester number and Year, and returns all course assignments with faculty and classroom details.
CREATE OR ALTER PROC PR_SemWiseDetails
@Sem INT ,
@Year INT
AS
BEGIN
	SELECT *
	FROM COURSE_ASSIGNMENT CA
	LEFT JOIN FACULTY F
	ON CA.FacultyID = F.FacultyID
	WHERE CA.Semester = @Sem AND CA.Year = @Year;
END;

--Part – B 
--7.	Create a stored procedure that accepts the first letter of Status ('A', 'C', 'D') and returns enrollment details.
CREATE OR ALTER PROC PR_EnrollStatusByFL
@Letter CHAR(1)
AS
BEGIN
	SELECT * 
	FROM ENROLLMENT
	WHERE EnrollmentStatus LIKE @Letter+'%';
END;

EXEC PR_EnrollStatusByFL 'C';

--8.	Create a stored procedure that accepts either Student Name OR Department Name and returns student data accordingly.
CREATE OR ALTER PROCEDURE PR_GetStudentData
    @StudentName NVARCHAR(100) = NULL,
    @DepartmentName NVARCHAR(100) = NULL
AS
BEGIN
    SELECT *
    FROM STUDENT
    WHERE 
        (@StudentName IS NOT NULL AND StuName = @StudentName)
        OR
        (@DepartmentName IS NOT NULL AND StuDepartment = @DepartmentName);
END;

--9.	Create a stored procedure that accepts CourseID and returns all students enrolled grouped by enrollment status with counts.
CREATE OR ALTER PROC PR_StudentsByEnrollmentStatus
@CourseID VARCHAR(10),
@COUNT INT OUT
AS
BEGIN
	SELECT @COUNT=COUNT(s.StudentID)
    FROM ENROLLMENT e
    INNER JOIN STUDENT s 
	ON e.StudentID = s.StudentID
    WHERE e.CourseID = @CourseID
    GROUP BY e.EnrollmentStatus;
END;
DECLARE @C INT;
EXEC PR_StudentsByEnrollmentStatus 'IT101',@COUNT = @C OUT;
SELECT @C

--Part – C 
--10.	Create a stored procedure that accepts a year as input and returns all courses assigned to faculty in that year with classroom details.
CREATE OR ALTER PROC PR_CourseByYear
@YEAR INT
AS
BEGIN
	SELECT *
	FROM COURSE C
	LEFT JOIN COURSE_ASSIGNMENT CA
	ON C.CourseID = CA.CourseID
	WHERE CA.Year = @YEAR;
END;

--11.	Create a stored procedure that accepts From Date and To Date and returns all enrollments within that range with student and course details.
CREATE OR ALTER PROC PR_EnrollmentsByDate
@FDate DATE,
@TDate DATE
AS
BEGIN
	SELECT *
	FROM ENROLLMENT
	WHERE EnrollmentDate BETWEEN @FDate AND @TDate;
END;

--12.	Create a stored procedure that accepts FacultyID and calculates their total teaching load (sum of credits of all courses assigned).
CREATE OR ALTER PROC PR_TeachingLoad
@FacultyID INT
AS
BEGIN
	SELECT FacultyID,SUM(CourseCredits)
	FROM COURSE C
	JOIN COURSE_ASSIGNMENT CA
	ON C.CourseID = CA.CourseID
	WHERE FacultyID = @FacultyID
	GROUP BY FacultyID;
END; 
