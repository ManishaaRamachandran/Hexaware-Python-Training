create database TMS;
GO
use TMS;
GO
create table Learner_practical(
Learner_ID INT Primary Key,
Learner_Name VARCHAR(100) NOT NULL,
Email VARCHAR(100) UNIQUE
);
GO
create table Course_Practical(
Course_ID INT Primary Key,
Course_Name VARCHAR(100) NOT NULL,
Fee DECIMAL(10,2) CHECK (Fee > 0)
);
GO
create table Trainer_Practical(
Trainer_ID INT Primary Key,
Trainer_Name VARCHAR(100) NOT NULL,
Email VARCHAR(100) UNIQUE
);
GO
create table Enrollment_Practical(
Enrollment_ID INT Primary Key,
Learner_ID INT Foreign Key REFERENCES Learner_Practical(Learner_ID),
Course_ID INT Foreign Key REFERENCES Course_Practical(Course_ID)
);
GO
insert into Learner_practical VALUES
(101, 'Deekshita', 'deetchusiva122005@gmail.com'),
(102, 'Harini', 'harini@gmail.com'),
(103, 'Tharunika', 'tharun@gmail.com');
insert into Course_Practical VALUES
(01, 'Java', 1000.00),
(02, 'Python', 2000.00),
(03, 'Machine Learning', 5000.00);
insert into Trainer_Practical VALUES
(201, 'Bharani', 'bharani@gmail.com'),
(202, 'Saratha', 'saratha@gmail.com');
insert into Enrollment_Practical VALUES
(1, 101, 01),
(2, 102, 02),
(3, 103, 03);

select * from Learner_practical;
select * from Course_Practical;
select * from Enrollment_Practical;
select * from Trainer_Practical;

alter table Learner_practical add city VARCHAR(200);
select * from Learner_practical;
update Learner_practical set city = 'Trichy' where Learner_ID = 101;
update Learner_practical set city = 'Namakkal' where Learner_ID = 102;
update Learner_practical set city = 'Karur' where Learner_ID = 103;
select * from Learner_practical where city = 'Karur';
update Course_practical set fee = 4000.00 where Course_ID = 03;
select * from Course_Practical;
delete L from Learner_Practical L where not exists (SELECT 1 from Enrollment_Practical where Enrollment_ID = Learner_ID);