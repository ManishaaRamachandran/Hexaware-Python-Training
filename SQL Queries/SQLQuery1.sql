USE TMS_DB;

SELECT L.Learner_Name, E.Enrollment_ID, E.Enrollment_Date from Learner L INNER JOIN Enrollment E on E.Learner_ID = L.Learner_ID;
SELECT C.Course_Name, COUNT(*) as Total_Enrollment from Enrollment E INNER JOIN Batch B on E.Batch_ID = B.Batch_ID INNER JOIN Course C on C.Course_ID = B.Course_ID GROUP BY C.Course_ID, C.Course_Name;
SELECT B.Batch_Name, T.Trainer_Name from Batch B INNER JOIN Trainer T on B.Trainer_ID = T.Trainer_ID;
SELECT B1.Batch_Name, B1.Course_ID from Batch B1 INNER JOIN Batch B2 on B1.Course_ID = B2.Course_ID where B1.Batch_ID != B2.Batch_ID;
SELECT * from Batch;
insert into Batch VALUES(4, 'Batch-04', 202, 303, '2027-02-02', '2027-03-13');
SELECT C.Course_ID, C.Course_Name, C.Course_Fee from Course C where C.Course_Fee > (SELECT AVG(Course_Fee) from Course);
SELECT L.Learner_ID, L.Learner_Name from Learner L where L.Learner_ID IN (SELECT Learner_ID from Enrollment);
select * from Enrollment;
insert into Learner VALUES (108, 'Ridhu', 'Erode' , 18);
SELECT L.Learner_ID, L.Learner_Name from Learner L where L.Learner_ID NOT IN (SELECT Learner_ID from Enrollment);
SELECT C.Course_ID, C.Course_Name, C.Course_Fee from Course C where C.Course_Fee = (SELECT MAX(Course_Fee) from Course); 


--Day 7 final Task 
insert into Batch VALUES(5, 'Batch-05', 204, 303, '2027-02-02', '2027-03-13');
SELECT * from batch;
SELECT * from Course;
SELECT * from Enrollment;
--Query 1
SELECT L.Learner_ID, L.Learner_Name, E.Enrollment_ID, B.Batch_Id, C.Course_Name, C.Course_Fee from Enrollment E INNER JOIN Learner L ON E.Learner_ID = L.Learner_ID INNER JOIN Batch B on B.Batch_ID = E.Batch_ID INNER JOIN Course C on B.Course_ID = C.Course_ID where C.Course_Fee = (SELECT MAX(Course_Fee) as Max_Fee from Course);

SELECT * from Attendance;
--Query 2
SELECT L.Learner_ID, L.Learner_Name, COUNT(CASE WHEN A.Status = 'Present' THEN 1 ELSE 0 END) as Total_present from Attendance A INNER JOIN Enrollment E on A.Enrollment_ID = E.Enrollment_ID INNER JOIN Learner L on E.Learner_ID = L.Learner_ID GROUP BY L.Learner_ID, L.Learner_Name HAVING COUNT(CASE WHEN A.Status = 'Present' THEN 1 ELSE 0 END) > (SELECT AVG(Total_present) as AVG_PRESENT from (SELECT L.Learner_ID, L.Learner_Name, COUNT(CASE WHEN A.Status = 'Present' THEN 1 ELSE 0 END) as Total_present from Attendance A INNER JOIN Enrollment E on A.Enrollment_ID = E.Enrollment_ID INNER JOIN Learner L on E.Learner_ID = L.Learner_ID GROUP BY L.Learner_ID, L.Learner_Name) as temp);

--Query 3
SELECT * from batch;
SELECT T.Trainer_ID, T.Trainer_Name, COUNT(*) as TOTAL_BATCH from Batch B INNER JOIN Trainer T on B.Trainer_ID = T.Trainer_ID GROUP BY T.Trainer_ID, T.Trainer_Name HAVING COUNT(*) > (SELECT AVG(BATCH_HANDLED) from (SELECT B1.Trainer_ID, COUNT(*) as BATCH_HANDLED from Batch B1 GROUP BY B1.Trainer_ID) as temp);