// Lab-11: update, delete, rename and capped createCollection methods

// Part – A (Use collection "Student" created with John..Olivia documents)
// 1. Update the age of John's to 31.
db.Student.updateOne({ name: "John" }, { $set: { age: 31 } });

// 2. Update the city of all students from 'New York' to 'New Jersey'.
db.Student.updateMany({ city: "New York" }, { $set: { city: "New Jersey" } });

// 3. Set isActive to false for every student older than 35.
db.Student.updateMany({ age: { $gt: 35 } }, { $set: { isActive: false } });

// 4. Increment the age of all students by 1 year.
db.Student.updateMany({}, { $inc: { age: 1 } });

// 5. Set the city of 'Eva' to 'Cambridge'.
db.Student.updateOne({ name: "Eva" }, { $set: { city: "Cambridge" } });

// 6. Update 'Sophia's isActive status to false.
db.Student.updateOne({ name: "Sophia" }, { $set: { isActive: false } });

// 7. Update the city field of student aged below 30 to 'San Diego'.
db.Student.updateMany({ age: { $lt: 30 } }, { $set: { city: "San Diego" } });

// 8. Rename the age field to years for all documents.
db.Student.updateMany({}, { $rename: { age: "years" } });

// 9. Update 'Nick' to make him active (isActive = true).
db.Student.updateOne({ name: "Nick" }, { $set: { isActive: true } });

// 10. Update all documents to add a new field country with the value 'USA'.
db.Student.updateMany({}, { $set: { country: "USA" } });

// 11. Update 'David's city to 'Orlando'.
db.Student.updateOne({ name: "David" }, { $set: { city: "Orlando" } });

// 12. Multiply the age (years) of all students by 2.
db.Student.updateMany({}, { $mul: { years: 2 } });

// 13. Unset (remove) the city field for 'Tom'.
db.Student.updateOne({ name: "Tom" }, { $unset: { city: "" } });

// 14. Add a new field premiumUser and make it true for users older than 30.
db.Student.updateMany({ years: { $gt: 30 } }, { $set: { premiumUser: true } });

// 15. Set isActive to true for 'Jane'.
db.Student.updateOne({ name: "Jane" }, { $set: { isActive: true } });

// 16. Update isActive field of 'Lucy' to false.
db.Student.updateOne({ name: "Lucy" }, { $set: { isActive: false } });

// 17. Delete a document of 'Nick' from the collection.
db.Student.deleteOne({ name: "Nick" });

// 18. Delete all students who are inactive (isActive = false).
db.Student.deleteMany({ isActive: false });

// 19. Delete all students who live in 'New York'.
db.Student.deleteMany({ city: "New York" });

// 20. Delete all the students aged above 35.
db.Student.deleteMany({ years: { $gt: 35 } });

// 21. Delete a student named 'Olivia' from the student collection.
db.Student.deleteOne({ name: "Olivia" });

// 22. Delete all the students whose age is below 25.
db.Student.deleteMany({ years: { $lt: 25 } });

// 23. Delete the first student whose isActive field is true.
db.Student.deleteOne({ isActive: true });

// 24. Delete all students from 'Los Angeles'.
db.Student.deleteMany({ city: "Los Angeles" });

// 25. Delete all students who have city field missing.
db.Student.deleteMany({ city: { $exists: false } });

// 26. Rename 'city' field to 'location' for all documents.
db.Student.updateMany({}, { $rename: { city: "location" } });

// 27. Rename the name field to FullName for 'John'.
db.Student.updateOne({ name: "John" }, { $rename: { name: "FullName" } });

// 28. Rename the isActive field to status for all documents.
db.Student.updateMany({}, { $rename: { isActive: "status" } });

// 29. Rename age (years) to yearsOld for everyone from 'San Francisco' student only.
db.Student.updateMany({ location: "San Francisco" }, { $rename: { years: "yearsOld" } });

