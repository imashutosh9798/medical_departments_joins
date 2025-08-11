# SQL Joins Example — Medical & Departments

## 📌 Objective
The goal of this project is to practice SQL `INNER`, `LEFT`, `RIGHT`, and `FULL` joins by combining data from two related tables: **Medical** and **Departments**.

---

## 🏥 Scenario
We have a database for medical centers and their different departments.

### Tables:
1. **Medical** — Stores information about medical centers.
   - `MedicalID` (Primary Key)
   - `MedicalName`
   - `Location`

2. **Departments** — Stores information about departments within each medical center.
   - `DepartmentID` (Primary Key)
   - `MedicalID` (Foreign Key referencing `Medical`)
   - `DepartmentName`
   - `HeadDoctor`

---

## 📊 Sample Data
### Medical Table:
| MedicalID | MedicalName                  | Location   |
|-----------|------------------------------|------------|
| 1         | City Hospital                | Downtown   |
| 2         | Sunrise Clinic               | Uptown     |
| 3         | Green Valley Health Center   | Suburb     |

### Departments Table:
| DepartmentID | MedicalID | DepartmentName | HeadDoctor |
|--------------|-----------|----------------|------------|
| 101          | 1         | Cardiology     | Dr. Smith  |
| 102          | 1         | Neurology      | Dr. Allen  |
| 103          | 2         | Orthopedics    | Dr. White  |

---

## 🖥 SQL Queries
```sql
-- INNER JOIN
SELECT Medical.MedicalName, Departments.DepartmentName, Departments.HeadDoctor
FROM Medical
INNER JOIN Departments 
    ON Medical.MedicalID = Departments.MedicalID;

-- LEFT JOIN
SELECT Medical.MedicalName, Departments.DepartmentName, Departments.HeadDoctor
FROM Medical
LEFT JOIN Departments 
    ON Medical.MedicalID = Departments.MedicalID;

-- RIGHT JOIN
SELECT Medical.MedicalName, Departments.DepartmentName, Departments.HeadDoctor
FROM Medical
RIGHT JOIN Departments 
    ON Medical.MedicalID = Departments.MedicalID;

-- FULL OUTER JOIN
SELECT Medical.MedicalName, Departments.DepartmentName, Departments.HeadDoctor
FROM Medical
FULL OUTER JOIN Departments 
    ON Medical.MedicalID = Departments.MedicalID;
