-- Script for Assignment 4

-- Creating database with full name

CREATE DATABASE joseshep;

-- Connecting to database 
\c assignment4

-- Relation schemas and instances for assignment 2

CREATE TABLE Person(pid integer,
                    pname text,
                    city text,
                    primary key (pid));

CREATE TABLE Company(cname text,
                     headquarter text,
                     primary key (cname));

CREATE TABLE Skill(skill text,
                   primary key (skill));


CREATE TABLE worksFor(pid integer,
                      cname text,
                      salary integer,
                      primary key (pid),
                      foreign key (pid) references Person (pid),
                      foreign key (cname) references Company(cname));


CREATE TABLE companyLocation(cname text,
                             city text,
                             primary key (cname, city),
                             foreign key (cname) references Company (cname));


CREATE TABLE personSkill(pid integer,
                         skill text,
                         primary key (pid, skill),
                         foreign key (pid) references Person (pid) on delete cascade,
                         foreign key (skill) references Skill (skill) on delete cascade);


CREATE TABLE hasManager(eid integer,
                        mid integer,
                        primary key (eid, mid),
                        foreign key (eid) references Person (pid),
                        foreign key (mid) references Person (pid));

CREATE TABLE Knows(pid1 integer,
                   pid2 integer,
                   primary key(pid1, pid2),
                   foreign key (pid1) references Person (pid),
                   foreign key (pid2) references Person (pid));



INSERT INTO Person VALUES
     (1001,'Jean','Cupertino'),
     (1002,'Vidya', 'Cupertino'),
     (1003,'Anna', 'Seattle'),
     (1004,'Qin', 'Seattle'),
     (1005,'Megan', 'MountainView'),
     (1006,'Ryan', 'Chicago'),
     (1007,'Danielle','LosGatos'),
     (1008,'Emma', 'Bloomington'),
     (1009,'Hasan', 'Bloomington'),
     (1010,'Linda', 'Chicago'),
     (1011,'Nick', 'MountainView'),
     (1012,'Eric', 'Cupertino'),
     (1013,'Lisa', 'Indianapolis'), 
     (1014,'Deepa', 'Bloomington'), 
     (1015,'Chris', 'Denver'),
     (1016,'YinYue', 'Chicago'),
     (1017,'Latha', 'LosGatos'),
     (1018,'Arif', 'Bloomington'),
     (1019,'John', 'NewYork');

INSERT INTO Company VALUES
     ('Apple', 'Cupertino'),
     ('Amazon', 'Seattle'),
     ('Google', 'MountainView'),
     ('Netflix', 'LosGatos'),
     ('Microsoft', 'Redmond'),
     ('IBM', 'NewYork'),
     ('ACM', 'NewYork'),
     ('Yahoo', 'Sunnyvale');


INSERT INTO worksFor VALUES
     (1001,'Apple', 65000),
     (1002,'Apple', 45000),
     (1003,'Amazon', 55000),
     (1004,'Amazon', 55000),
     (1005,'Google', 60000),
     (1006,'Amazon', 55000),
     (1007,'Netflix', 50000),
     (1008,'Amazon', 50000),
     (1009,'Apple',60000),
     (1010,'Amazon', 55000),
     (1011,'Google', 70000), 
     (1012,'Apple', 50000),
     (1013,'Yahoo', 55000),
     (1014,'Apple', 50000), 
     (1015,'Amazon', 60000),
     (1016,'Amazon', 55000),
     (1017,'Netflix', 60000),
     (1018,'Apple', 50000),
     (1019,'Microsoft', 50000);

INSERT INTO companyLocation VALUES
   ('Apple', 'Bloomington'),
   ('Amazon', 'Chicago'),
   ('Amazon', 'Denver'),
   ('Amazon', 'Columbus'),
   ('Google', 'NewYork'),
   ('Netflix', 'Indianapolis'),
   ('Netflix', 'Chicago'),
   ('Microsoft', 'Bloomington'),
   ('Apple', 'Cupertino'),
   ('Amazon', 'Seattle'),
   ('Google', 'MountainView'),
   ('Netflix', 'LosGatos'),
   ('Microsoft', 'Redmond'),
   ('IBM', 'NewYork'),
   ('Yahoo', 'Sunnyvale');

