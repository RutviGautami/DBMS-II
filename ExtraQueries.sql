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
CREATE OR ALTER PROC PR_TopNCompletedStudents
	@TopN INT
AS
BEGIN
	SELECT TOP (@TopN) S.StudentID, S.StuName, COUNT(E.CourseID) AS CompletedCourses
	FROM STUDENT S
	JOIN ENROLLMENT E ON S.StudentID = E.StudentID
	WHERE E.EnrollmentStatus = 'Completed'
	GROUP BY S.StudentID, S.StuName
	ORDER BY CompletedCourses DESC;
END;
GO

--7. Write a stored procedure that returns students with at least one Active and one
--Completed course.
CREATE OR ALTER PROC PR_ActiveAndCompletedStudents
AS
BEGIN
	SELECT S.StudentID, S.StuName
	FROM STUDENT S
	WHERE EXISTS (SELECT 1 FROM ENROLLMENT E WHERE E.StudentID = S.StudentID AND E.EnrollmentStatus = 'Active')
	  AND EXISTS (SELECT 1 FROM ENROLLMENT E WHERE E.StudentID = S.StudentID AND E.EnrollmentStatus = 'Completed');
END;
GO

--8. Write a stored procedure to return students whose age is below a given value.
CREATE OR ALTER PROC PR_StudentsBelowAge
	@MaxAge INT
AS
BEGIN
	SELECT StudentID, StuName, StuDateOfBirth,
	       DATEDIFF(YEAR, StuDateOfBirth, GETDATE()) AS Age
	FROM STUDENT
	WHERE DATEDIFF(YEAR, StuDateOfBirth, GETDATE()) < @MaxAge;
END;
GO

--9. Create a stored procedure that returns courses never enrolled by any student.
CREATE OR ALTER PROC PR_UnenrolledCourses
AS
BEGIN
	SELECT C.*
	FROM COURSE C
	LEFT JOIN ENROLLMENT E ON C.CourseID = E.CourseID
	WHERE E.CourseID IS NULL;
END;
GO

--10. Write a stored procedure to display students enrolled in the latest semester of their
--department.
CREATE OR ALTER PROC PR_StudentsInLatestDeptSemester
AS
BEGIN
	SELECT DISTINCT S.StudentID, S.StuName, S.StuDepartment, C.CourseID, C.CourseSemester
	FROM STUDENT S
	JOIN ENROLLMENT E ON S.StudentID = E.StudentID
	JOIN COURSE C ON E.CourseID = C.CourseID
	WHERE C.CourseSemester = (
		SELECT MAX(C2.CourseSemester)
		FROM COURSE C2
		WHERE C2.CourseDepartment = S.StuDepartment
	);
END;
GO

--11. Create a stored procedure to fetch department-wise highest enrollment course.
CREATE OR ALTER PROC PR_DeptHighestEnrollmentCourse
AS
BEGIN
	WITH CourseCounts AS (
		SELECT C.CourseDepartment, C.CourseID, C.CourseName, COUNT(E.EnrollmentID) AS EnrollCount,
		       RANK() OVER (PARTITION BY C.CourseDepartment ORDER BY COUNT(E.EnrollmentID) DESC) AS rnk
		FROM COURSE C
		LEFT JOIN ENROLLMENT E ON C.CourseID = E.CourseID
		GROUP BY C.CourseDepartment, C.CourseID, C.CourseName
	)
	SELECT CourseDepartment, CourseID, CourseName, EnrollCount
	FROM CourseCounts
	WHERE rnk = 1;
END;
GO