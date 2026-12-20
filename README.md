# 🎓 University Course Management System

![MySQL](https://img.shields.io/badge/Database-MySQL%208%2B-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Tables](https://img.shields.io/badge/Tables-5-blue)
![Queries](https://img.shields.io/badge/Queries-16-success)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

A complete relational database project for managing a university's **students, courses, instructors, enrollments and departments**. It demonstrates a wide range of SQL concepts: CRUD operations, joins, aggregations, subqueries, string and date functions, window functions and `CASE` expressions.

---

## 📑 Table of Contents

- [Objective](#-objective)
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Database Design (ER Diagram)](#-database-design-er-diagram)
- [Project Workflow](#-project-workflow)
- [Table Structure](#-table-structure)
- [Queries Implemented](#-queries-implemented)
- [Getting Started](#-getting-started)
- [Sample Results](#-sample-results)
- [Key Learnings](#-key-learnings)
- [Author](#-author)

---

## 🎯 Objective

To design and implement a functional database system for a university and apply SQL concepts through real-world queries, covering:

- Database design with primary and foreign keys
- Data insertion and schema modification (`ALTER TABLE`)
- Filtering, sorting, grouping and aggregation
- Inner and left joins
- Subqueries
- String and date manipulation
- Window functions and `CASE` expressions

---

## ✨ Features

- 5 normalized tables connected through foreign keys
- Sample dataset: 15 departments, 15 students, 15 courses, 15 instructors and 19 enrollments
- Full **CRUD** operations on every table
- Schema evolution using `ALTER TABLE` (adding the `Salary` column)
- 16 queries, from basic filters to window functions
- Single script that runs from top to bottom

---

## 🛠 Tech Stack

| Component | Technology |
|-----------|------------|
| Database  | MySQL 8.0+ |
| Language  | SQL        |
| Tools     | MySQL Workbench / any MySQL client |

> MySQL 8.0 or higher is required for window functions (`OVER`).

---

## 🗂 Database Design (ER Diagram)

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES      : offers
    DEPARTMENTS ||--o{ INSTRUCTORS  : employs
    STUDENTS    ||--o{ ENROLLMENTS  : makes
    COURSES     ||--o{ ENROLLMENTS  : has

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName
    }
    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        date BirthDate
        date EnrollmentDate
    }
    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        int DepartmentID FK
        decimal Salary
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

---

## 🔄 Project Workflow

```mermaid
flowchart TD
    A([Start]) --> B[Create Database<br/>universitydb]
    B --> C[Create Tables<br/>Departments, Students, Courses,<br/>Instructors, Enrollments]
    C --> D[Insert Sample Data<br/>15 / 15 / 15 / 15 / 19 rows]
    D --> E[ALTER TABLE Instructors<br/>ADD Salary column]
    E --> F[Update Instructor Salaries]
    F --> G{Run Queries}

    G --> H[Filtering<br/>Q2, Q3]
    G --> I[Aggregation<br/>Q4, Q7, Q8, Q9]
    G --> J[Set Logic<br/>Q5, Q6]
    G --> K[Joins<br/>Q10, Q11]
    G --> L[Subquery<br/>Q12]
    G --> M[String and Date Functions<br/>Q13, Q14]
    G --> N[Window Function and CASE<br/>Q15, Q16]

    H --> O
    I --> O
    J --> O
    K --> O
    L --> O
    M --> O
    N --> O

    O[CRUD Operations<br/>UPDATE and DELETE on all tables] --> P[Verify with SELECT]
    P --> Q([End])
```

---

## 📋 Table Structure

| # | Table | Description | Key Columns |
|---|-------|-------------|-------------|
| 1 | **Departments** | Academic departments | `DepartmentID` (PK), `DepartmentName` |
| 2 | **Students** | Student information | `StudentID` (PK), `Email` (Unique), `BirthDate`, `EnrollmentDate` |
| 3 | **Courses** | Courses offered | `CourseID` (PK), `DepartmentID` (FK), `Credits` |
| 4 | **Instructors** | Faculty information | `InstructorID` (PK), `DepartmentID` (FK), `Salary` |
| 5 | **Enrollments** | Student to course mapping | `EnrollmentID` (PK), `StudentID` (FK), `CourseID` (FK) |

---

## 🔍 Queries Implemented

| # | Task | Concept Used |
|---|------|--------------|
| 1 | CRUD operations on all tables | `INSERT`, `SELECT`, `UPDATE`, `DELETE`, `ALTER` |
| 2 | Students enrolled after 2022 | `WHERE`, `YEAR()` |
| 3 | Mathematics department courses (limit 5) | `INNER JOIN`, `LIMIT` |
| 4 | Courses with more than 5 students | `GROUP BY`, `HAVING` |
| 5 | Students enrolled in **both** SQL and Data Structures | `IN`, `COUNT(DISTINCT)` |
| 6 | Students enrolled in **either** course | `DISTINCT`, `IN` |
| 7 | Average credits of all courses | `AVG()` |
| 8 | Maximum salary in Computer Science | `MAX()`, `JOIN` |
| 9 | Students per department | `COUNT(DISTINCT)`, multi-table `JOIN` |
| 10 | Students and their courses | `INNER JOIN` |
| 11 | All students and their courses, if any | `LEFT JOIN` |
| 12 | Students in courses with more than 10 students | Subquery |
| 13 | Extract year from enrollment date | `YEAR()` |
| 14 | Instructor full name | `CONCAT()` |
| 15 | Running total of enrollments | Window function `COUNT() OVER` |
| 16 | Label students as Senior or Junior | `CASE`, `DATE_SUB()` |

---

## 🚀 Getting Started

### Prerequisites

- MySQL Server 8.0 or higher
- MySQL Workbench, DBeaver or the MySQL command line

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/codewithsanju-ai/<your-repo-name>.git
   cd <your-repo-name>
   ```

2. **Run the script**

   From the MySQL command line:
   ```bash
   mysql -u root -p < University_Final_Project_Formatted.sql
   ```

   Or open the `.sql` file in MySQL Workbench and click **Execute** (⚡).

3. **Verify**
   ```sql
   USE universitydb;
   SHOW TABLES;
   SELECT * FROM Students;
   ```

> ⚠️ The script creates the `universitydb` database. Run it on a practice database, since it contains `DELETE` statements.

---

## 📊 Sample Results

**Q4 – Courses with more than 5 students**

| CourseID | TotalStudents |
|----------|---------------|
| 101 | 7 |
| 102 | 11 |

**Q8 – Maximum salary (Computer Science)**

| MaxSalary |
|-----------|
| 82000.00 |

**Q12 – Students in courses with more than 10 students**

Returns the 11 students enrolled in *Data Structures* (Course 102).

> These results are for the original sample data, before the CRUD statements in the final section are executed.

---

## 💡 Key Learnings

- Designing a normalized schema with primary, unique and foreign key constraints
- Avoiding double counting with `COUNT(DISTINCT ...)`
- Choosing correct date logic with `DATE_SUB()` instead of `TIMESTAMPDIFF()` at year boundaries
- Writing safe `DELETE` statements that respect foreign key relationships
- Applying window functions for running totals

---

## 👨‍💻 Author

**Sanjay Kushwaha**

[![GitHub](https://img.shields.io/badge/GitHub-codewithsanju--ai-181717?logo=github)](https://github.com/codewithsanju-ai)

---

⭐ If you found this project helpful, consider giving it a star!