INSERT INTO Skill VALUES
   ('Programming'),
   ('AI'),
   ('Networks'),
   ('OperatingSystems'),
   ('Databases');

INSERT INTO personSkill VALUES
 (1001,'Programming'),
 (1001,'AI'),
 (1002,'Programming'),
 (1002,'AI'),
 (1004,'AI'),
 (1004,'Programming'),
 (1005,'AI'),
 (1005,'Programming'),
 (1005,'Networks'),
 (1006,'Programming'),
 (1006,'OperatingSystems'),
 (1007,'OperatingSystems'),
 (1007,'Programming'),
 (1009,'OperatingSystems'),
 (1009,'Networks'),
 (1010,'Networks'),
 (1011,'Networks'),
 (1011,'OperatingSystems'),
 (1011,'AI'),
 (1011,'Programming'),
 (1012,'AI'),
 (1012,'OperatingSystems'),
 (1012,'Programming'),
 (1013,'Programming'),
 (1013,'OperatingSystems'),
 (1013,'Networks'),
 (1014,'OperatingSystems'),
 (1014,'AI'),
 (1014,'Networks'),
 (1015,'Programming'),
 (1015,'AI'),
 (1016,'OperatingSystems'),
 (1016,'AI'),
 (1017,'Networks'),
 (1017,'Programming'),
 (1018,'AI'),
 (1019,'Networks'),
 (1010,'Databases'),
 (1011,'Databases'),
 (1013,'Databases'),
 (1014,'Databases'),
 (1017,'Databases'),
 (1019,'Databases'),
 (1005,'Databases'),
 (1006,'AI'),
 (1009,'Databases');
 

INSERT INTO hasManager VALUES
 (1004, 1003),
 (1006, 1003),
 (1015, 1003),
 (1016, 1004),
 (1016, 1006),
 (1008, 1015),
 (1010, 1008),
 (1013, 1007),
 (1017, 1013),
 (1002, 1001),
 (1009, 1001),
 (1014, 1012),
 (1011, 1005);


INSERT INTO Knows VALUES
 (1011,1009),
 (1007,1016),
 (1011,1010),
 (1003,1004),
 (1006,1004),
 (1002,1014),
 (1009,1005),
 (1018,1009),
 (1007,1017),
 (1017,1019),
 (1019,1013),
 (1016,1015),
 (1001,1012),
 (1015,1011),
 (1019,1006),
 (1013,1002),
 (1018,1004),
 (1013,1007),
 (1014,1006),
 (1004,1014),
 (1001,1014),
 (1010,1013),
 (1010,1014),
 (1004,1019),
 (1018,1007),
 (1014,1005),
 (1015,1018),
 (1014,1017),
 (1013,1018),
 (1007,1008),
 (1005,1015),
 (1017,1014),
 (1015,1002),
 (1018,1013),
 (1018,1010),
 (1001,1008),
 (1012,1011),
 (1002,1015),
 (1007,1013),
 (1008,1007),
 (1004,1002),
 (1015,1005),
 (1009,1013),
 (1004,1012),
 (1002,1011),
 (1004,1013),
 (1008,1001),
 (1008,1019),
 (1019,1008),
 (1001,1019),
 (1019,1001),
 (1004,1003),
 (1006,1003),
 (1015,1003),
 (1016,1004),
 (1016,1006),
 (1008,1015),
 (1010,1008),
 (1017,1013),
 (1002,1001),
 (1009,1001),
 (1011,1005),
 (1014,1012),
 (1010,1002),
 (1010,1012),
 (1010,1018);

\qecho 'Problem 1'
/*Find each pair (c, pn) where c is the city and pn is the name of the person
that lives in c, and earns the highest salary among all persons living in c.
You must not use set predicates in this query.*/

