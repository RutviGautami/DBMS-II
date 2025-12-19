--1. Write a stored procedure to return course-wise student count for a specific semester.


--CREATE OR ALTER PROC PR_CStuCount
--AS
--BEGIN
--	SELECT COUNT(StudentID),CourseID
--	FROM ENROLLMENT
--	GROUP BY CourseID;
--END;

--2. Create a stored procedure that returns all students who have completed 2 or more
--than 2 courses.
CREATE OR ALTER PROC PR_MoreThanCount
AS
BEGIN
	SELECT COUNT(CourseID),StudentID
	FROM ENROLLMENT
	GROUP BY StudentID
	HAVING COUNT(CourseID)>=2;
END;

--3. Create a stored procedure to list students without any active enrollment.
CREATE OR ALTER PROC PR_UnActiveStu
AS
BEGIN
	SELECT StudentID,EnrollmentStatus
	FROM ENROLLMENT
	WHERE NOT EnrollmentStatus = 'Active';
END;

--4. Write a stored procedure to list faculty who teach more than one course in the same
--year.
CREATE OR ALTER PROC PR_SameYearFac
AS
BEGIN
	SELECT FacultyID
	FROM COURSE_ASSIGNMENT
	GROUP BY YEAR,FacultyID
	HAVING COUNT(CourseID) > 1
END;

--5. Create a stored procedure to find faculty who are not assigned any course in a given
--year.
CREATE OR ALTER PROC PR_NotAssInYear
@YEAR INT
AS
BEGIN
	SELECT DISTINCT FacultyID
	FROM COURSE_ASSIGNMENT
	WHERE NOT YEAR = @YEAR;
END;

--6. Write a stored procedure to fetch top N students based on number of completed
--courses.   
--7. Write a stored procedure that returns students with at least one Active and one
--Completed course.
--8. Write a stored procedure to return students whose age is below a given value.
--9. Create a stored procedure that returns courses never enrolled by any student.
--10. Write a stored procedure to display students enrolled in the latest semester of their
--department.
--11. Create a stored procedure to fetch department-wise highest enrollment course.