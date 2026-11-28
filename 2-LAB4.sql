   --UDF 
--Lab-4 
--Part-A 
--1. Write a scalar function to print "Welcome to DBMS Lab".
CREATE OR ALTER FUNCTION FN_PRINTWELCOME()
RETURNS VARCHAR(50)
AS
BEGIN
	RETURN 'Welcome to DBMS Lab';
END;

SELECT DBO.FN_PRINTWELCOME();
--2. Write a scalar function to calculate simple interest.  
CREATE OR ALTER FUNCTION FN_SimpleInterest(@P INT,@R INT,@N INT)
RETURNS FLOAT
AS
BEGIN
	RETURN (@P*@R*@N)/100;
END;

SELECT DBO.FN_SimpleInterest(10,20,30);
--3. Function to Get Difference in Days Between Two Given Dates 
CREATE OR ALTER FUNCTION FN_DiffInDates(@D1 DATE,@D2 DATE)
RETURNS INT
AS
BEGIN
	RETURN DATEDIFF(DAY,@D1,@D2);
END;

SELECT DBO.FN_DiffInDates('5-5-25','5-10-25');
--4. Write a scalar function which returns the sum of Credits for two given CourseIDs. 
CREATE OR ALTER FUNCTION FN_SumOfCredits(@ID1 VARCHAR(10),@ID2 VARCHAR(10))
RETURNS INT
AS
BEGIN
	DECLARE @SUM INT
	SELECT @SUM = SUM(CourseCredits)
	FROM COURSE
	WHERE CourseID IN (@ID1,@ID2)
	RETURN @SUM;
END;
SELECT DBO.FN_SumOfCredits('CS101','CS102');
--5. Write a function to check whether the given number is ODD or EVEN. 
CREATE OR ALTER FUNCTION FN_OddOrEven(@N INT)
RETURNS VARCHAR(10)
AS
BEGIN
	RETURN CASE
		WHEN @N%2 = 0 THEN 'EVEN'
		ELSE 'ODD'
	END;
END;

SELECT DBO.FN_OddOrEven(12)
--6. Write a function to print number from 1 to N. (Using while loop) 
CREATE OR ALTER FUNCTION FN_Printing(@N INT)
RETURNS VARCHAR(200)
AS  
BEGIN
	DECLARE @MSG VARCHAR(200),@I INT
	SET @MSG = ''
	SET @I = 1;
	WHILE @I<=@N
	BEGIN
		SET @MSG = CONCAT(@MSG,@I,' ')
		SET @I = @I+1
	END
	RETURN @MSG;
END;
SELECT DBO.FN_Printing(12);
--7. Write a scalar function to calculate factorial of total credits for a given CourseID. 
CREATE OR ALTER FUNCTION FN_FactOfCredits(@ID1 VARCHAR(10))
RETURNS INT
AS
BEGIN
	DECLARE @CREDIT INT,@I INT,@FACT INT
	SET @I = 1
	SET @FACT = 1
	SELECT @CREDIT = CourseCredits
	FROM COURSE
	WHERE CourseID  = @ID1
	WHILE @I<=@CREDIT
	BEGIN
		SET @FACT = @FACT * @I
		SET @I = @I+1
	END

	RETURN @FACT;
END;
SELECT DBO.FN_FactOfCredits('CS101');
--8. Write a scalar function to check whether a given EnrollmentYear is in the past, current or future (Case 
--statement)  
CREATE OR ALTER FUNCTION FN_EnrollmentYear(@N DATE)
RETURNS VARCHAR(10)
AS
BEGIN
	RETURN CASE
		WHEN YEAR(GETDATE())>YEAR(@N) THEN 'PAST'
		WHEN YEAR(GETDATE())=YEAR(@N) THEN 'CURRENT'
		ELSE 'FUTURE'
	END
END;
SELECT DBO.FN_EnrollmentYear('2025-9-10');
--9. Write a table-valued function that returns details of students whose names start with a given letter. 
CREATE OR ALTER FUNCTION FN_TABLE(@LETT CHAR(1))
RETURNS TABLE
AS
	RETURN
	           SELECT * FROM STUDENT
				WHERE StuName LIKE @LETT + '%';
