--Lab-5 Cursor
--Part – A
--1. Create a cursor Course_Cursor to fetch all rows from COURSE table and display them.
DECLARE @CID VARCHAR(10), @NAME VARCHAR(100), @CREDITS INT, @DEPT VARCHAR(50), @SEM INT;
DECLARE Course_Cursor CURSOR FOR
	SELECT CourseID, CourseName, CourseCredits, CourseDepartment, CourseSemester
	FROM COURSE;
OPEN Course_Cursor;
FETCH NEXT FROM Course_Cursor INTO @CID, @NAME, @CREDITS, @DEPT, @SEM;
WHILE @@FETCH_STATUS = 0
BEGIN
	PRINT CONCAT(@CID, ' ', @NAME, ' ', @CREDITS, ' ', @DEPT, ' ', @SEM);
	FETCH NEXT FROM Course_Cursor INTO @CID, @NAME, @CREDITS, @DEPT, @SEM;
END;
CLOSE Course_Cursor;
DEALLOCATE Course_Cursor;

--2. Create a cursor Student_Cursor_Fetch to fetch records in form of StudentID_StudentName (Example: 1_Raj Patel).
DECLARE @SID INT, @SNAME VARCHAR(100);
DECLARE Student_Cursor_Fetch CURSOR FOR
	SELECT StudentID, StuName FROM STUDENT;
OPEN Student_Cursor_Fetch;
FETCH NEXT FROM Student_Cursor_Fetch INTO @SID, @SNAME;
WHILE @@FETCH_STATUS = 0
BEGIN
	PRINT CONCAT(@SID, '_', @SNAME);
	FETCH NEXT FROM Student_Cursor_Fetch INTO @SID, @SNAME;
END;
CLOSE Student_Cursor_Fetch;
DEALLOCATE Student_Cursor_Fetch;

--3. Create a cursor to find and display all courses with Credits greater than 3.
DECLARE @CID3 VARCHAR(10), @NAME3 VARCHAR(100), @CREDITS3 INT, @DEPT3 VARCHAR(50), @SEM3 INT;
DECLARE Course_Cursor_G3 CURSOR FOR
	SELECT CourseID, CourseName, CourseCredits, CourseDepartment, CourseSemester
	FROM COURSE
	WHERE CourseCredits > 3;
OPEN Course_Cursor_G3;
FETCH NEXT FROM Course_Cursor_G3 INTO @CID3, @NAME3, @CREDITS3, @DEPT3, @SEM3;
WHILE @@FETCH_STATUS = 0
BEGIN
	PRINT CONCAT(@CID3, ' ', @NAME3, ' ', @CREDITS3, ' ', @DEPT3, ' ', @SEM3);
	FETCH NEXT FROM Course_Cursor_G3 INTO @CID3, @NAME3, @CREDITS3, @DEPT3, @SEM3;
END;
CLOSE Course_Cursor_G3;
DEALLOCATE Course_Cursor_G3;

--4. Create a cursor to display all students who enrolled in year 2021 or later.
DECLARE @STU21 VARCHAR(100);
DECLARE STU_2021 CURSOR FOR
	SELECT StuName FROM STUDENT WHERE StuEnrollmentYear >= 2021;
OPEN STU_2021;
FETCH NEXT FROM STU_2021 INTO @STU21;
WHILE @@FETCH_STATUS = 0
BEGIN
	PRINT @STU21;
	FETCH NEXT FROM STU_2021 INTO @STU21;
END;
CLOSE STU_2021;
DEALLOCATE STU_2021;

--5. Create a cursor Course_CursorUpdate that retrieves all courses and increases Credits by 1 for courses with Credits less than 4.
DECLARE @CID5 VARCHAR(10);
DECLARE Course_CursorUpdate CURSOR FOR
	SELECT CourseID FROM COURSE WHERE CourseCredits < 4;
OPEN Course_CursorUpdate;
FETCH NEXT FROM Course_CursorUpdate INTO @CID5;
WHILE @@FETCH_STATUS = 0
BEGIN
	UPDATE COURSE SET CourseCredits = CourseCredits + 1 WHERE CourseID = @CID5;
	FETCH NEXT FROM Course_CursorUpdate INTO @CID5;
END;
CLOSE Course_CursorUpdate;
DEALLOCATE Course_CursorUpdate;

--6. Create a Cursor to fetch Student Name with Course Name (Example: Raj Patel is enrolled in Database Management System)
DECLARE @CNAME6 VARCHAR(100), @NAME6 VARCHAR(100);
DECLARE Stu_Course_Cursor CURSOR FOR
	SELECT S.StuName, C.CourseName
	FROM COURSE C
	JOIN ENROLLMENT E ON E.CourseID = C.CourseID
	JOIN STUDENT S ON E.StudentID = S.StudentID;
