--Lab-8 Exception Handling 
-- Part – A 
--1. Handle Divide by Zero Error and Print message like: Error occurs that is - Divide by zero error. 
CREATE OR ALTER PROCEDURE PR_ZERODIVERROR
@A INT,
@B INT
AS BEGIN
	BEGIN TRY
		PRINT @A/@B
	END TRY
	BEGIN CATCH
		PRINT ERROR_MESSAGE()
	END CATCH
END

EXEC PR_ZERODIVERROR 10,0;

--2. Try to convert string to integer and handle the error using try…catch block. 
CREATE OR ALTER PROCEDURE PR_STRTOINT
@A VARCHAR(5)
AS BEGIN
	BEGIN TRY
		PRINT CAST(@A AS INT)
	END TRY
	BEGIN CATCH
		PRINT ERROR_MESSAGE()
	END CATCH
END

EXEC PR_STRTOINT 'RUTVI'
--3. Create a procedure that prints the sum of two numbers: take both numbers as integer & handle 
--exception with all error functions if any one enters string value in numbers otherwise print result. 
CREATE OR ALTER PROCEDURE PR_STRINNUM
@A INT,
@B INT
AS BEGIN
		DECLARE @C INT
		SET @C = @A+@B
		PRINT CAST(@C AS VARCHAR)
END

BEGIN TRY
	EXEC PR_STRINNUM 'A',19
END TRY
BEGIN CATCH
	SELECT
		ERROR_NUMBER() AS NUMBER,
		ERROR_MESSAGE() AS ERR_MESSAGE,
		ERROR_SEVERITY() AS SEVERITY,
		ERROR_STATE() AS STAT
END CATCH

--4. Handle a Primary Key Violation while inserting data into student table and print the error details such 
--as the error message, error number, severity, and state. 
CREATE OR ALTER PROCEDURE PR_PRIKEYVIOLATION
@A VARCHAR(10),
@B VARCHAR(100),
@C INT,
@D VARCHAR(50),
@E INT
AS BEGIN
	BEGIN TRY
		INSERT INTO COURSE VALUES(@A,@B,@C,@D,@E)
	END TRY
	BEGIN CATCH
		SELECT
			ERROR_NUMBER() AS NUMBER,
			ERROR_MESSAGE() AS ERR_MESSAGE,
			ERROR_SEVERITY() AS SEVERITY,
			ERROR_STATE() AS STAT
	END CATCH
END

EXEC PR_PRIKEYVIOLATION 'CS101','A',2,'D',5
--5. Throw custom exception using stored procedure which accepts StudentID as input & that throws 
--Error like no StudentID is available in database. 
CREATE OR ALTER PROCEDURE PR_ZEROCOUNT
@A INT
AS BEGIN
	BEGIN TRY
		IF NOT EXISTS
		(
			SELECT * FROM STUDENT WHERE StudentID = @A
		)
		THROW 50001,'NO STUDENT EXISTS',1
		ELSE
		 PRINT 'STUDENT FOUND'
	END TRY
	BEGIN CATCH
		SELECT
			ERROR_NUMBER() AS NUMBER,
			ERROR_MESSAGE() AS ERR_MESSAGE,
			ERROR_STATE() AS STAT
	END CATCH
END

EXEC PR_ZEROCOUNT 10000;
--6. Handle a Foreign Key Violation while inserting data into Enrollment table and print appropriate error 
--message. 
CREATE OR ALTER PROCEDURE PR_FOREKEYVIOLATION
@B INT,
@C VARCHAR(10),
@D DATE,
@E VARCHAR(2),
@F VARCHAR(20)
AS BEGIN
	BEGIN TRY
		INSERT INTO ENROLLMENT VALUES(@B,@C,@D,@E,@F)
	END TRY
	BEGIN CATCH
		SELECT
			ERROR_NUMBER() AS NUMBER,
			ERROR_MESSAGE() AS ERR_MESSAGE,
			ERROR_SEVERITY() AS SEVERITY,
			ERROR_STATE() AS STAT
	END CATCH
END

EXEC PR_FOREKEYVIOLATION 100000,101,'01-07-2021','A','COMPLETED'
SELECT * FROM ENROLLMENT

--Part – B 
--7. Handle Invalid Date Format 
CREATE OR ALTER PROCEDURE PR_INVALIDDATE
@B DATE
AS BEGIN
	PRINT 'CORRECT'
END

BEGIN TRY
	EXEC PR_INVALIDDATE '1-2024-5'
END TRY
BEGIN CATCH
	SELECT
		ERROR_NUMBER() AS NUMBER,
		ERROR_MESSAGE() AS ERR_MESSAGE,
		ERROR_SEVERITY() AS SEVERITY,
		ERROR_STATE() AS STAT
	END CATCH
--8. Procedure to Update faculty’s Email with Error Handling. 
CREATE OR ALTER PROCEDURE PR_UPDATE_FACULTY_EMAIL
	@FacultyID INT,
	@NewEmail VARCHAR(100)
AS
BEGIN
	BEGIN TRY
		IF NOT EXISTS (SELECT 1 FROM FACULTY WHERE FacultyID = @FacultyID)
			THROW 50002, 'FacultyID not found in database.', 1;

		IF @NewEmail NOT LIKE '%_@_%._%'
			THROW 50003, 'Invalid email format.', 1;

		UPDATE FACULTY
		SET FacultyEmail = @NewEmail
		WHERE FacultyID = @FacultyID;

		PRINT 'Faculty email updated successfully.';
	END TRY
	BEGIN CATCH
		SELECT
			ERROR_NUMBER() AS ErrorNumber,
			ERROR_MESSAGE() AS ErrorMessage,
			ERROR_SEVERITY() AS ErrorSeverity,
			ERROR_STATE() AS ErrorState;
	END CATCH
END;
GO
EXEC PR_UPDATE_FACULTY_EMAIL 101, 'sheth.updated@univ.edu';

--9. Throw custom exception that throws error if the data is invalid. 
CREATE OR ALTER PROCEDURE PR_VALIDATE_CREDITS
	@Credits INT
AS
BEGIN
	BEGIN TRY
		IF @Credits IS NULL OR @Credits < 1 OR @Credits > 10
			THROW 50004, 'Invalid course credits: value must be between 1 and 10.', 1;
		PRINT 'Valid course credits.';
	END TRY
	BEGIN CATCH
		SELECT
			ERROR_NUMBER() AS ErrorNumber,
			ERROR_MESSAGE() AS ErrorMessage,
			ERROR_SEVERITY() AS ErrorSeverity,
			ERROR_STATE() AS ErrorState;
	END CATCH
END;
GO
EXEC PR_VALIDATE_CREDITS 15;

--Part – C 
--10. Write a script that checks if a faculty’s salary is NULL. If it is, use RAISERROR to show a message with a 
--severity of 16. (Note: Do not use any table)
DECLARE @FacultySalary DECIMAL(10, 2) = NULL;
BEGIN TRY
	IF @FacultySalary IS NULL
		RAISERROR('Faculty salary cannot be NULL.', 16, 1);
END TRY
BEGIN CATCH
	SELECT
		ERROR_NUMBER() AS ErrorNumber,
		ERROR_MESSAGE() AS ErrorMessage,
		ERROR_SEVERITY() AS ErrorSeverity,
		ERROR_STATE() AS ErrorState;
END CATCH;