SELECT * FROM DBO.FN_TABLE('A')
--10. Write a table-valued function that returns unique department names from the STUDENT table. 
CREATE OR ALTER FUNCTION FN_Dept()
RETURNS TABLE
AS
	RETURN
	           SELECT DISTINCT StuDepartment FROM STUDENT
SELECT * FROM DBO.FN_Dept()
--Part-B 
--11. Write a scalar function that calculates age in years given a DateOfBirth. 
CREATE OR ALTER FUNCTION FN_Age(@DOB DATE)
RETURNS INT
AS
BEGIN
	RETURN DATEDIFF(YEAR,@DOB,GETDATE())
END
SELECT DBO.FN_Age('2006-8-6');
--12. Write a scalar function to check whether given number is palindrome or not. 
CREATE OR ALTER FUNCTION FN_Palindrome(@N INT)
RETURNS VARCHAR(10)
AS
BEGIN
    DECLARE @Str VARCHAR(20), @RevStr VARCHAR(20);

    SET @Str = CAST(@N AS VARCHAR(20));
    SET @RevStr = REVERSE(@Str);

    IF @Str = @RevStr
        RETURN 'Palindrome';
    ELSE
        RETURN 'Not';
END;
SELECT dbo.FN_Palindrome(121);  
--13. Write a scalar function to calculate the sum of Credits for all courses in the 'CSE' department. 
CREATE OR ALTER FUNCTION FN_CSECreditSum()
RETURNS INT
AS
BEGIN
	DECLARE @TOTAL INT;
	SELECT @TOTAL = ISNULL(SUM(CourseCredits), 0)
	FROM COURSE
	WHERE CourseDepartment = 'CSE';
	RETURN @TOTAL;
END;
GO
SELECT DBO.FN_CSECreditSum() AS TotalCSECredits;

--14. Write a table-valued function that returns all courses taught by faculty with a specific designation. 
CREATE OR ALTER FUNCTION FN_CoursesByDesignation(@Designation VARCHAR(50))
RETURNS TABLE
AS
RETURN
(
	SELECT DISTINCT C.CourseID, C.CourseName, C.CourseCredits, F.FacultyName, F.FacultyDesignation
	FROM COURSE C
	JOIN COURSE_ASSIGNMENT CA ON C.CourseID = CA.CourseID
	JOIN FACULTY F ON CA.FacultyID = F.FacultyID
	WHERE F.FacultyDesignation = @Designation
);
GO
SELECT * FROM DBO.FN_CoursesByDesignation('Professor');

--Part - C 
--15. Write a scalar function that accepts StudentID and returns their total enrolled credits (sum of credits 
--from all active enrollments). 
CREATE OR ALTER FUNCTION FN_ActiveEnrolledCredits(@StudentID INT)
RETURNS INT
AS
BEGIN
	DECLARE @TOTAL INT;
	SELECT @TOTAL = ISNULL(SUM(C.CourseCredits), 0)
	FROM ENROLLMENT E
	JOIN COURSE C ON E.CourseID = C.CourseID
	WHERE E.StudentID = @StudentID AND E.EnrollmentStatus = 'Active';
	RETURN @TOTAL;
END;
GO
SELECT DBO.FN_ActiveEnrolledCredits(1) AS ActiveCredits;

--16. Write a scalar function that accepts two dates (joining date range) and returns the count of faculty 
--who joined in that period.
CREATE OR ALTER FUNCTION FN_FacultyJoinedCount(@FromDate DATE, @ToDate DATE)
RETURNS INT
AS
BEGIN
	DECLARE @CNT INT;
	SELECT @CNT = COUNT(*)
	FROM FACULTY
	WHERE FacultyJoiningDate BETWEEN @FromDate AND @ToDate;
	RETURN @CNT;
END;
GO
SELECT DBO.FN_FacultyJoinedCount('2010-01-01', '2016-12-31') AS FacultyCount;
