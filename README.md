# 🎓 University Course Management System
### 💻 Database Management System | MySQL 8.0

<p align="center">
  <img src="https://img.shields.io/badge/Database-MySQL%208.0-blue?logo=mysql" />
  <img src="https://img.shields.io/badge/Language-SQL-orange" />
  <img src="https://img.shields.io/badge/Project-Final%20Project-success" />
  <img src="https://img.shields.io/badge/Status-Completed-brightgreen" />
</p>

---

## 📖 Project Overview

The University Course Management System is a database management project developed using MySQL 8.0.

This project manages university information, including students, instructors, departments, courses, and student enrollments.

It demonstrates essential SQL concepts such as database creation, CRUD operations, joins, aggregate functions, subqueries, date functions, string functions, and window functions.

---

## 🎯 Project Objectives

- 📚 Manage student records.
- 👨‍🏫 Maintain instructor information.
- 🏢 Organize university departments.
- 📖 Manage available courses.
- 📝 Track student enrollments.
- 📊 Generate reports using SQL queries.
- 🔗 Understand relational database concepts.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| 🐬 MySQL 8.0 | Database Management |
| 💻 SQL | Query Language |
| 🗄️ Relational Database | Data Storage |
| 📊 MySQL Workbench | Query Execution |

---

## 🗂️ Database Structure

**Database Name:** `UniversityDB`

This project contains 5 main tables:

| Table Name | Description |
|------------|-------------|
| 👨‍🎓 Students | Stores student details |
| 👨‍🏫 Instructors | Stores instructor information |
| 🏢 Departments | Stores department details |
| 📚 Courses | Stores course information |
| 📝 Enrollments | Stores enrollment records |

---

## 🔗 Table Relationships

- Students → Enrollments (One-to-Many)
- Courses → Enrollments (One-to-Many)
- Departments → Courses (One-to-Many)
- Departments → Instructors (One-to-Many)

---

## ⚙️ Features & SQL Operations

### 1️⃣ Database Creation
- Create UniversityDB database.
- Create five relational tables.
- Define Primary Keys and Foreign Keys.

### 2️⃣ CRUD Operations

- ➕ CREATE – Insert new records.
- 🔍 READ – Retrieve records.
- ✏️ UPDATE – Modify existing records.
- 🗑️ DELETE – Remove records.

### 3️⃣ SQL Concepts Covered

| No. | SQL Concept | Description |
|-----|-------------|-------------|
| 1 | SELECT | Display records |
| 2 | WHERE | Filter records |
| 3 | JOIN | Combine tables |
| 4 | GROUP BY | Group records |
| 5 | HAVING | Filter grouped results |
| 6 | COUNT() | Count students |
| 7 | AVG() | Calculate average credits |
| 8 | MAX() | Find maximum salary |
| 9 | DISTINCT | Retrieve unique records |
| 10 | LIMIT | Restrict results |
| 11 | Subquery | Nested queries |
| 12 | YEAR() | Extract enrollment year |
| 13 | CONCAT() | Combine instructor names |
| 14 | Window Function | Calculate running total |
| 15 | CASE | Classify students |

---

## 📊 Project Highlights

✨ Find students enrolled after 2022.

✨ Display Mathematics department courses.

✨ Count students enrolled in each course.

✨ Find students enrolled in both SQL and Data Structures.

✨ Find students enrolled in either course.

✨ Calculate average course credits.

✨ Find maximum instructor salary.

✨ Count students in each department.

✨ Demonstrate INNER JOIN and LEFT JOIN.

✨ Find courses having more than 10 students.

✨ Extract enrollment years.

✨ Generate instructor full names.

✨ Calculate running enrollment totals.

✨ Classify students as Senior or Junior.

---

## 🚀 How to Run the Project

1. Install MySQL 8.0 or MySQL Workbench.
2. Open MySQL Workbench.
3. Create a new SQL query tab.
4. Copy the complete SQL project code.
5. Paste the code into the SQL editor.
6. Execute the SQL script.
7. Explore the database tables and queries.

---

## 📁 Project Structure

```text
University-Course-Management-System/
│
├── README.md
│
└── SQL/
    └── UniversityDB.sql# sql-final-project