OPEN Stu_Course_Cursor;
FETCH NEXT FROM Stu_Course_Cursor INTO @NAME6, @CNAME6;
WHILE @@FETCH_STATUS = 0
BEGIN
	PRINT CONCAT(@NAME6, ' is enrolled in ', @CNAME6);
	FETCH NEXT FROM Stu_Course_Cursor INTO @NAME6, @CNAME6;
END;
CLOSE Stu_Course_Cursor;
DEALLOCATE Stu_Course_Cursor;

--7. Create a cursor to insert data into new table if student belong to 'CSE' department. (create new table CSEStudent with relevant columns)
IF OBJECT_ID('CSEStudent', 'U') IS NULL
BEGIN
	CREATE TABLE CSEStudent (
		StudentID INT,
		StuName VARCHAR(100),
		StuDepartment VARCHAR(50)
	);
END;

DECLARE @CSEID INT, @CSENAME VARCHAR(100), @CSEDEPT VARCHAR(50);
DECLARE INSERT_CURSOR CURSOR FOR
	SELECT StudentID, StuName, StuDepartment
	FROM STUDENT
	WHERE StuDepartment = 'CSE';
OPEN INSERT_CURSOR;
FETCH NEXT FROM INSERT_CURSOR INTO @CSEID, @CSENAME, @CSEDEPT;
WHILE @@FETCH_STATUS = 0
BEGIN
	INSERT INTO CSEStudent (StudentID, StuName, StuDepartment)
	VALUES (@CSEID, @CSENAME, @CSEDEPT);
	FETCH NEXT FROM INSERT_CURSOR INTO @CSEID, @CSENAME, @CSEDEPT;
END;
CLOSE INSERT_CURSOR;
DEALLOCATE INSERT_CURSOR;

--Part – B
--8. Create a cursor to update all NULL grades to 'F' for enrollments with Status 'Completed'
DECLARE @EID8 INT;
DECLARE UPDATE_CURSOR CURSOR FOR
	SELECT EnrollmentID
	FROM ENROLLMENT
	WHERE Grade IS NULL AND EnrollmentStatus = 'Completed';
OPEN UPDATE_CURSOR;
FETCH NEXT FROM UPDATE_CURSOR INTO @EID8;
WHILE @@FETCH_STATUS = 0
BEGIN
	UPDATE ENROLLMENT SET Grade = 'F' WHERE EnrollmentID = @EID8;
	FETCH NEXT FROM UPDATE_CURSOR INTO @EID8;
END;
CLOSE UPDATE_CURSOR;
DEALLOCATE UPDATE_CURSOR;

--9. Cursor to show Faculty with Course they teach (EX: Dr. Sheth teaches Data structure)
DECLARE @FNAME9 VARCHAR(100), @CNAME9 VARCHAR(100);
DECLARE Faculty_Course_Cursor CURSOR FOR
	SELECT F.FacultyName, C.CourseName
	FROM COURSE_ASSIGNMENT CA
	JOIN FACULTY F ON CA.FacultyID = F.FacultyID
	JOIN COURSE C ON CA.CourseID = C.CourseID;
OPEN Faculty_Course_Cursor;
FETCH NEXT FROM Faculty_Course_Cursor INTO @FNAME9, @CNAME9;
WHILE @@FETCH_STATUS = 0
BEGIN
	PRINT CONCAT(@FNAME9, ' teaches ', @CNAME9);
	FETCH NEXT FROM Faculty_Course_Cursor INTO @FNAME9, @CNAME9;
END;
CLOSE Faculty_Course_Cursor;
DEALLOCATE Faculty_Course_Cursor;

--Part – C
--10. Cursor to calculate total credits per student (Example: Raj Patel has total credits = 15)
DECLARE @SNAME10 VARCHAR(100), @TOTCRED10 INT;
DECLARE Student_Credits_Cursor CURSOR FOR
	SELECT S.StuName, ISNULL(SUM(C.CourseCredits), 0)
	FROM STUDENT S
	LEFT JOIN ENROLLMENT E ON S.StudentID = E.StudentID
	LEFT JOIN COURSE C ON E.CourseID = C.CourseID
	GROUP BY S.StudentID, S.StuName;
OPEN Student_Credits_Cursor;
FETCH NEXT FROM Student_Credits_Cursor INTO @SNAME10, @TOTCRED10;
WHILE @@FETCH_STATUS = 0
BEGIN
	PRINT CONCAT(@SNAME10, ' has total credits = ', @TOTCRED10);
	FETCH NEXT FROM Student_Credits_Cursor INTO @SNAME10, @TOTCRED10;
END;
CLOSE Student_Credits_Cursor;
DEALLOCATE Student_Credits_Cursor;