SELECT p.city as c, p.pname as pn
FROM Person p
JOIN worksFor w ON p.pid = w.pid
JOIN (
    SELECT p.city, MAX(w.salary) AS maxSalary
    FROM Person p
    JOIN worksFor w ON p.pid = w.pid
    GROUP BY p.city
) maxSalaries ON p.city = maxSalaries.city AND w.salary = maxSalaries.maxSalary
GROUP BY c, pn


\qecho 'Problem 2'
/*Find the pid and name of each person who has fewer than 2 of the combined
set of job skills of persons who work for Netflix. By combined set
of jobskills we mean the set
{s | s is a jobskill of an employee of Netflix }*/
WITH netflix_skills AS
(
	SELECT DISTINCT ps.skill
    FROM worksFor w
    JOIN personSkill ps ON w.pid = ps.pid
    WHERE w.cname = 'Netflix'
), skill_count AS
(
SELECT ps.pid, COUNT(*) as skillCount
FROM netflix_skills ns, personskill ps
WHERE ps.skill = ns.skill
GROUP BY ps.pid
)
SELECT *
FROM(
SELECT pid from skill_count
WHERE skillCount < 2
UNION 
SELECT p.pid
FROM person p
WHERE p.pid NOT IN(SELECT pid from skill_count))
ORDER BY pid

\qecho 'Problem 3'
/*Find each pair (s1; s2) of skills such that the set of persons with skill s1
is the same as the set of persons with skill s2.*/
create or replace function peoplewithskill(skillinput TEXT)
returns table (pid TEXT) as
$$
	SELECT pid 
	FROM personskill 
	WHERE skill = skillinput
$$ language sql


CREATE OR REPLACE FUNCTION sameSkillSetPairs()
RETURNS TABLE (skill1 TEXT, skill2 TEXT) AS
$$
    SELECT ps1.skill AS skill1, ps2.skill AS skill2
    FROM (SELECT DISTINCT skill
		  FROM personskill) AS ps1, 
		  (SELECT DISTINCT skill
		   FROM personskill) AS ps2
    WHERE (SELECT COUNT(DISTINCT pid)
		   FROM personskill
		   WHERE skill = ps1.skill) = (SELECT COUNT(DISTINCT pid)
									   FROM personskill
									   WHERE skill = ps2.skill)
$$ LANGUAGE SQL;

SELECT * FROM sameSkillSetPairs()






\qecho 'Problem 4'
/*Find each pid of a person who knows at least three people who (a) work for
Apple and (b) who make less than 60000. You must not use set predicates
in this query.*/
SELECT k1.pid1
FROM Knows k1
JOIN Knows k2 ON k1.pid1 = k2.pid1 AND k1.pid2 <> k2.pid2
JOIN Knows k3 ON k1.pid1 = k3.pid1 AND k2.pid1 = k3.pid1 AND k1.pid2 <> k3.pid2 AND k2.pid2 <> k3.pid2
JOIN worksFor w ON k1.pid2 = w.pid AND w.cname = 'Apple' AND w.salary < 60000
GROUP BY k1.pid1
HAVING COUNT(DISTINCT k1.pid2) >= 3;


\qecho 'Problem 5'
/*Find the cname of each company, such that some person that works there
knows at-least half of the people that work at Google.*/
SELECT DISTINCT w1.cname
FROM worksFor w1
JOIN Knows k ON w1.pid = k.pid1
JOIN worksFor w2 ON k.pid2 = w2.pid AND w2.cname = 'Google'
GROUP BY w1.cname
HAVING COUNT(DISTINCT w2.pid) >= (SELECT COUNT(*)/2 FROM worksFor WHERE cname = 'Google');


