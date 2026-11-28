// Lab-14: Aggregate method ($lookup joins, grouping, bucketing)

// Part – A: Setup collections Student, Department, Fees
db.Student.insertMany([
  { _id: 1, name: "Amit", dept_id: 101, marks: 82 },
  { _id: 2, name: "Rina", dept_id: 102, marks: 91 },
  { _id: 3, name: "Karan", dept_id: 101, marks: 76 },
  { _id: 4, name: "Meera", dept_id: 103, marks: 88 },
  { _id: 5, name: "Iqbal", dept_id: 102, marks: 67 }
]);

db.Department.insertMany([
  { _id: 101, dept_name: "Computer Science" },
  { _id: 102, dept_name: "Electronics" },
  { _id: 103, dept_name: "Mechanical" }
]);

db.Fees.insertMany([
  { _id: 1, student_id: 1, amount: 25000, status: "Paid" },
  { _id: 2, student_id: 2, amount: 30000, status: "Unpaid" },
  { _id: 3, student_id: 3, amount: 25000, status: "Paid" },
  { _id: 4, student_id: 4, amount: 35000, status: "Paid" }
]);

// 1. Fetches each student and attaches matching department details using $lookup.
db.Student.aggregate([
  {
    $lookup: {
      from: "Department",
      localField: "dept_id",
      foreignField: "_id",
      as: "department"
    }
  }
]);

// 2. Joins students with departments and displays only student's name and department name.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $project: { _id: 0, name: 1, department_name: "$dept.dept_name" } }
]);

// 3. Retrieves every student along with their corresponding fee information.
db.Student.aggregate([
  { $lookup: { from: "Fees", localField: "_id", foreignField: "student_id", as: "fee_info" } }
]);

// 4. Finds students whose fee status is marked as "Unpaid".
db.Student.aggregate([
  { $lookup: { from: "Fees", localField: "_id", foreignField: "student_id", as: "fee" } },
  { $unwind: "$fee" },
  { $match: { "fee.status": "Unpaid" } }
]);

// 5. Fetches students with both department details and fee records in a single pipeline.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "department" } },
  { $lookup: { from: "Fees", localField: "_id", foreignField: "student_id", as: "fees" } }
]);

// 6. Returns only those students for whom no matching department exists.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $match: { dept: { $size: 0 } } }
]);

// 7. Selects students whose department name is "Computer Science" using join + match.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $match: { "dept.dept_name": "Computer Science" } }
]);

// 8. Performs a join with departments and sorts all students by marks descending.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $sort: { marks: -1 } }
]);

// 9. Counts how many students belong to each department after joining.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $group: { _id: "$dept.dept_name", studentCount: { $sum: 1 } } }
]);

// 10. Joins with departments and filters students whose marks are greater than 80.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $match: { marks: { $gt: 80 } } }
]);

// 11. Finds maximum marks obtained within each department using join + group.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $group: { _id: "$dept.dept_name", maxMarks: { $max: "$marks" } } }
]);

// 12. Returns students whose fee status is "Paid" using a join on Fees.
db.Student.aggregate([
  { $lookup: { from: "Fees", localField: "_id", foreignField: "student_id", as: "fee" } },
  { $unwind: "$fee" },
  { $match: { "fee.status": "Paid" } }
]);

// 13. Joins students with fee records and calculates total fee amount per student.
db.Student.aggregate([
  { $lookup: { from: "Fees", localField: "_id", foreignField: "student_id", as: "fee" } },
  { $unwind: { path: "$fee", preserveNullAndEmptyArrays: true } },
  { $group: { _id: "$_id", name: { $first: "$name" }, totalFee: { $sum: { $ifNull: ["$fee.amount", 0] } } } }
]);

// 14. Fetches each department along with all students enrolled in that department.
db.Department.aggregate([
  { $lookup: { from: "Student", localField: "_id", foreignField: "dept_id", as: "students" } }
]);

// 15. Returns only those departments which do not have any students mapped to them.
db.Department.aggregate([
  { $lookup: { from: "Student", localField: "_id", foreignField: "dept_id", as: "students" } },
  { $match: { students: { $size: 0 } } }
]);

// Part – B
// 1. Returns the maximum marks scored by any student.
db.Student.aggregate([{ $group: { _id: null, maxMarks: { $max: "$marks" } } }]);

// 2. Calculates average marks of students separately for each department.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $group: { _id: "$dept.dept_name", avgMarks: { $avg: "$marks" } } }
]);

// 3. Computes sum of all fee amounts paid by students.
db.Fees.aggregate([
  { $match: { status: "Paid" } },
  { $group: { _id: null, totalPaid: { $sum: "$amount" } } }
]);

// 4. Counts how many students have scored marks >= 80.
db.Student.aggregate([
  { $match: { marks: { $gte: 80 } } },
  { $count: "highScorers" }
]);

// 5. Finds the lowest marks within each department.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $group: { _id: "$dept.dept_name", minMarks: { $min: "$marks" } } }
]);

// Part – C
// 1. Arranges all student records in descending order of marks.
db.Student.aggregate([{ $sort: { marks: -1 } }]);

// 2. Divides students into buckets based on marks: 0-60, 60-80, 80-100.
db.Student.aggregate([
  {
    $bucket: {
      groupBy: "$marks",
      boundaries: [0, 60, 80, 101],
      default: "Other",
      output: {
        count: { $sum: 1 },
        students: { $push: { name: "$name", marks: "$marks" } }
      }
    }
  }
]);

// 3. Calculates total (sum) of marks obtained by students in each department.
db.Student.aggregate([
  { $lookup: { from: "Department", localField: "dept_id", foreignField: "_id", as: "dept" } },
  { $unwind: "$dept" },
  { $group: { _id: "$dept.dept_name", totalMarks: { $sum: "$marks" } } }
]);

// 4. Finds the average amount of fee recorded in the fees collection.
db.Fees.aggregate([{ $group: { _id: null, avgFee: { $avg: "$amount" } } }]);

// 5. Compares each student's marks with the average marks of their department.
db.Student.aggregate([
  {
    $lookup: {
      from: "Student",
      localField: "dept_id",
      foreignField: "dept_id",
      as: "peers"
    }
  },
  {
    $project: {
      name: 1,
      dept_id: 1,
      marks: 1,
      deptAvgMarks: { $avg: "$peers.marks" },
      diffFromDeptAvg: { $subtract: ["$marks", { $avg: "$peers.marks" }] }
    }
  }
]);
