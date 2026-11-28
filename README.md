# DBMS-II (2301CS401) — Complete Labs 01 to 15

Complete SQL Server (T-SQL) and MongoDB lab solutions for **2301CS401 — Database Management System – II**.

## Part – A: SQL Server (Labs 01–08)

| File | Topic |
| --- | --- |
| [`0-Schema.sql`](./0-Schema.sql) | Database & table DDL + seed data (`STUDENT`, `COURSE`, `FACULTY`, `ENROLLMENT`, `COURSE_ASSIGNMENT`) |
| [`2-LAB1.sql`](./2-LAB1.sql) | SQL Concepts Revision (Queries 1–25: Joins, Subqueries, Views, Aggregates) |
| [`2-LAB2.sql`](./2-LAB2.sql) | Stored Procedures (Insert, Update, Delete, Select, Aggregates) |
| [`2-LAB3.sql`](./2-LAB3.sql) | Advanced Stored Procedures (Multi-parameter filters, Joins, Teaching Load, Output params) |
| [`2-LAB4.sql`](./2-LAB4.sql) | User-Defined Functions — Scalar & Table-Valued UDFs (Queries 1–16) |
| [`2-LAB5.sql`](./2-LAB5.sql) | T-SQL Cursors (Read-only, update, conditional insert, credit totals: Queries 1–10) |
| [`2-LAB6.sql`](./2-LAB6.sql) | `AFTER` Triggers & Audit Logging (`LOG`, `LOGDETAIL`, old/new tracking: Queries 1–10) |
| [`2-LAB7.sql`](./2-LAB7.sql) | `INSTEAD OF` Triggers & Integrity Guardrails (Read-only guards, age/month/grade checks: Queries 1–10) |
| [`2-LAB8.sql`](./2-LAB8.sql) | Exception Handling (`TRY...CATCH`, `THROW`, `RAISERROR`, PK/FK violations: Queries 1–10) |
| [`ExtraQueries.sql`](./ExtraQueries.sql) | Additional Stored Procedure Practice Problems (1–11) |

## Part – B: MongoDB (Labs 09–15)

| File | Topic |
| --- | --- |
| [`2-LAB9.js`](./2-LAB9.js) | `use`, `dropDatabase`, `createCollection`, `drop`, `insertOne`, `insertMany`, `find`, `stats` |
| [`2-LAB10.js`](./2-LAB10.js) | `find`, `findOne`, `limit`, `skip`, `sort`, `$in`, `$or`, `countDocuments` |
| [`2-LAB11.js`](./2-LAB11.js) | `updateOne`, `updateMany`, `$set`, `$inc`, `$mul`, `$unset`, `$rename`, `deleteOne`/`Many`, Capped Collections |
| [`2-LAB12.js`](./2-LAB12.js) | Regular Expression (`$regex` / `/pattern/`) Queries on `Employee`, `Student`, and `Company` |
| [`2-LAB13.js`](./2-LAB13.js) | Aggregation Pipeline (`$match`, `$group`, `$sort`, `$limit`, `$project`, `$unwind`, `$add`) |
| [`2-LAB14.js`](./2-LAB14.js) | Aggregation Joins (`$lookup`), `$bucket`, Department-wise & Fee Analytics |
| [`2-LAB15.js`](./2-LAB15.js) | Indexes, Cursors, `$jsonSchema` Validation, Embedded & Multivalued Documents |