\qecho 'Problem 6'
/*
Find each pair (c, a) where c is the cname of each company that has at
least one manager, and a is the minimum salary of an employee at that
company, provided that the employee is not a manager. You must not use
set predicates in this query.*/
SELECT w.cname AS c, MIN(w.salary) AS a
FROM worksFor w
JOIN hasManager m ON w.pid = m.eid
WHERE m.eid NOT IN(m.mid)
GROUP BY w.cname
HAVING COUNT(DISTINCT m.mid) >= 1;

SELECT c, a
FROM(
SELECT w.cname AS c, MIN(w.salary) AS a
FROM worksFor w
JOIN hasManager m ON w.pid = m.eid
GROUP BY w.cname
HAVING COUNT(DISTINCT m.mid) >= 1
EXCEPT
SELECT w.cname AS c, MIN(w.salary) AS a
FROM worksFor w
JOIN hasManager m ON w.pid = m.mid
GROUP BY w.cname
HAVING COUNT(DISTINCT m.mid) >= 1	
)
\qecho 'Problem 7'
/*7. (a) Using the GROUP BY count method described in the lecture slides,
define a function that returns for a company identified by its cname, each triple (p,
s, n) where (1) p is the pid of a person who is employed by that
company, (2) s is the salary of p, and (3) n is the number of job skills
of p. (Note that a person may not have any job skills.) (4 Points)*/

--(a)
create or replace function numberOfSkills(c text)
returns table (pid integer, salary int, numberOfSkills bigint) as
$$
	SELECT w.pid, w.salary, skills.skill_count
	FROM worksfor w
	    JOIN(SELECT pid, COUNT(*) AS skill_count
        FROM personskill
        GROUP BY pid
    ) AS skills ON w.pid = skills.pid
    WHERE w.cname = c
$$ language sql

--(b)
SELECT * FROM numberOfSkills('Apple')
SELECT * FROM numberOfSkills('Amazon')
SELECT * FROM numberOfSkills('ACM')

--(c)
create or replace function numberOfSkills2(c TEXT)
returns table (pid INTEGER, salary INTEGER, numberOfSkills BIGINT) as
$$
    SELECT w.pid, w.salary, (
        SELECT COUNT(*)
        FROM personskill ps
        WHERE ps.pid = w.pid
    ) AS numberOfSkills
    FROM worksfor w
    WHERE w.cname = c
$$ language sql

--(d)
SELECT * FROM numberOfSkills2('Apple')
SELECT * FROM numberOfSkills2('Amazon')
SELECT * FROM numberOfSkills2('ACM')

--(e)
CREATE OR REPLACE FUNCTION numberOfSkills3()
RETURNS TABLE (p INTEGER, c TEXT)
AS $$
    SELECT w.pid AS p, w.cname AS c
    FROM worksfor w
    JOIN (SELECT pid, COUNT(*) AS skill_count
        	FROM personskill
        	GROUP BY pid) AS skills ON w.pid = skills.pid
    WHERE w.salary > 50000 
    AND skills.skill_count = (SELECT MAX(skill_count)
        					  FROM (SELECT COUNT(*) AS skill_count
            						FROM personskill
            						GROUP BY pid) AS max_skills)
$$ LANGUAGE SQL;


SELECT * FROM numberOfSkills3()

\qecho 'Problem 8'
/*Find the pid and name of each person who knows all the persons who (a)
live in Seattle, (b) make at least 45000, and (c) have at least one skill.*/
CREATE OR REPLACE FUNCTION knownpeople(pid INTEGER)
RETURNS TABLE (PID1 INTEGER) AS
$$
SELECT pid2
FROM knows k
WHERE k.pid1 = knownpeople.pid;
$$ LANGUAGE SQL


WITH PISFO AS (
	SELECT p.pid, p.pname
	FROM person p
	JOIN worksfor w ON w.pid=p.pid
	WHERE w.salary >= 45000 AND p.pid IN(SELECT pid 
										 FROM personskill)
)

SELECT pid, pname
FROM person
WHERE NOT EXISTS (
	SELECT pid FROM PISFO
	EXCEPT
	SELECT pid1
	FROM knownpeople(pid))


