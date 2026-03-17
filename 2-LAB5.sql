--Part – A
--1. Create a cursor Course_Cursor to fetch all rows from COURSE table and display them.
DECLARE  @CID VARCHAR(10),@NAME VARCHAR(100),@CREDITS INT,@DEPT VARCHAR(50),@SEM INT
DECLARE Course_Cursor CURSOR
FOR SELECT CourseID,CourseName,CourseCredits,CourseDepartment,CourseSemester
		FROM COURSE
OPEN Course_Cursor
FETCH NEXT FROM Course_Cursor INTO @CID,@NAME,@CREDITS,@DEPT,@SEM
WHILE @@FETCH_STATUS=0
BEGIN
	PRINT CONCAT(@CID,' ',@NAME,' ',@CREDITS,' ',@DEPT,' ',@SEM)
	FETCH NEXT FROM Course_Cursor INTO @CID,@NAME,@CREDITS,@DEPT,@SEM
END
CLOSE Course_Cursor
DEALLOCATE Course_Cursor
--2. Create a cursor Student_Cursor_Fetch to fetch records in form of StudentID_StudentName (Example:
--1_Raj Patel).
DECLARE  @SID VARCHAR(10),@NAME VARCHAR(100)
DECLARE Student_Cursor_Fetch CURSOR
FOR SELECT StudentID,StuName
		FROM STUDENT
OPEN Student_Cursor_Fetch
FETCH NEXT FROM Student_Cursor_Fetch INTO @SID,@NAME
WHILE @@FETCH_STATUS=0
BEGIN
	PRINT CONCAT(@SID,'_',@NAME)
	FETCH NEXT FROM Student_Cursor_Fetch INTO @SID,@NAME
END
CLOSE Student_Cursor_Fetch
DEALLOCATE Student_Cursor_Fetch
--3. Create a cursor to find and display all courses with Credits greater than 3.
DECLARE  @CID VARCHAR(10),@NAME VARCHAR(100),@CREDITS INT,@DEPT VARCHAR(50),@SEM INT
DECLARE Course_Cursor_G3 CURSOR
FOR SELECT CourseID,CourseName,CourseCredits,CourseDepartment,CourseSemester
		FROM COURSE
		WHERE CourseCredits > 3
OPEN Course_Cursor_G3
FETCH NEXT FROM Course_Cursor_G3 INTO @CID,@NAME,@CREDITS,@DEPT,@SEM
WHILE @@FETCH_STATUS=0
BEGIN
	PRINT CONCAT(@CID,' ',@NAME,' ',@CREDITS,' ',@DEPT,' ',@SEM)
	FETCH NEXT FROM Course_Cursor_G3 INTO @CID,@NAME,@CREDITS,@DEPT,@SEM
END
CLOSE Course_Cursor_G3
DEALLOCATE Course_Cursor_G3
--4. Create a cursor to display all students who enrolled in year 2021 or later.
DECLARE @NAME VARCHAR(100)
DECLARE STU_2021 CURSOR
FOR SELECT StuName
		FROM STUDENT 
		WHERE StuEnrollmentYear >= 2021
OPEN STU_2021
FETCH NEXT FROM STU_2021 INTO @NAME
WHILE @@FETCH_STATUS=0
BEGIN
	PRINT @NAME
	FETCH NEXT FROM STU_2021 INTO @NAME
END
CLOSE STU_2021
DEALLOCATE STU_2021
--5. Create a cursor Course_CursorUpdate that retrieves all courses and increases Credits by 1 for courses
--with Credits less than 4.
DECLARE @CID VARCHAR(10)
DECLARE Course_CursorUpdate CURSOR
FOR SELECT CourseID
		FROM COURSE 
		WHERE CourseCredits < 4
OPEN Course_CursorUpdate
FETCH NEXT FROM Course_CursorUpdate INTO @CID
WHILE @@FETCH_STATUS=0
BEGIN
	UPDATE COURSE
	SET CourseCredits = CourseCredits+1
	WHERE CourseID = @CID
	FETCH NEXT FROM Course_CursorUpdate INTO @CID
END
CLOSE Course_CursorUpdate
DEALLOCATE Course_CursorUpdate
--6. Create a Cursor to fetch Student Name with Course Name (Example: Raj Patel is enrolled in Database
--Management System)
DECLARE @CNAME VARCHAR(10),@NAME VARCHAR(10)
DECLARE Course_CursorUpdate CURSOR
FOR SELECT S.StuName,C.CourseName
		FROM COURSE C
		JOIN ENROLLMENT E
		ON E.CourseID = C.CourseID
		JOIN STUDENT S
		ON E.StudentID = S.StudentID
OPEN Course_CursorUpdate
FETCH NEXT FROM Course_CursorUpdate INTO @NAME,@CNAME
WHILE @@FETCH_STATUS=0
BEGIN
	PRINT CONCAT( @NAME,' is enrolled in ',@CNAME)
	FETCH NEXT FROM Course_CursorUpdate INTO @NAME,@CNAME
END
CLOSE Course_CursorUpdate
DEALLOCATE Course_CursorUpdate
--7. Create a cursor to insert data into new table if student belong to ‘CSE’ department. (create new table
--CSEStudent with relevant columns)
CREATE TABLE CSE_STU(
SNAME VARCHAR(100),
STUID INT
)
DECLARE @SNAME VARCHAR(100),@ID INT
DECLARE INSERT_CURSOR CURSOR
FOR SELECT StudentID,StuName
		FROM STUDENT
		WHERE StuDepartment = 'CSE'
OPEN INSERT_CURSOR
FETCH NEXT FROM INSERT_CURSOR INTO @ID,@SNAME
WHILE @@FETCH_STATUS = 0
BEGIN
	INSERT INTO CSE_STU VALUES(@SNAME,@ID)
	FETCH NEXT FROM INSERT_CURSOR INTO @ID,@SNAME
END;
CLOSE INSERT_CURSOR
DEALLOCATE INSERT_CURSOR

--Part – B
--8. Create a cursor to update all NULL grades to 'F' for enrollments with Status 'Completed'
DECLARE @ID INT
DECLARE UPDATE_CURSOR CURSOR
FOR SELECT EnrollmentID
		FROM ENROLLMENT
		WHERE Grade IS NULL AND EnrollmentStatus = 'Completed'
OPEN UPDATE_CURSOR
FETCH NEXT FROM UPDATE_CURSOR INTO @ID
WHILE @@FETCH_STATUS = 0
BEGIN
	UPDATE ENROLLMENT
	SET EnrollmentStatus = 'F'
	WHERE EnrollmentID = @ID
	FETCH NEXT FROM UPDATE_CURSOR INTO @ID
END;
CLOSE UPDATE_CURSOR
DEALLOCATE UPDATE_CURSOR
--9. Cursor to show Faculty with Course they teach (EX: Dr. Sheth teaches Data structure)
DECLARE  @SID VARCHAR(10),@NAME VARCHAR(100)
DECLARE Student_Cursor_Fetch CURSOR
FOR SELECT StudentID,StuName
		FROM STUDENT
OPEN Student_Cursor_Fetch
FETCH NEXT FROM Student_Cursor_Fetch INTO @SID,@NAME
WHILE @@FETCH_STATUS=0
BEGIN
	PRINT CONCAT(@SID,'_',@NAME)
	FETCH NEXT FROM Student_Cursor_Fetch INTO @SID,@NAME
END
CLOSE Student_Cursor_Fetch
DEALLOCATE Student_Cursor_Fetch
--Part – C
--10. Cursor to calculate total credits per student (Example: Raj Patel has total credits = 15)