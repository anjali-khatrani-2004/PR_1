# College Database Management System

A beginner-friendly MySQL project that creates and manages a college database. It includes student, course, instructor, enrollment, and department records, along with examples of CRUD operations, joins, aggregate functions, subqueries, and window functions.

## 1. Project Objectives

- Create a college database and its tables.
- Insert, view, update, and delete records.
- Retrieve related information using `INNER JOIN` and `LEFT JOIN`.
- Use aggregate functions such as `COUNT()`, `AVG()`, and `MAX()`.
- Practice filtering, grouping, subqueries, date functions, and window functions.

## 2. Database and Tables

**Database:** `collegedb`

The project creates these five tables:

| Table | Purpose |
|---|---|
| `Students` | Student details, email, birth date, and enrollment date |
| `Courses` | Course name, department, and credits |
| `Instructors` | Instructor details and department |
| `Enrollments` | Links students with the courses they enroll in |
| `Departments` | Department IDs and department names |

### Main columns

- **Students:** `StudentID` (primary key), `FirstName`, `LastName`, `Email`, `BirthDate`, `EnrollmentDate`
- **Courses:** `CourseID` (primary key), `CourseName`, `DepartmentID`, `Credits`
- **Instructors:** `InstructorID` (primary key), `FirstName`, `LastName`, `Email`, `DepartmentID`, `Salary` (added later)
- **Enrollments:** `EnrollmentID` (primary key), `StudentID`, `CourseID`, `EnrollmentDate`
- **Departments:** `DepartmentID` (primary key), `DepartmentName`

## 3. How to Run the Project

1. Open MySQL Workbench.
2. Open a new SQL query tab.
3. Copy the SQL statements from `Final Project.sql`.
4. Execute the script in order, from top to bottom.
5. Refresh the Schemas panel and select `collegedb` to view the tables.

The script begins with:

```sql
CREATE DATABASE collegedb;
USE collegedb;
```

## 4. SQL Concepts Practiced

### Database and table creation
- `CREATE DATABASE` creates the database.
- `USE` selects the database.
- `CREATE TABLE` creates the tables and defines their columns.

### Insert, read, update, and delete (CRUD)
- `INSERT INTO` adds records.
- `SELECT` displays records.
- `UPDATE` changes existing records.
- `DELETE` removes records.

The project demonstrates these operations on all five tables.

### Filtering and date functions
- `WHERE` filters records.
- `YEAR(EnrollmentDate)` extracts the year from a date.
- `DATE_SUB()` subtracts a time interval from a date.
- `CURDATE()` returns the current date.
- `CASE` assigns a status based on a condition.

### Joins
- `INNER JOIN` returns matching records from joined tables.
- `LEFT JOIN` returns all records from the left table and matching records from the right table.

Examples in the project connect students to enrollments and courses, and departments to courses and enrollments.

### Aggregate and grouping functions
- `COUNT()` counts records.
- `AVG()` calculates an average.
- `MAX()` finds the highest value.
- `GROUP BY` groups rows.
- `HAVING` filters grouped results.
- `DISTINCT` removes duplicate results.

### Subqueries and window functions
- The project uses nested subqueries with `IN`.
- `COUNT(*) OVER (ORDER BY EnrollmentID)` calculates a running total.
- `CONCAT()` combines an instructor's first and last names.

## 5. Example Reports Included

The SQL file includes queries to:

1. Find enrollments made after 2022.
2. Find courses in the Mathematics department.
3. Count students per course, showing groups with more than five students.
4. Find students enrolled in both Introduction to SQL and Data Structures.
5. Calculate the average number of course credits.
6. Find the maximum instructor salary in Computer Science.
7. Count enrolled students department-wise.
8. Display student names with their course names using `INNER JOIN` and `LEFT JOIN`.
9. Find students associated with courses having more than ten enrollments.
10. Display enrollment year, instructor full name, running enrollment total, and Senior/Junior status.

## 6. Important Notes

- Run the SQL statements in the order provided because later queries depend on tables and data created earlier.
- The sample data contains only a small number of students and enrollments. Therefore, queries using `HAVING COUNT(...) > 5` or `> 10` may return no rows. This is expected with the supplied sample data; add more records to test those conditions.
- The script inserts, updates, and then deletes some demonstration records. After those statements run, the inserted test records will no longer be present.
- The `Salary` column is added to `Instructors` using `ALTER TABLE`, and sample salaries are then updated.
- `StudentID` and `CourseID` in `Enrollments` are used to connect enrollment records to students and courses. The supplied script does not declare foreign-key constraints.

## 7. Technologies Used

- MySQL
- MySQL Workbench

## 8. Project File

`Final Project.sql` — contains the database creation, table definitions, sample data, data changes, and SQL practice queries.

---

**Project:** College Database Management System  
**Database:** `collegedb`  
**Language:** SQL (MySQL)
