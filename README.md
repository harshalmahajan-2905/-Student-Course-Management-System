# -Student-Course-Management-System

# 📚 School Database (MySQL)

This repository contains an SQL script (`student.sql`) for creating and managing a **School Database** with tables for students and courses.  
It demonstrates basic to intermediate MySQL operations including table creation, altering tables, inserting data, joining tables, and performing updates and deletions.

---

## 🗄 Database Schema

### **Tables**
1. **`students`**
   - `student_id` (Primary Key, Auto Increment)
   - `student_name` (VARCHAR)
   - `age` (INT)
   - `phone_number` (VARCHAR)
   - `course_id` (Foreign Key → `courses.course_id`)

2. **`courses`**
   - `course_id` (Primary Key, Auto Increment)
   - `course_name` (VARCHAR)
   - `course_duration` (INT)

