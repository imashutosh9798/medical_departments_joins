-- Create Medical table
CREATE TABLE Medical (
    MedicalID INT PRIMARY KEY,
    MedicalName VARCHAR(50),
    Location VARCHAR(50)
);

-- Create Departments table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    MedicalID INT,
    DepartmentName VARCHAR(50),
    HeadDoctor VARCHAR(50),
    FOREIGN KEY (MedicalID) REFERENCES Medical(MedicalID)
);

-- Insert sample data into Medical
INSERT INTO Medical VALUES
(1, 'City Hospital', 'Downtown'),
(2, 'Sunrise Clinic', 'Uptown'),
(3, 'Green Valley Health Center', 'Suburb');

-- Insert sample data into Departments
INSERT INTO Departments VALUES
(101, 1, 'Cardiology', 'Dr. Smith'),
(102, 1, 'Neurology', 'Dr. Allen'),
(103, 2, 'Orthopedics', 'Dr. White');

-- INNER JOIN: Only medical centers that have departments
SELECT Medical.MedicalName, Departments.DepartmentName, Departments.HeadDoctor
FROM Medical
INNER JOIN Departments 
    ON Medical.MedicalID = Departments.MedicalID;

-- LEFT JOIN: All medical centers, with their departments if available
SELECT Medical.MedicalName, Departments.DepartmentName, Departments.HeadDoctor
FROM Medical
LEFT JOIN Departments 
    ON Medical.MedicalID = Departments.MedicalID;

-- RIGHT JOIN: All departments, with their medical centers if available
SELECT Medical.MedicalName, Departments.DepartmentName, Departments.HeadDoctor
FROM Medical
RIGHT JOIN Departments 
    ON Medical.MedicalID = Departments.MedicalID;

-- FULL OUTER JOIN: All medical centers and all departments (match where possible)
-- Note: FULL JOIN syntax varies by DBMS. SQLite doesn't support FULL JOIN directly.
SELECT Medical.MedicalName, Departments.DepartmentName, Departments.HeadDoctor
FROM Medical
FULL OUTER JOIN Departments 
    ON Medical.MedicalID = Departments.MedicalID;
