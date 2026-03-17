 --Lab-6 Trigger (After trigger) 
-- Table : Log(LogMessage varchar(100), logDate Datetime) 
CREATE TABLE LOG(
LogMessage VARCHAR(100),
logDate DATETIME
)
--Part – A 
--1. Create trigger for printing appropriate message after student registration. 
CREATE OR ALTER TRIGGER  TR_AFTER_STUDENT
ON STUDENT
FOR INSERT
AS
BEGIN
	PRINT 'NEW STUDENT SUCCESSFULLY REGISTERED!'
END
DROP TRIGGER TR_AFTER_STUDENT

--2. Create trigger for printing appropriate message after faculty deletion. 
CREATE OR ALTER TRIGGER TR_AFTER_FACULTY
ON FACULTY
AFTER DELETE
AS
BEGIN
	PRINT 'FACULTY DELETED SUCCESSFULLY!'
END
DROP TRIGGER TR_AFTER_FACULTY

--3. Create trigger for monitoring all events on course table. (print only appropriate message) 
CREATE OR ALTER TRIGGER TR_AFTER_COURSE
ON COURSE
AFTER INSERT,UPDATE,DELETE
AS
BEGIN
	PRINT 'COURSE TABLE UPDATED'
END
DROP TRIGGER TR_AFTER_COURSE

--4. Create trigger for logging data on new student registration in Log table. 
CREATE OR ALTER TRIGGER TR_AFTER_STUDENT
ON STUDENT
AFTER INSERT
AS
BEGIN
	DECLARE @ID INT
	SELECT @ID = StudentID FROM INSERTED
	INSERT INTO LOG VALUES(CONCAT('STUDENT WITH ID ',@ID,' INSERTED'),GETDATE())
END
DROP TRIGGER TR_AFTER_STUDENT

--5. Create trigger for auto-uppercasing faculty names. 
CREATE OR ALTER TRIGGER TR_AFTER_FACULTY
ON FACULTY
AFTER INSERT
AS
BEGIN
	UPDATE FACULTY
	SET FacultyName = UPPER(FacultyName)
	WHERE FacultyID IN (SELECT FacultyID FROM INSERTED)
END
DROP TRIGGER TR_AFTER_FACULTY

--6. Create trigger for calculating faculty experience (Note: Add required column in faculty table) 
ALTER TABLE FACULTY
ADD FacultyExperience INT

CREATE OR ALTER TRIGGER TR_AFTER_FACULTY
ON FACULTY
AFTER INSERT,UPDATE
AS
BEGIN
	DECLARE @JOINDATE DATE
	SELECT @JOINDATE = FacultyJoiningDate FROM INSERTED
	UPDATE FACULTY
	SET FacultyExperience = DATEDIFF(YEAR,@JOINDATE,GETDATE())
	WHERE FacultyID IN (SELECT FacultyID FROM INSERTED)
END
DROP TRIGGER TR_AFTER_FACULTY
--Part – B 
--7. Create trigger for auto-stamping enrollment dates. 
CREATE OR ALTER TRIGGER TR_AFTER_ENROLLMENT
ON ENROLLMENT
AFTER INSERT
AS
BEGIN
	UPDATE ENROLLMENT
	SET EnrollmentDate = GETDATE()
	WHERE EnrollmentID = (SELECT EnrollmentID FROM INSERTED)
END
DROP TRIGGER TR_AFTER_ENROLLMENT

--8. Create trigger for logging data After course assignment - log course and faculty detail. 
CREATE TABLE LOGDETAIL(
	CNAME VARCHAR(100),
	FNAME VARCHAR(100),
	ADATE DATE
)
CREATE OR ALTER TRIGGER TR_AFTER_COURSE_ASSIGNMENT
ON COURSE_ASSIGNMENT 
AFTER INSERT
AS
BEGIN
	DECLARE @CID INT
	DECLARE @FID INT
	DECLARE @CNAME VARCHAR(100)
	DECLARE @FNAME VARCHAR(100)
	SELECT @CID = CourseID , @FID = FacultyID FROM INSERTED
	SELECT @CNAME = CourseName FROM COURSE WHERE CourseID = @CID
	SELECT @FNAME = FacultyName FROM FACULTY WHERE FacultyID = @FID
	INSERT INTO LOGDETAIL VALUES (@CNAME,@FNAME,GETDATE())
END
DROP TRIGGER TR_AFTER_COURSE_ASSIGNMENT
--Part - C 
--9. Create trigger for updating student phone and print the old and new phone number. 
CREATE OR ALTER TRIGGER TR_AFTER_STUDENT
ON STUDENT
AFTER UPDATE
AS
BEGIN
	PRINT SELECT
--10. Create trigger for updating course credit log old and new credits in log table. 