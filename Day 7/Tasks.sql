use temp7;
go
--1
select * from course where fee > (select avg(fee) from course);
select * from learner;
--2
select * from learner where age = (select max(age) from learner);
--3
select * from assessment_score 
where score > (select avg(score) from assessment_score);
--4
select * from learner 
where learner_id in (select learner_id from enrollment);
--5
select * from course 
where course_id in (select b.course_id from batch b join enrollment e on b.batch_id = e.batch_id);
--6
select * from learner l 
where not exists (select 1 from enrollment e where e.learner_id = l.learner_id);
--7
select * from learner l 
where exists (select 1 from enrollment e where e.learner_id = l.learner_id);
--8
select * from course c 
where not exists (select 1 from batch b join enrollment e on b.batch_id = e.batch_id where b.course_id = c.course_id);
--9
select * from course 
where fee > any (select fee from course);
--10
select * from course c 
where fee > all (select fee from course where course_id <> c.course_id);
--11
select * from learner
where learner_id in (
    select e.learner_id from enrollment e join batch b on e.batch_id = b.batch_id
    where b.course_id = (select top 1 course_id from course order by fee desc));
--12
select * from assessment_score a 
where score = (select max(score) from assessment_score where course_id = a.course_id);
--13
select learner_id, count(*) as total_attendance from attendance 
group by learner_id having count(*) > (select avg(cnt) from (select count(*) as cnt from attendance group by learner_id) t);
--14
select c.course_name, count(e.enrollment_id) as total_enrollment 
from course c left join batch b on c.course_id = b.course_id left join enrollment e on b.batch_id = e.batch_id group by c.course_name;
--15
with t as (select trainer_id, count(*) as batch_count 
from batch group by trainer_id) select * from t where batch_count > (select avg(batch_count) from t);