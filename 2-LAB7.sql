 --Lab-7 Trigger (Instead of trigger) 
-- Table : Log(LogMessage varchar(100), logDate Datetime) 
--Part – A 
--1. Create trigger for blocking student deletion. 
CREATE OR ALTER TRIGGER TR_STU_DELETION
ON STUDENT
INSTEAD OF DELETE
AS BEGIN
	PRINT 'Student deletion is not allowed'
END
DROP TRIGGER TR_STU_DELETION
--2. Create trigger for making course read-only. 
CREATE OR ALTER TRIGGER TR_COU_CHANGE
ON COURSE
INSTEAD OF DELETE,UPDATE,INSERT
AS BEGIN
	PRINT 'You can only read all courses'
END
DROP TRIGGER TR_COU_CHANGE
--3. Create trigger for preventing faculty removal. 
CREATE OR ALTER TRIGGER TR_FAC_REMOVAL
ON FACULTY
INSTEAD OF DELETE
AS BEGIN
	PRINT 'You cannot remove faculty'
END
DROP TRIGGER TR_FAC_REMOVAL
--4. Create instead of trigger to log all operations on COURSE (INSERT/UPDATE/DELETE) into Log table. 
--(Example: INSERT/UPDATE/DELETE operations are blocked for you in course table) 
CREATE OR ALTER TRIGGER TR_COU_CHANGE
ON COURSE
INSTEAD OF DELETE,UPDATE,INSERT
AS BEGIN
	PRINT 'INSERT/UPDATE/DELETE operations are blocked for you in course table'
	INSERT INTO LOG VALUES('INSERT/UPDATE/DELETE OPERATION NOT HAPPENED',GETDATE())
END
DROP TRIGGER TR_COU_CHANGE
--5. Create trigger to Block student to update their enrollment year and print message ‘students are not 
--allowed to update their enrollment year’ 
CREATE OR ALTER TRIGGER TR_STU_UPDATE
ON STUDENT
INSTEAD OF UPDATE
AS BEGIN
	IF UPDATE(StuEnrollmentYear)
	BEGIN
		PRINT 'students are not allowed to update their enrollment year'
	END	
END
DROP TRIGGER TR_STU_UPDATE
--6. Create trigger for student age validation (Min 18). 
CREATE OR ALTER TRIGGER TR_STU_LESS_18
ON STUDENT
INSTEAD OF INSERT
AS BEGIN
	DECLARE @DOB DATE
	SELECT @DOB = StuDateOfBirth FROM INSERTED
	IF (DATEDIFF(YEAR,@DOB,GETDATE()) < 18)
	BEGIN
		PRINT 'student Age is less than 18'
	END	
END
DROP TRIGGER TR_STU_LESS_18
--Part – B 
--7. Create trigger for unique faculty’s email check. 
CREATE OR ALTER TRIGGER TR_UNIQUE_FAC
ON FACULTY
INSTEAD OF INSERT
AS BEGIN
	DECLARE @EMAIL VARCHAR(100)	,@ID INT
	SELECT @EMAIL =  FacultyEmail,@ID = FacultyID FROM INSERTED

	IF(@EMAIL IN (SELECT FacultyEmail FROM FACULTY) AND @ID IN (SELECT FacultyID FROM FACULTY))
	BEGIN
		PRINT 'Same email insert is not allowed'
	END 
	ELSE
		INSERT INTO FACULTY SELECT * FROM INSERTED
END
DROP TRIGGER TR_UNIQUE_FAC 
--8. Create trigger for preventing duplicate enrollment. 
CREATE OR ALTER TRIGGER TR_UNIQUE_ENROLL
ON ENROLLMENT
INSTEAD OF INSERT
AS BEGIN
	DECLARE @SID INT	,@CID INT
	SELECT @SID =  StudentID,@CID = CourseID FROM INSERTED

	IF(@CID IN (SELECT CourseID FROM ENROLLMENT WHERE StudentID = @SID))
	BEGIN
		PRINT 'NOT ALLOWED'
	END 
	ELSE
		INSERT INTO ENROLLMENT (StudentID,CourseID,EnrollmentDate,Grade,EnrollmentStatus) SELECT StudentID,CourseID,EnrollmentDate,Grade,EnrollmentStatus FROM INSERTED
END
DROP TRIGGER TR_UNIQUE_ENROLL 
--Part - C 
--9. Create trigger to Allow enrolment in month from Jan to August, otherwise print message enrolment 
--closed. 
CREATE OR ALTER TRIGGER TR_ENROLL_MONTH_CHECK
ON ENROLLMENT
INSTEAD OF INSERT
AS
BEGIN
	IF EXISTS (SELECT 1 FROM INSERTED WHERE MONTH(ISNULL(EnrollmentDate, GETDATE())) BETWEEN 1 AND 8)
	BEGIN
		INSERT INTO ENROLLMENT (StudentID, CourseID, EnrollmentDate, Grade, EnrollmentStatus)
		SELECT StudentID, CourseID, EnrollmentDate, Grade, EnrollmentStatus
		FROM INSERTED
		WHERE MONTH(ISNULL(EnrollmentDate, GETDATE())) BETWEEN 1 AND 8;
	END
	ELSE
	BEGIN
		PRINT 'enrolment closed';
	END
END;
DROP TRIGGER TR_ENROLL_MONTH_CHECK;

--10. Create trigger to Allow only grade change in enrollment (block other updates)
CREATE OR ALTER TRIGGER TR_ENROLL_GRADE_ONLY
ON ENROLLMENT
INSTEAD OF UPDATE
AS
BEGIN
	IF UPDATE(StudentID) OR UPDATE(CourseID) OR UPDATE(EnrollmentDate) OR UPDATE(EnrollmentStatus)
	BEGIN
		PRINT 'Only Grade updates are allowed on ENROLLMENT table';
	END
	ELSE
	BEGIN
		UPDATE E
		SET E.Grade = I.Grade
		FROM ENROLLMENT E
		JOIN INSERTED I ON E.EnrollmentID = I.EnrollmentID;
	END
END;
DROP TRIGGER TR_ENROLL_GRADE_ONLY;