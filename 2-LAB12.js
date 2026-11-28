// Lab-12: Regex method queries

// Part – A: Create "Employee" collection and insert 10 documents
db.Employee.insertMany([
  { EID: 1, ENAME: "Nick", GENDER: "Male", JOININGDATE: "01-JAN-13", SALARY: 4000, CITY: "London" },
  { EID: 2, ENAME: "Julian", GENDER: "Female", JOININGDATE: "01-OCT-14", SALARY: 3000, CITY: "New York" },
  { EID: 3, ENAME: "Roy", GENDER: "Male", JOININGDATE: "01-JUN-16", SALARY: 3500, CITY: "London" },
  { EID: 4, ENAME: "Tom", GENDER: "Male", JOININGDATE: null, SALARY: 4500, CITY: "London" },
  { EID: 5, ENAME: "Jerry", GENDER: "Male", JOININGDATE: "01-FEB-13", SALARY: 2800, CITY: "Sydney" },
  { EID: 6, ENAME: "Philip", GENDER: "Male", JOININGDATE: "01-JAN-15", SALARY: 7000, CITY: "New York" },
  { EID: 7, ENAME: "Sara", GENDER: "Female", JOININGDATE: "01-AUG-17", SALARY: 4800, CITY: "Sydney" },
  { EID: 8, ENAME: "Emily", GENDER: "Female", JOININGDATE: "01-JAN-15", SALARY: 5500, CITY: "New York" },
  { EID: 9, ENAME: "Michael", GENDER: "Male", JOININGDATE: null, SALARY: 6500, CITY: "London" },
  { EID: 10, ENAME: "John", GENDER: "Male", JOININGDATE: "01-JAN-15", SALARY: 8800, CITY: "London" }
]);

// 1. Find employees whose name starts with E.
db.Employee.find({ ENAME: /^E/ });

// 2. Find employees whose name ends with n.
db.Employee.find({ ENAME: /n$/ });

// 3. Find employees whose name starts with S or M.
db.Employee.find({ ENAME: /^[SM]/ });

// 4. Find employees where city starts with A to M.
db.Employee.find({ CITY: /^[A-M]/ });

// 5. Find employees where city name ends in 'ney'.
db.Employee.find({ CITY: /ney$/ });

// 6. Display employee info whose name contains n (uppercase N or lowercase n).
db.Employee.find({ ENAME: /n/i });

// 7. Display employee info whose name starts with E and has 5 characters.
db.Employee.find({ ENAME: /^E.{4}$/ });

// 8. Display employee whose name starts with S and ends in a.
db.Employee.find({ ENAME: /^S.*a$/ });

// 9. Display EID, ENAME, CITY and SALARY whose name starts with 'Phi'.
db.Employee.find({ ENAME: /^Phi/ }, { _id: 0, EID: 1, ENAME: 1, CITY: 1, SALARY: 1 });

// 10. Display ENAME, JOININGDATE and CITY whose city contains 'dne'.
db.Employee.find({ CITY: /dne/ }, { _id: 0, ENAME: 1, JOININGDATE: 1, CITY: 1 });

// 11. Display ENAME, JOININGDATE and CITY who do not belong to London or Sydney.
db.Employee.find({ CITY: { $not: /^(London|Sydney)$/ } }, { _id: 0, ENAME: 1, JOININGDATE: 1, CITY: 1 });

// 12. Find employees whose names start with 'J'.
db.Employee.find({ ENAME: /^J/ });

// 13. Find employees whose names end with 'y'.
db.Employee.find({ ENAME: /y$/ });

// 14. Find employees whose names contain the letter 'a'.
db.Employee.find({ ENAME: /a/ });

// 15. Find employees whose names contain either 'a' or 'e'.
db.Employee.find({ ENAME: /[ae]/ });

// 16. Find employees whose names start with 'J' and end with 'n'.
db.Employee.find({ ENAME: /^J.*n$/ });

// 17. Find employees whose CITY starts with 'New'.
db.Employee.find({ CITY: /^New/ });

// 18. Find employees whose CITY does not start with 'L'.
db.Employee.find({ CITY: { $not: /^L/ } });

// 19. Find employees whose CITY contains the word 'York'.
db.Employee.find({ CITY: /York/ });

// 20. Find employees whose names have two consecutive vowels.
db.Employee.find({ ENAME: /[aeiou]{2}/i });

// 21. Find employees whose names have three or more letters.
db.Employee.find({ ENAME: /^.{3,}$/ });