\qecho 'Problem 9'
/*Find the cname of each company who only employs managers who make
more than 50000.*/
WITH companies AS (
	SELECT cname
	FROM company
), MUF AS (
	SELECT w.cname 
	FROM worksfor w
	JOIN hasmanager m ON m.mid=w.pid 
	WHERE w.salary <= 50000
)
SELECT cname
FROM companies
EXCEPT
SELECT cname
FROM MUF

\qecho 'Problem 10'
/*Find the pid and name of each person who knows at least 4 people who
each have at most 2 skills.*/
WITH KBF AS (
	SELECT pid2, COUNT(*)
	FROM knows
	GROUP BY pid2
	HAVING COUNT(*) >= 4
), AMTS AS (
	SELECT pid, COUNT(*)
	FROM personskill
	GROUP BY pid
	HAVING COUNT(*) <= 2
)

SELECT pid, pname
FROM person
WHERE pid IN (SELECT pid2
			FROM KBF
			EXCEPT
			SELECT pid
			FROM AMTS)



\qecho 'Problem 11'
/*Find the cname of each company that employs an odd number of persons
where at least two persons have the salary greater than or equal to 55000*/
WITH ONE AS (
	SELECT q.cname
	FROM (SELECT cname, COUNT(pid) as ec
		FROM worksfor w
		GROUP BY cname) q
	WHERE ec % 2 =1
), TSH AS (
	SELECT q.cname
	FROM (SELECT cname, COUNT(pid) as sc
		FROM worksfor
		WHERE salary >= 55000
		GROUP BY cname) q
	WHERE q.sc > 1
)
SELECT *
FROM ONE
INTERSECT 
SELECT *
FROM TSH

\qecho 'Problem 12'
/*Find the pairs (p1, p2) of different person pids such that the person with
pid p1 and the person with pid p2 have the same number of skills.*/
WITH sc1 AS (
	SELECT pid, COUNT(skill) AS sc
	FROM personskill
	GROUP BY pid
),
sc2 AS (
	SELECT pid, COUNT(skill) AS sc
	FROM personskill
	GROUP BY pid
)

SELECT sc1.pid as p1, sc2.pid as p2
FROM sc1, sc2
WHERE sc1.pid <> sc2.pid AND sc1.sc = sc2.sc
ORDER BY sc1.pid

\qecho 'Problem 13'
/*Consider two relations R(A:integer,B:integer) and S(B:integer)
and a view with the following definition:*/

select distinct r.A
from R r, S s
where r.A > 10 and r.B = s.B;

/*Suppose we want to maintain this view as a materialized
view called V(A:integer) upon the insertion of tuples in R
and in S. (You do not have to consider deletions in this question.)

Define SQL insert triggers and their associated trigger functions
on the relations R and S that implement this materialized view.
Write your trigger functions in the language 'plpgsql.'

Make sure that your trigger functions act in an incremental way
and that no duplicates appear in the materialized view.*/


--TEST YOUR TRIGGERS ACROSS THE BELOW RECORDS.

/* -----------*/

CREATE TABLE IF NOT EXISTS R(A INT, B INT);
CREATE TABLE IF NOT EXISTS S(B INT);
CREATE TABLE IF NOT EXISTS V(A INT);


/* -----------*/
--Create TRIGGERS Insert_R and Insert_S
/* -----------*/

INSERT INTO R VALUES(15,35);
INSERT INTO S VALUES(35);
SELECT * FROM V;


INSERT INTO R VALUES(4,12);
INSERT INTO S VALUES(12);
SELECT * FROM V;

INSERT INTO R VALUES(26,13);
INSERT INTO S VALUES(11);
SELECT * FROM V;


INSERT INTO R VALUES(101,106);
INSERT INTO S VALUES(106);
SELECT * FROM V;


DROP TABLE IF EXISTS R;
DROP TABLE IF EXISTS S;
DROP TABLE IF EXISTS V;

/* -----------*/



