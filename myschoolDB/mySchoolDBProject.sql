-- Create Database
CREATE DATABASE SchoolDB;
USE SchoolDB;

-- Departments Table
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100) UNIQUE
);

INSERT INTO Departments (DeptID, DeptName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'English'),
(5, 'History');

-- Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Age INT CHECK (Age >= 5),
    Grade VARCHAR(10) DEFAULT 'N/A',
    Email VARCHAR(100) UNIQUE,
    DeptID INT,
    ManagerID INT NULL,   -- For self join (student-manager)
    Salary DECIMAL(10,2) DEFAULT 5000,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (ManagerID) REFERENCES Students(StudentID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

INSERT INTO Students (StudentID, Name, Age, Grade, Email, DeptID, ManagerID, Salary) VALUES
(1, 'Alice Johnson', 15, 'A', 'alice@gmail.com', 1, NULL, 7000),
(2, 'Bob Smith', 17, 'B', 'bob@yahoo.com', 1, 1, 6000),
(3, 'Charlie Brown', 14, 'A', 'charlie@gmail.com', 2, 1, 5500),
(4, 'David Lee', 19, 'C', 'david@gmail.com', 2, 2, 8000),
(5, 'Eva Green', 16, 'B', 'eva@gmail.com', 3, 2, 6500),
(6, 'Frank White', 12, 'C', 'frank@hotmail.com', 3, NULL, 4000),
(7, 'Grace Adams', 20, 'A', 'grace@gmail.com', 4, 3, 9000),
(8, 'Henry Ford', 11, 'B', 'henry@outlook.com', 4, 3, 3000),
(9, 'Ivy Blue', 18, 'A', 'ivy@gmail.com', 5, 4, 7500),
(10, 'Jack Black', 13, 'C', 'jack@gmail.com', 5, 4, 5000);

-- Teachers Table
CREATE TABLE Teachers (
    TeacherID INT PRIMARY KEY,
    TeacherName VARCHAR(100) NOT NULL,
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

INSERT INTO Teachers (TeacherID, TeacherName, DeptID) VALUES
(1, 'Dr. Brown', 1),
(2, 'Dr. Taylor', 2),
(3, 'Prof. Wilson', 3),
(4, 'Dr. White', 4),
(5, 'Prof. Harris', 5);


show databases;
show tables;