// 30. Create a Capped Collection named "Employee" which allows maximum 3 documents.
db.createCollection("Employee", { capped: true, size: 4096, max: 3 });
db.Employee.insertMany([
  { Ecode: 1, Ename: "John" },
  { Ecode: 2, Ename: "Jane", age: 25, city: "Los Angeles" },
  { Ecode: 3, Ename: "Tom", age: 35 },
  { Ecode: 4, Ename: "Lucy", age: 28, city: "San Francisco", isActive: true },
  { Ename: "Dino" }
]);
db.Employee.countDocuments();
db.Employee.find();

// Part – B: Create collection "Student_data" and insert 10 documents
db.Student_data.insertMany([
  { ROLLNO: 101, SNAME: "Vina", DEPARTMENT: "CE", FEES: 15000, SEM: 3, GENDER: "Female", CITY: "Rajkot" },
  { ROLLNO: 102, SNAME: "Krisha", DEPARTMENT: "EC", FEES: 8000, SEM: 5, GENDER: "Female", CITY: "Ahmedabad" },
  { ROLLNO: 103, SNAME: "Priti", DEPARTMENT: "Civil", FEES: 12000, SEM: 7, GENDER: "Female", CITY: "Baroda" },
  { ROLLNO: 104, SNAME: "Mitul", DEPARTMENT: "CE", FEES: 15000, SEM: 3, GENDER: "Male", CITY: "Rajkot" },
  { ROLLNO: 105, SNAME: "Keshav", DEPARTMENT: "CE", FEES: 15000, SEM: 3, GENDER: "Male", CITY: "Jamnagar" },
  { ROLLNO: 106, SNAME: "Zarna", DEPARTMENT: "Civil", FEES: 12000, SEM: 5, GENDER: "Female", CITY: "Ahmedabad" },
  { ROLLNO: 107, SNAME: "Nima", DEPARTMENT: "EE", FEES: 9000, SEM: 5, GENDER: "Female", CITY: "Rajkot" },
  { ROLLNO: 108, SNAME: "Dhruv", DEPARTMENT: "Mechanical", FEES: 10000, SEM: 5, GENDER: "Male", CITY: "Rajkot" },
  { ROLLNO: 109, SNAME: "Krish", DEPARTMENT: "Mechanical", FEES: 10000, SEM: 7, GENDER: "Male", CITY: "Baroda" },
  { ROLLNO: 110, SNAME: "Zeel", DEPARTMENT: "EE", FEES: 9000, SEM: 3, GENDER: "Female", CITY: "Jamnagar" }
]);

// 1. Display Female students and belong to Rajkot city.
db.Student_data.find({ GENDER: "Female", CITY: "Rajkot" });

// 2. Display students not studying in 3rd sem.
db.Student_data.find({ SEM: { $ne: 3 } });

// 3. Display students whose city is Jamnagar or Baroda. (use: $in)
db.Student_data.find({ CITY: { $in: ["Jamnagar", "Baroda"] } });

// 4. Display first 2 students names who live in Baroda.
db.Student_data.find({ CITY: "Baroda" }, { _id: 0, SNAME: 1 }).limit(2);

// 5. Display Male students studying in 3rd sem.
db.Student_data.find({ GENDER: "Male", SEM: 3 });

// 6. Display sname, city and fees where rollno < 105.
db.Student_data.find({ ROLLNO: { $lt: 105 } }, { _id: 0, SNAME: 1, CITY: 1, FEES: 1 });

// 7. Update City of students from 'Jamnagar' and Department 'CE' to 'Surat'.
db.Student_data.updateMany({ CITY: "Jamnagar", DEPARTMENT: "CE" }, { $set: { CITY: "Surat" } });

// 8. Increase Fees by 500 where Gender is not 'Female'. (Use: $ne)
db.Student_data.updateMany({ GENDER: { $ne: "Female" } }, { $inc: { FEES: 500 } });

// 9. Set Department of students from 'EE' and Sem 3 to 'Electrical'.
db.Student_data.updateMany({ DEPARTMENT: "EE", SEM: 3 }, { $set: { DEPARTMENT: "Electrical" } });

// 10. Update Fees of male students from 'Rajkot' to 15000.
db.Student_data.updateMany({ CITY: "Rajkot", GENDER: "Male" }, { $set: { FEES: 15000 } });