\qecho 'Problem 14'
/*Consider applying the following constraint over the relation personSkill.
"Each skill of a person who works for Apple should also be the skill of
the person who works for Google". Write a trigger that maintains the
constraint when inserting new pairs of (pid,skill) into the personSkill relation.(
You can ignore the constraint restriction to hold upon the already
existing previous records).*/


/* SECTION 14 BEGIN */

/* -----------*/

/* NEW RECORDS TO BE INSERTED*/


INSERT INTO Person VALUES
    (2001,'Kevin','Cupertino');
INSERT INTO worksFor VALUES
    (2001,'Apple', 65000);

INSERT INTO Person VALUES
    (2002,'Julia', 'Cupertino');
INSERT INTO worksFor VALUES
	(2002,'Google', 45000);
INSERT INTO SKILL VALUES('Devops');	
INSERT INTO personSkill VALUES
	(2002,'Devops');
     
INSERT INTO Person VALUES
    (2003,'Dora', 'Seattle');
INSERT INTO worksFor VALUES	 
	(2003,'Google', 55000);
INSERT INTO SKILL VALUES('Cloud');
INSERT INTO personSkill VALUES
	(2003,'Cloud');

INSERT INTO Person VALUES
     (2004,'Peter', 'Seattle');
INSERT INTO worksFor VALUES	 
	 (2004,'Apple', 55000);
INSERT INTO SKILL VALUES('Design');
INSERT INTO personSkill VALUES
	 (2004,'Design');


INSERT INTO Person VALUES
    (2005,'Alex','Cupertino');
INSERT INTO worksFor VALUES
    (2005,'Apple', 65000);

/* -----------*/

/* TEST YOUR RESULTS*/

SELECT * FROM PERSONSKILL WHERE PID = 2001;
SELECT * FROM PERSONSKILL WHERE PID = 2002;
SELECT * FROM PERSONSKILL WHERE PID = 2003;
SELECT * FROM PERSONSKILL WHERE PID = 2004;
SELECT * FROM PERSONSKILL WHERE PID = 2005;

/* -----------*/

/* RETAINING THE ORIGINAL DATA*/

DELETE FROM PERSONSKILL PS WHERE PS.PID IN (2002,2003,2004);
DELETE FROM SKILL S WHERE S.SKILL IN ('Devops','Cloud','Design');
DELETE FROM WORKSFOR W WHERE W.PID IN (2001,2002,2003,2004,2005);
DELETE FROM PERSON P WHERE P.PID IN (2001,2002,2003,2004,2005);

/* SECTION 14 END */



\qecho 'Problem 15'
/*Consider applying the following constraint over the relation knows. "Whenever
a person moves from a company A to a company B, he/she should
know all the managers working at the new company B." Refer to section
Q17 from the data file to retain the data to the original state.*/

/* SECTION Q15 BEGIN */

CREATE TABLE KNOWS_COPY AS SELECT * FROM KNOWS;

CREATE OR REPLACE FUNCTION RETAIN_DATA(P INT, C TEXT)
RETURNS VOID AS $$
	BEGIN
        UPDATE WORKSFOR SET CNAME = C
          WHERE WORKSFOR.PID = P;
		
		TRUNCATE TABLE KNOWS;
		INSERT INTO KNOWS SELECT * FROM KNOWS_COPY;
    END;
$$ LANGUAGE plpgsql;


UPDATE WORKSFOR SET CNAME='Apple' WHERE WORKSFOR.PID = 1005;

/* Check your trigger and return the results*/

/* retaining the data */
SELECT * FROM RETAIN_DATA(1005,'Google');


UPDATE WORKSFOR SET CNAME='Google' WHERE WORKSFOR.PID = 1012;

/* Check your trigger and return the results*/

/* retaining the data */
SELECT * FROM RETAIN_DATA(1012,'Apple');


DROP TABLE KNOWS_COPY;


/* SECTION Q15 END */

-- Connect to default database
\c postgres

-- Drop database created for this assignment
DROP DATABASE joseshep;