// 22. Find employees whose names have exactly 4 letters.
db.Employee.find({ ENAME: /^.{4}$/ });

// 23. Find employees whose names start with either 'S' or 'M'.
db.Employee.find({ ENAME: /^[SM]/ });

// 24. Find employees whose names contain 'il' anywhere.
db.Employee.find({ ENAME: /il/ });

// 25. Find employees whose names do not contain 'a'.
db.Employee.find({ ENAME: { $not: /a/i } });

// 26. Find employees whose names contain any digit.
db.Employee.find({ ENAME: /\d/ });

// 27. Find employees whose names contain exactly one vowel.
db.Employee.find({ ENAME: /^[^aeiou]*[aeiou][^aeiou]*$/i });

// 28. Find employees whose names start with any uppercase letter followed by any lowercase letter.
db.Employee.find({ ENAME: /^[A-Z][a-z]/ });

// Part – B: Create "Student" collection and insert 10 documents
db.Student.insertMany([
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

// 1. Display documents where sname starts with K.
db.Student.find({ SNAME: /^K/ });

// 2. Display documents where sname starts with Z or D.
db.Student.find({ SNAME: /^[ZD]/ });

// 3. Display documents where city starts with A to R.
db.Student.find({ CITY: /^[A-R]/ });

// 4. Display students' info whose name starts with P and ends with i.
db.Student.find({ SNAME: /^P.*i$/ });

// 5. Display students' info whose department name starts with 'C'.
db.Student.find({ DEPARTMENT: /^C/ });

// 6. Display name, sem, fees, and department whose city contains 'med'.
db.Student.find({ CITY: /med/ }, { _id: 0, SNAME: 1, SEM: 1, FEES: 1, DEPARTMENT: 1 });

// 7. Display name, sem, fees, and department who do not belong to Rajkot or Baroda.
db.Student.find({ CITY: { $not: /^(Rajkot|Baroda)$/ } }, { _id: 0, SNAME: 1, SEM: 1, FEES: 1, DEPARTMENT: 1 });

// 8. Find students whose names start with 'K' and are followed by any character.
db.Student.find({ SNAME: /^K./ });

// 9. Find students whose names end with 'a'.
db.Student.find({ SNAME: /a$/ });

// 10. Find students whose names contain 'ri' (case-insensitive).
db.Student.find({ SNAME: /ri/i });

// 11. Find students whose names start with a vowel (A, E, I, O, U).
db.Student.find({ SNAME: /^[AEIOU]/i });

// 12. Find students whose CITY ends with 'pur' or 'bad'.
db.Student.find({ CITY: /(pur|bad)$/ });

// 13. Find students whose FEES starts with '1'.
db.Student.find({ $expr: { $regexMatch: { input: { $toString: "$FEES" }, regex: /^1/ } } });

// 14. Find students whose SNAME starts with 'K' or 'V'.
db.Student.find({ SNAME: /^[KV]/ });

// 15. Find students whose CITY contains exactly five characters.
db.Student.find({ CITY: /^.{5}$/ });

// 16. Find students whose names do not contain the letter 'e'.
db.Student.find({ SNAME: { $not: /e/i } });

// 17. Find students whose CITY starts with 'Ra' and ends with 'ot'.
db.Student.find({ CITY: /^Ra.*ot$/ });

// 18. Find students whose names contain exactly one vowel.
db.Student.find({ SNAME: /^[^aeiou]*[aeiou][^aeiou]*$/i });

// 19. Find students whose names start and end with the same letter.
db.Student.find({ SNAME: /^([a-z]).*\1$/i });

// 20. Find students whose DEPARTMENT starts with either 'C' or 'E'.
db.Student.find({ DEPARTMENT: /^[CE]/ });

// 21. Find students whose SNAME has exactly 5 characters.
db.Student.find({ SNAME: /^.{5}$/ });

// 22. Find students whose GENDER is Female and CITY starts with 'A'.
db.Student.find({ GENDER: "Female", CITY: /^A/ });

// Part – C: Create "Company" collection and insert 10 documents
db.Company.insertMany([
  { CID: 1, CNAME: "TechNova", EMAIL: "info@technova.com", INDUSTRY: "IT", CITY: "Bangalore", EMPLOYEES: 250 },
  { CID: 2, CNAME: "GreenWorld", EMAIL: "support@greenw.com", INDUSTRY: "Agriculture", CITY: "Ahmedabad", EMPLOYEES: 120 },
  { CID: 3, CNAME: "SkyHigh Ltd", EMAIL: "contact@skyhigh.in", INDUSTRY: "Aviation", CITY: "Mmumbai", EMPLOYEES: 300 },
  { CID: 4, CNAME: "UrbanBuild", EMAIL: "info@urbanbuild.org", INDUSTRY: "Construction", CITY: "Surat", EMPLOYEES: 180 },
  { CID: 5, CNAME: "MediCore", EMAIL: "hello@medicore.net", INDUSTRY: "Healthcare", CITY: "Pune", EMPLOYEES: 90 },
  { CID: 6, CNAME: "FinEdge", EMAIL: "info@finedge.co", INDUSTRY: "Finance", CITY: "Kolkata", EMPLOYEES: 200 },
  { CID: 7, CNAME: "AutoSphere", EMAIL: "sales@autos.com", INDUSTRY: "Automotive", CITY: "Chennai", EMPLOYEES: 400 },
  { CID: 8, CNAME: "EduQuest", EMAIL: "info@eduquest.edu", INDUSTRY: "Education", CITY: "Rajkot", EMPLOYEES: 75 },
  { CID: 9, CNAME: "FoodiesHub", EMAIL: "contact@foodies.org", INDUSTRY: "Food", CITY: "Baroda", EMPLOYEES: 60 },
  { CID: 10, CNAME: "BioPure", EMAIL: "info@biopure.bio", INDUSTRY: "Pharma", CITY: "Hyderabad", EMPLOYEES: 150 }
]);

// 1. Find companies whose name starts with 'B' or 'F'.
db.Company.find({ CNAME: /^[BF]/ });

// 2. Find companies located in cities ending with 'pur'.
db.Company.find({ CITY: /pur$/ });

// 3. Find companies whose name contains "Core" / companies with email starting with "info".
db.Company.find({ CNAME: /Core/ });
db.Company.find({ EMAIL: /^info/ });

// 4. Find companies whose INDUSTRY starts with a capital letter followed by 4 lowercase letters.
db.Company.find({ INDUSTRY: /^[A-Z][a-z]{4}/ });

// 5. Find companies whose CNAME ends with a capital letter.
db.Company.find({ CNAME: /[A-Z]$/ });

// 6. Find companies whose CITY starts with any letter from A to K.
db.Company.find({ CITY: /^[A-K]/ });

// 7. Find companies whose INDUSTRY name has more than 8 letters.
db.Company.find({ INDUSTRY: /^.{9,}$/ });

// 8. Find companies whose EMAIL has a number in it.
db.Company.find({ EMAIL: /\d/ });

// 9. Find companies whose name starts and ends with vowels.
db.Company.find({ CNAME: /^[aeiou].*[aeiou]$/i });

// 10. Find companies with CITY names that contain the same letter twice in a row.
db.Company.find({ CITY: /([a-z])\1/i });

// 11. Find companies whose email starts with any two letters followed by digits.
db.Company.find({ EMAIL: /^[a-z]{2}\d/i });

// 12. Find companies whose EMAIL includes an underscore _.
db.Company.find({ EMAIL: /_/ });

// 13. Find companies whose EMAIL domain (after @) starts with 'g' or 'h'.
db.Company.find({ EMAIL: /@[gh]/i });

// 14. Find companies whose CNAME contains a repeating pattern like "ana", "ele", etc.
db.Company.find({ CNAME: /([a-z])[a-z]\1/i });

// 15. Find companies whose CNAME contains at least 3 vowels.
db.Company.find({ CNAME: /(.*[aeiou]){3}/i });

// 16. Find companies whose EMAIL domain ends with '.com' and starts with 'out'.
db.Company.find({ EMAIL: /@out.*\.com$/i });

// 17. Find companies whose INDUSTRY does not contain any vowels.
db.Company.find({ INDUSTRY: /^[^aeiou]+$/i });

// 18. Find companies whose CNAME contains two or more consecutive consonants.
db.Company.find({ CNAME: /[bcdfghjklmnpqrstvwxyz]{2,}/i });

// 19. Find companies whose CNAME has alternating vowels and consonants (at least 4 characters).
db.Company.find({
  CNAME: /^(([aeiou][bcdfghjklmnpqrstvwxyz]){2,}[aeiou]?|([bcdfghjklmnpqrstvwxyz][aeiou]){2,}[bcdfghjklmnpqrstvwxyz]?)$/i
});

// 23. Find companies where CITY starts with two same letters.
db.Company.find({ CITY: /^([a-z])\1/i });
