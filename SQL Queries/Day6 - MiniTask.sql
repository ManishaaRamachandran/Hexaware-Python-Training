create database TMS_PractiseDB;
GO
use TMS_PractiseDB;
create table Learner(
Learner_ID INT PRIMARY KEY,
Learner_Name VARCHAR(50) NOT NULL,
Email	VARCHAR(100) UNIQUE,
Age	INT CHECK(Age > 18),
City VARCHAR(50));

insert into  Learner VALUES
(101, 'Deekshita', 'deekshita@gmail.com', 21, 'Karur'),
(102, 'HemaPriya', 'hema@gmail.com', 20, 'Trichy'),
(103, 'Harney Jenifar', 'harney@gmail.com', 22, 'Chennai'),
(104, 'Roshini', 'rose@gmail.com', 20, 'Trichy'),
(105, 'Rakshna', 'rakshan@gmail.com',19, 'Manaparai');
select * from Learner;
select Learner_Name, City from Learner;
select * from Learner where City = 'Trichy';
select * from Learner where Age > 25;
select * from Learner where Learner_Name LIKE 'H%';


update Learner set City = 'Kulithalai' where Learner_ID = 101;
select * from Learner;
update Learner set Age = 25 where Learner_ID = 103;
delete from Learner where Learner_ID = 101;

USE TMS_DB;
select UPPER(Course_Name) as Course_Name from Course;
select Course_Name, len(Course_Name) as Length from Course;
select Course_Name, Course_Fee, (0.18 * Course_Fee) as GST from Course;
select * from Enrollment;
select COUNT(DISTINCT Learner_ID) as total_learners from Enrollment ;
select SUM(Course_Fee) as Total_Fee, AVG(Course_Fee) as Average_Fee from Course;
select B.Course_ID, COUNT(*) as total_enrollments from Enrollment E INNER JOIN Batch B on B.Batch_ID = E.Batch_ID GROUP BY B.Course_ID;
select B.Course_ID, COUNT(*) as total_enrollments from Enrollment E INNER JOIN Batch B on B.Batch_ID = E.Batch_ID GROUP BY B.Course_ID Having COUNT(*) > 1;
select MAX(Course_Fee) as MAX_FEE, MIN(Course_Fee) as MIN_FEE from Course;
SELECT GETDATE() AS Current_Date_Time;
select Enrollment_ID, year(Enrollment_Date) as Year_Enrolled, month(Enrollment_Date) as Month_Enrolled from Enrollment;
SELECT COUNT(*) AS Total_Learners
FROM (
    SELECT Learner_ID
    FROM Enrollment
    GROUP BY Learner_ID
) AS Learners;


select  B.Batch_Name, C.Course_Name, T.Trainer_Name from Batch B INNER JOIN Course C on B.Course_id = C.Course_ID INNER JOIN Trainer T on B.Trainer_id = T.Trainer_ID; 


select L.Learner_Name, B.Batch_Name from Enrollment E INNER JOIN Batch B on E.Batch_ID = B.Batch_ID INNER JOIN Learner L on E.Learner_ID = L.Learner_ID;

select B.Batch_Name, C.Course_Name, T.Trainer_Name from Batch B INNER JOIN Course C on  B.Course_ID = C.Course_ID INNER JOIN Trainer T on B.Trainer_ID = T.Trainer_ID;

select E.Learner_ID, L.Learner_Name from Learner L LEFT JOIN Enrollment E on E.Learner_ID = L.Learner_ID;
select * from Course C LEFT JOIN Batch B on B.Course_ID = C.Course_ID;
select C.Course_ID, C.Course_Name from Course C LEFT JOIN Batch B on B.Course_ID = C.Course_ID;

select * from Batch B LEFT JOIN Enrollment E on B.Batch_ID = E.Batch_ID;
select DISTINCT B.Batch_ID, B.Batch_Name, L.Learner_Name from Batch B LEFT JOIN Enrollment E on B.Batch_ID = E.Batch_ID LEFT JOIN Learner L on E.Learner_ID = L.Learner_ID; 
select DISTINCT B.Batch_ID, B.Batch_Name, COUNT(*) as total_learners from  Batch B LEFT JOIN Enrollment E on B.Batch_ID = E.Batch_ID LEFT JOIN Learner L on E.Learner_ID = L.Learner_ID GROUP BY B.Batch_ID, B.Batch_Name; 
select * from Attendance;
select L.Learner_ID, L.Learner_Name from Attendance A INNER JOIN Enrollment E on A.Enrollment_ID = E.Enrollment_ID INNER JOIN Learner L on E.Learner_ID = L.Learner_ID where A.status = 'absent';

select * from Batch;
select * from Enrollment;
select C.Course_Name, B.Batch_Name, Count(*) as total_Learners, SUM(CASE WHEN A.status = 'present' THEN 1 ELSE 0 END) as total_present, SUM(CASE WHEN A.status = 'absent' THEN 1 ELSE 0 END) as total_Absent from Enrollment E INNER JOIN  Attendance A on E.Enrollment_ID = A.Enrollment_ID INNER JOIN Batch B on E.Batch_ID = B.Batch_ID INNER JOIN Course C on B.Course_ID = C.Course_ID GROUP BY B.Batch_ID, C.Course_Name, B.Batch_Name;

select E.Learner_ID, L.Learner_Name, E.Batch_ID, B.Batch_Name, C.Course_ID, C.Course_Name,  E.Enrollment_Date, E.Status from Enrollment E INNER JOIN Learner L on E.Learner_ID = L.Learner_ID INNER JOIN Batch B on B.Batch_ID = E.Batch_ID INNER JOIN Course C on B.Course_ID = C.Course_ID;

select C.Course_ID, C.Course_Name, Count(Learner_ID) as Total_Enrollment from Enrollment E INNER JOIN Batch B on B.Batch_Id = E.Batch_ID INNER JOIN Course C on B.course_ID = C.Course_ID GROUP BY C.Course_ID, C.Course_Name;

select L.Learner_ID, L.Learner_Name, A.Attendance_Date, A.Status from Attendance A INNER JOIN Enrollment E on E.Enrollment_ID = A.Enrollment_ID INNER JOIN Learner L on E.Learner_ID = L.Learner_ID;

select L.Learner_ID, L.Learner_Name, B.Batch_ID, B.Batch_Name, SUM(CASE WHEN A.Status = 'Present' THEN 1 ELSE 0 END) as total_present, SUM(CASE WHEN A.Status = 'Absent' THEN 1 ELSE 0 END) as total_absent from Attendance A INNER JOIN Enrollment E on E.Enrollment_ID = A.Enrollment_ID INNER JOIN Batch B on E.Batch_ID = B.Batch_ID INNER JOIN Learner L on E.Learner_ID = L.Learner_ID GROUP BY L.Learner_ID, L.Learner_Name, B.Batch_ID, B.Batch_Name;
insert into Learner VALUES (107, 'Riya', 'Coimbatore', 27);
select DISTINCT(L.Learner_ID), L.Learner_Name from Learner L where L.Learner_ID not in (select DISTINCT E.Learner_ID from Enrollment E);