// 11. Change City to 'Vadodara' for Sem 5 and fees < 10000.
db.Student_data.updateMany({ SEM: 5, FEES: { $lt: 10000 } }, { $set: { CITY: "Vadodara" } });

// 12. Delete all students where City is 'Ahmedabad' or GENDER is 'Male'.
db.Student_data.deleteMany({ $or: [{ CITY: "Ahmedabad" }, { GENDER: "Male" }] });

// 13. Delete students whose Rollno is not in [101, 105, 110].
db.Student_data.deleteMany({ ROLLNO: { $nin: [101, 105, 110] } });

// 14. Delete students from 'Civil' department in Sem 5 or Sem 7.
db.Student_data.deleteMany({ DEPARTMENT: "Civil", SEM: { $in: [5, 7] } });

// 15. Delete students not from 'Rajkot', 'Baroda', or 'Jamnagar'.
db.Student_data.deleteMany({ CITY: { $nin: ["Rajkot", "Baroda", "Jamnagar"] } });

// 16. Delete students whose Rollno is between 105 and 108.
db.Student_data.deleteMany({ ROLLNO: { $gte: 105, $lte: 108 } });

// 17. Rename City field to LOCATION for all students.
db.Student_data.updateMany({}, { $rename: { CITY: "LOCATION" } });

// 18. Rename Department to Branch where Fees < 10000.
db.Student_data.updateMany({ FEES: { $lt: 10000 } }, { $rename: { DEPARTMENT: "Branch" } });

// 19. Rename Sname to Fullname for Rollno in [106, 107, 108].
db.Student_data.updateMany({ ROLLNO: { $in: [106, 107, 108] } }, { $rename: { SNAME: "Fullname" } });

// 20. Rename Fees to Tuition_Fees for Fees > 9000.
db.Student_data.updateMany({ FEES: { $gt: 9000 } }, { $rename: { FEES: "Tuition_Fees" } });

// 21. Rename Department to Major where Fees < 15000 and Gender is 'Female'.
db.Student_data.updateMany({ FEES: { $lt: 15000 }, GENDER: "Female" }, { $rename: { DEPARTMENT: "Major" } });

// 22. Rename City to Hometown where SEM is 3 and Department is not 'Mechanical'.
db.Student_data.updateMany({ SEM: 3, DEPARTMENT: { $ne: "Mechanical" } }, { $rename: { CITY: "Hometown" } });

// Part – C
// 1. Create a capped collection named "logs" (max 100 KB, max 10 documents).
db.createCollection("logs", { capped: true, size: 102400, max: 10 });

// 2. Insert 12 log entries using insertMany().
db.logs.insertMany([
  { message: "System started", level: "info", timestamp: new Date() },
  { message: "Disk space low", level: "warning", timestamp: new Date() },
  { message: "User login", level: "info", timestamp: new Date() },
  { message: "System reboot", level: "info", timestamp: new Date() },
  { message: "Error in module", level: "error", timestamp: new Date() },
  { message: "Memory usage high", level: "warning", timestamp: new Date() },
  { message: "User logout", level: "info", timestamp: new Date() },
  { message: "File uploaded", level: "info", timestamp: new Date() },
  { message: "Network error", level: "error", timestamp: new Date() },
  { message: "Backup completed", level: "info", timestamp: new Date() },
  { message: "Database error", level: "error", timestamp: new Date() },
  { message: "Service started", level: "info", timestamp: new Date() }
]);

// 3. Perform find method on "logs" to verify only the last 10 documents are retained.
db.logs.find();

// 4. Insert 5 more documents and check if the oldest ones are automatically removed.
db.logs.insertMany([
  { message: "New log entry 1", level: "info", timestamp: new Date() },
  { message: "New log entry 2", level: "info", timestamp: new Date() },
  { message: "New log entry 3", level: "info", timestamp: new Date() },
  { message: "New log entry 4", level: "warning", timestamp: new Date() },
  { message: "New log entry 5", level: "error", timestamp: new Date() }
]);
db.logs.find();
