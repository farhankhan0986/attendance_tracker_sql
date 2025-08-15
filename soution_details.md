# SQL Project – Student Attendance Tracker

**Name:** Farhan Abid  
**Date:** 15-08-2025  
**Course / Assignment:** Database Management Systems – Mini Project  
**Database Used:** MySQL 8.0  

---
## 1. Problem Statement
The purpose of this project is to design and implement a small database for tracking students’ attendance in a class.  
The system stores basic student details and daily attendance records, including whether the student was present or absent on a given date.  
The goal is to be able to quickly retrieve attendance information, track absences, and identify students with poor attendance.

---
## 2. Approach
- Designed two main tables: `students` and `attendance`.  
- Used primary and foreign keys to maintain relationships between students and their attendance records.  
- Created the schema using SQL `CREATE TABLE` statements.  
- Inserted sample data for 5 students and attendance records for multiple days.  
- Wrote SQL queries to:
  1. View all students.
  2. Show attendance for a specific date.
  3. Count total presents and absents per student.
  4. Identify students absent more than 2 times.
- Tested the database by running queries in MySQL and verifying results.

---
## 3. Database Structure
| Table Name  | Description |
|-------------|-------------|
| `students`  | Stores student details such as ID, name, and roll number. |
| `attendance`| Stores daily attendance records, linking each student to a specific date with a present/absent status. |

---
## 4. Explanation of Queries
1. **List all students** – Retrieves all records from the `students` table.  
2. **Attendance for a specific date** – Filters `attendance` records by a given date to show who was present or absent.  
3. **Total presents and absents per student** – Groups attendance records by student and counts the number of each status.  
4. **Students absent more than 2 times** – Uses a HAVING clause to find students with more than two `Absent` records.

---
## 5. Testing
- Created the database schema using `schema.sql`.  
- Inserted sample student and attendance data using `sample_data.sql`.  
- Ran all queries from `queries.sql` to confirm they produced correct and expected outputs.

---
## 6. Conclusion
The Student Attendance Tracker provides a simple and efficient way to store and query attendance records.  
With minimal data entry, teachers can monitor student attendance trends and quickly identify students with frequent absences.  
Future improvements could include adding user authentication, attendance reports for specific date ranges, and integration with a web-based interface.

---