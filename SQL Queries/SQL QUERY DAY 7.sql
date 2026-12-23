Use TMS_DB;
SELECT Learner_ID as Enrolled_Learners, Learner_Name from Learner where Learner_ID in (SELECT Learner_ID from Enrollment);
SELECT Learner_ID as Not_Enrolled_Learners, Learner_Name from Learner where Learner_ID not in (SELECT Learner_ID from Enrollment);

--Part - A
SELECT Course_ID, Course_Name, Course_Fee from Course where Course_Fee > (SELECT AVG(Course_Fee) from Course);
SELECT Learner_ID, Learner_Name, Age from Learner where Age = (SELECT MAX(Age) from Learner);
SELECT * from Assessment_Score where Score > (SELECT AVG(Score) from Assessment_Score);

--Part - B
SELECT Learner_ID as Enrolled_Learners, Learner_Name from Learner where Learner_ID in (SELECT Learner_ID from Enrollment);
SELECT Course_ID, Course_Name from Course where Course_ID in (SELECT C.Course_ID from Enrollment E INNER JOIN Batch B on E.Batch_ID = B.Batch_ID INNER JOIN Course C on B.Course_ID  = C.Course_ID GROUP BY C.Course_ID);
SELECT Learner_ID as Not_Enrolled_Learners, Learner_Name from Learner where Learner_ID not in (SELECT Learner_ID from Enrollment);

--Part-C
SELECT Learner_ID as Enrolled_Learners, Learner_Name from Learner where Learner_ID in (SELECT Learner_ID from Enrollment);
SELECT Course_ID, Course_Name from Course where Course_ID not in (SELECT C.Course_ID from Enrollment E INNER JOIN Batch B on E.Batch_ID = B.Batch_ID INNER JOIN Course C on B.Course_ID  = C.Course_ID GROUP BY C.Course_ID);

--Part-D
SELECT Course_ID, Course_Name from Course where Course_Fee > ANY (SELECT Course_Fee from Course);
SELECT Course_ID, Course_Name from Course where Course_Fee > ALL (SELECT Course_Fee from Course);

--Part-E
SELECT L.Learner_ID, L.Learner_Name, C.Course_Name from Enrollment E INNER JOIN Learner L on E.Learner_ID = L.Learner_ID INNER JOIN Batch B on E.Batch_ID = B.Batch_ID INNER JOIN Course C on B.Course_ID  = C.Course_ID where C.Course_ID in ((SELECT Course_ID from Course where Course_Fee = (SELECT MAX(Course_Fee) from Course)));
SELECT A.Course_ID, A.Learner_ID, A.Score
FROM Assessment A
WHERE A.Score = (
    SELECT MAX(A2.Score)
    FROM Assessment A2
    WHERE A2.Course_ID = A.Course_ID
);



--Self JOIN
SELECT C1.Course_ID, C1.Course_Name, C1.Course_Fee as Lowest_Fee, C2.Course_ID, C2.Course_Name, C2.Course_Fee as Highest_Fee from Course C1 CROSS JOIN Course C2  where C1.Course_Fee > C2.Course_Fee;

--Task
SELECT * from Assessment_Score where Score = (SELECT MIN(Score) as Lowest_Score from Assessment_Score);
SELECT * from Learner where Age > (SELECT AVG(Age) as Average_age from Learner);

SELECT * from Course;
SELECT L.Learner_ID, L.Learner_Name, C.Course_Name from Enrollment E INNER JOIN Learner L on E.Learner_ID = L.Learner_ID INNER JOIN Batch B on B.Batch_ID = E.Batch_ID INNER JOIN Course C on B.Course_ID = C.Course_ID;
SELECT L.Learner_ID, L.Learner_Name, C.Course_Name from Enrollment E INNER JOIN Learner L on E.Learner_ID = L.Learner_ID INNER JOIN Batch B on B.Batch_ID = E.Batch_ID INNER JOIN Course C on B.Course_ID = C.Course_ID where C.Course_Name in ('Python', 'Java');

--courses with no enrollments
SELECT C.Course_ID, C.Course_Name from Course C where C.Course_ID NOT IN (SELECT C.Course_ID from Enrollment E INNER JOIN Batch B on B.Batch_ID = E.Batch_ID INNER JOIN Course C on B.Course_ID = C.Course_ID);
select * from Trainer;
select * from Batch;
update Batch set Trainer_ID = 301 where Batch_ID = 3;

--find trainers handling more batches than the avergae trainer
SELECT T.Trainer_ID, COUNT(*) as batch_Handle from Batch B INNER JOIN Trainer T on B.Trainer_ID = T.Trainer_ID GROUP BY T.Trainer_ID HAVING COUNT(*) > (SELECT AVG(BATCH_HANDLE) from 
(SELECT T.Trainer_ID, COUNT(*) as BATCH_HANDLE from Batch B INNER JOIN Trainer T on B.Trainer_ID = T.Trainer_ID GROUP BY T.Trainer_ID)as temp);

--Part A
SELECT L.Learner_ID, L.Learner_Name, E.Enrollment_ID, E.Enrollment_Date from Learner L INNER JOIN Enrollment E on E.Learner_ID = L.Learner_ID;
SELECT C.Course_Name, C.Course_Fee, E.Enrollment_ID from Enrollment E INNER JOIN Batch B on E.Batch_ID = B.Batch_ID INNER JOIN Course C on B.Course_ID = C.Course_ID;
