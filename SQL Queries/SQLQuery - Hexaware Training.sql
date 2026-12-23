CREATE DATABASE TMS_DATA;
Go
use TMS_DATA;
create table Learner(
Learner_id INT PRIMARY KEY,
Learner_Name VARCHAR(100) not null,
Email_id VARCHAR(100) not null,
age int,
city VARCHAR(100));

insert into Learner VALUES(101, 'Deekshita', 'deekshita12@gmail.com', 21, 'Trichy');
insert into Learner VALUES(102, 'Harini', 'harini04@gmail.com', 21, 'Namakkal');
insert into Learner VALUES(103, 'Manisha', 'manisha08@gmail.com', 21, 'Trichy');
insert into Learner VALUES(104, 'Tharunika', 'tharunika18@gmail.com', 21, 'Karur');
select * from Learner where city = 'Trichy';
delete from Learner where Learner_id = 103;
select * from Learner;
truncate table Learner;
insert into Learner VALUES(101, 'Deekshita', 'deekshita12@gmail.com', 21, 'Trichy');
insert into Learner VALUES(102, 'Harini', 'harini04@gmail.com', 21, 'Namakkal');
insert into Learner VALUES(103, 'Manisha', 'manisha08@gmail.com', 21, 'Trichy');
insert into Learner VALUES(104, 'Tharunika', 'tharunika18@gmail.com', 21, 'Karur');

USE TMS_Data;
GO
CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Duration INT,
    Course_Fee DECIMAL(10,2)
);
GO
CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Specialization VARCHAR(100)
);
GO
CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100) NOT NULL,
    Course_ID INT FOREIGN KEY REFERENCES Course(Course_ID),
    Trainer_ID INT FOREIGN KEY REFERENCES Trainer(Trainer_ID),
    Start_Date DATE,
    End_Date DATE
);
GO
CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT FOREIGN KEY REFERENCES Learner(Learner_ID),
    Batch_ID INT FOREIGN KEY REFERENCES Batch(Batch_ID),
    Enrollment_Date DATE DEFAULT GETDATE(),
    Status VARCHAR(20) DEFAULT 'Active'
);
GO
CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT FOREIGN KEY REFERENCES Enrollment(Enrollment_ID),
    Attendance_Date DATE NOT NULL,
    Status VARCHAR(10) CHECK (Status IN ('Present', 'Absent'))
);
GO
CREATE TABLE Assessment_score (
    Assessment_ID INT PRIMARY KEY,
    Enrollment_ID INT FOREIGN KEY REFERENCES Enrollment(Enrollment_ID),
    Assessment_Name VARCHAR(100) NOT NULL,
    Score DECIMAL(5,2) CHECK (Score BETWEEN 0 AND 100),
    Assessment_Date DATE
);
GO
SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_score;
GO