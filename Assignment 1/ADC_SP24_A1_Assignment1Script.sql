-- Script for Assignment 1

-- Creating database with full name

CREATE DATABASE joseshep;

-- Connecting to database 
\c joseshep

-- Relation schemas and instances for assignment 1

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


CREATE TABLE hasManager1(eid integer,
                        mid integer,
                        primary key (eid, mid),
                        foreign key (eid) references Person (pid),
                        foreign key (mid) references Person (pid));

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
	 (1009,'Apple',60000),
     (1012,'Apple', 45000),
     (1014,'Apple', 50000),
     (1018,'Apple', 50000),
     (1003,'Amazon', 55000),
     (1004,'Amazon', 55000),
     (1005,'Google', 60000),
     (1006,'Amazon', 60000),
     (1007,'Netflix', 50000),
     (1008,'Amazon', 50000),
     (1010,'Amazon', 55000),
     (1011,'Google', 70000), 

     (1013,'Yahoo', 55000),
     (1015,'Amazon', 60000),
     (1016,'Amazon', 55000),
     (1017,'Netflix', 60000),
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
 (1019,'Networks');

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
 (1014,1012);


\qecho 'Problem 1'
-- Provide 4 conceptually different examples that illustrate how the
-- presence or absence of primary and foreign keys affect insert and
-- deletes in these relations.  To solve this problem, you will need to
-- experiment with the relation schemas and instances for this
-- assignment.  For example, you should consider altering primary keys
-- and foreign key constraints and then consider various sequences of
-- insert and delete operations.  You may need to change some of the
-- relation instances to observe the desired effects.  Certain inserts
-- and deletes should succeed but other should generate error
-- conditions.  (Consider the lecture notes about keys, foreign keys,
-- and inserts and deletes as a guide to solve this problem.)

-- You should copy the resulting error to the output text file. The rea-
-- soning part will go to your assignment1.sql file as a comment.

-- The Assignment1Script.sql file contains statements to drop, recreate, and
-- repopulate the database to nullify the effects of database alteration as a
-- result of solving this problem. Use them as you would need the database
-- in its original form for the other problems of this assignment.
\qecho 'Problem 1 conceptual example 1'
--This violates the foreign key constraint pid.  Since the pid value
--doesn't exist in the other table (person), the worksfor table cannot accept it.
INSERT INTO worksfor VALUES (1099, 'Apple', 50000);

\qecho 'Problem 1 conceptual example 2'
--Since pid 1003 is a manager in the hasmanager table, deleting the entry in person violates the foreign key
--constraint for the worksfor table as it would still exist there.
DELETE FROM person WHERE pid = 1003;

\qecho 'Problem 1 conceptual example 3'
--This violates the primary key's unique contraint.  Even though two of the values are "unique"
--the pid value cannot be repeated in the table
INSERT INTO person VALUES (1003, 'NoCity', NULL);

\qecho 'Problem 1 conceptual example 4'
--Since cname is the foreign key for the worksfor table, it's values cannot be deleted
DELETE FROM company WHERE cname = 'Apple';

\qecho 'Problem 2'
-- Find the pid, pname of each person who (a) lives in MountainView, (b)
-- works for a company which is headquartered in MountainView
-- , and (c) has a salary less than or equal to 60000
SELECT DISTINCT p.pid, p.pname
FROM person p, worksfor w, company c
WHERE p.pid = w.pid AND salary <= 60000 AND c.headquarter = 'MountainView' AND p.city = 'MountainView'
GROUP BY p.pid, p.pname, w.salary;

\qecho 'Problem 3'
-- Find each company that has atleast 2 employees working for it.
SELECT w.cname
FROM worksfor w
GROUP BY w.cname
HAVING COUNT(w.pid) > 1;

\qecho 'Problem 4'
-- Find the ID of each person who knows someone living in Bloomington and having Networks skill.
SELECT DISTINCT k.pid1 AS person_id
FROM knows k
JOIN personskill s ON k.pid2 = s.pid
JOIN person p ON k.pid2 = p.pid
WHERE p.city = 'Bloomington' AND s.skill = 'Networks';



\qecho 'Problem 5'
-- Find the pairs of pids (p1, p2) such that p1 and p2 both have at least one common skill.
SELECT DISTINCT ps1.pid AS p1, ps2.pid AS p2
FROM personskill ps1
JOIN personskill ps2 ON ps1.pid < ps2.pid AND ps1.skill = ps2.skill
ORDER BY p1;


\qecho 'Problem 6'
-- Find the ID, cname, and salary of every person who works for company which is located in Cupertino and who has the
-- next to lowest salary (i.e., the second lowest salary) at that company.
SELECT pid, cname, salary
FROM (SELECT w.pid, w.cname, w.salary, 
		DENSE_RANK() OVER (PARTITION BY w.cname ORDER BY w.salary) AS salary_rank
    	FROM worksfor w JOIN companylocation c ON w.cname = c.cname
    	WHERE c.city = 'Cupertino')
WHERE salary_rank = 2;



\qecho 'Problem 7'
-- Find the ID of managers having AI skill who is the manager for atleast 2 people
SELECT a.mid
FROM (SELECT DISTINCT h.mid, s.skill
    FROM hasmanager h JOIN personskill s ON h.mid = s.pid
    WHERE s.skill = 'AI') a
JOIN hasmanager h ON a.mid = h.mid
GROUP BY a.mid
HAVING COUNT(h.eid) >= 2;


\qecho 'Problem 8'
-- For each company, list the company name having atleast 2 employees along with the 
-- least salary made by employees who work for it. (The query is expected to return the
-- company name and salary fields as output)
SELECT cname, salary
FROM (SELECT cname, salary,
        ROW_NUMBER() OVER (PARTITION BY cname ORDER BY salary) AS salary_rank
    	FROM worksfor
    	WHERE cname IN (SELECT cname FROM worksfor GROUP BY cname HAVING COUNT(pid) >= 2))
WHERE salary_rank = 1;

\qecho 'Problem 9'
-- Find the ID, name and city of each person who knows atleast one person who knows
-- another person making a salary of more than 65000
SELECT DISTINCT p.pid, p.pname, p.city
FROM     
	(SELECT DISTINCT k1.pid1 AS known_pid, k2.pid2 AS target_pid
    		FROM knows k1
    		JOIN knows k2 ON k1.pid2 = k2.pid1
    		JOIN worksFor w ON k2.pid2 = w.pid
    		WHERE w.salary > 65000) kc
JOIN person p ON kc.known_pid = p.pid
ORDER BY p.pid;


\qecho 'Problem 10'
-- Find the pid, pname, cname, and salary of a person who lives in Bloom-
-- ington, earns at least 40000, and works for a company headquartered in
-- Seattle.
SELECT p.pid, p.pname, s.salary, s.cname
FROM (SELECT pid, salary, cname
	FROM worksfor
	WHERE salary >= 40000) s
JOIN company c ON s.cname = c.cname
JOIN person p ON p.pid = s.pid
WHERE p.city = 'Bloomington' AND c.headquarter = 'Seattle'


\qecho 'Problem 11'
-- Find the pid of a person who has a skill of programming and has a manager
-- who does not have a skill of programming
WITH programmingemployees AS (
    SELECT ps.pid
    FROM personSkill ps
    WHERE ps.skill = 'Programming'
),
managerswithoutprogrammingskill AS (
    SELECT DISTINCT h.mid
    FROM hasmanager h
    LEFT JOIN programmingemployees pe ON h.mid = pe.pid
    WHERE pe.pid IS NULL
)
SELECT DISTINCT pe.pid
FROM programmingemployees pe
JOIN hasmanager h ON pe.pid = h.eid
JOIN managerswithoutprogrammingskill mwps ON h.mid = mwps.mid
ORDER BY pe.pid;



\qecho 'Problem 12'
-- Find the name of all skills of persons who don’t live in Bloomington but
-- their managers live in Bloomington.
WITH bloomingtonmanagers AS (
    SELECT DISTINCT h.mid
    FROM hasmanager h
    JOIN person p ON h.mid = p.pid
    WHERE p.city = 'Bloomington'
),
programmingemployees AS (
    SELECT s.skill, h.eid
    FROM personskill s
    JOIN hasmanager h ON s.pid = h.eid
    WHERE h.mid IN (SELECT mid FROM bloomingtonmanagers)
)
SELECT DISTINCT e.skill
FROM programmingemployees e
LEFT JOIN person p ON e.eid = p.pid
WHERE p.city <> 'Bloomington';

\qecho 'Problem 13'
-- Find the pid, pname of all persons who are managers and have at least
-- one of their employees living in the same city as them.
WITH employeetable AS (
SELECT DISTINCT p.pid, p.pname, me.managercity
FROM (
	SELECT h.mid AS manager, h.eid AS employee, p.city AS managercity
    FROM hasmanager h
    JOIN person p ON h.mid = p.pid) me
JOIN person p ON me.employee = p.pid
WHERE p.city = me.managercity
)
SELECT hm.mid, p.pname
FROM employeetable et
JOIN hasmanager hm ON et.pid = hm.eid
JOIN person p ON hm.mid=p.pid
WHERE p.city = et.managercity
ORDER BY hm.mid;

\qecho 'Problem 14'
-- Find the pid, pname of each person who lives in Bloomington, works for
-- a company where he or she earn a salary that is in range [30000, 50000]
-- (inclusive) and has at least one manager.
-- It should be a single query.
SELECT p.pid, p.pname
FROM person p
JOIN worksfor w ON w.pid = p.pid
JOIN hasmanager h ON h.eid = p.pid
WHERE w.salary > 29999 AND w.salary < 50001 AND p.city = 'Bloomington'


\qecho 'Problem 15'
-- Find the pid and pname of each employee who lives in a city that is
-- different from each city where his or her managers live (Persons who
-- have no manager should also be included in the answer).

WITH noManager AS (
	SELECT DISTINCT hm.mid
	FROM hasmanager hm
	WHERE hm.mid NOT IN(hm.eid)
)
SELECT DISTINCT p1.pid, p1.pname
FROM person p1
JOIN hasmanager hm ON p1.pid = hm.eid
JOIN person p2 ON p2.pid = hm.mid
WHERE p2.city <> p1.city
UNION
SELECT DISTINCT p.pid, p.pname
FROM person p
JOIN noManager nm ON nm.mid = p.pid

\qecho 'Problem 16'
-- Find the pid, pname, and salary of each employee who has at least two
-- managers such that these managers have a common job skill but provided
-- that it is not the ‘Programming’ skill.
WITH employeewithmulti AS (
	SELECT hm.eid
	FROM hasmanager hm
	GROUP BY hm.eid
	HAVING COUNT(hm.eid) > 1
),
rightemployee AS (
	SELECT DISTINCT p1.pid
	FROM personskill p1, personskill p2, employeewithmulti ewm
	WHERE p1.skill<>'Programming' AND p1.skill = p2.skill AND p1.pid <> p2.pid AND p1.pid IN (ewm.eid)
)
SELECT p.pid, p.pname, w.salary
FROM rightemployee re, person p, worksfor w
WHERE re.pid = p.pid AND w.pid = re.pid


\qecho 'Problem 17'
-- For each company, list its name along with the highest salary made by
-- employees who work for it.
SELECT c.cname, MAX(w.salary)
FROM company c
JOIN worksfor w ON c.cname=w.cname
GROUP BY c.cname


\qecho 'Problem 18'
-- Each Manager manages at least two people.
SELECT NOT EXISTS (
    SELECT 1
    FROM hasmanager hm
    GROUP BY hm.mid
    HAVING COUNT(hm.mid) > 1
) AS managesatleast2;


\qecho 'Problem 19'
-- Some person has a salary that is strictly lower than the salary of each of
-- his or her managers.
SELECT EXISTS (
        SELECT 1
        FROM worksfor w1
        JOIN hasmanager hm ON w1.pid = hm.eid
        JOIN worksfor w2 ON hm.mid = w2.pid
        WHERE w1.salary < w2.salary
    ) AS salaryConstraintSatisfied;
\qecho 'Problem 20'
-- Each employee and his or her managers work for the same company
SELECT NOT EXISTS (
        SELECT 1
        FROM worksfor w1
        JOIN hasmanager hm ON w1.pid = hm.eid
        JOIN worksfor w2 ON hm.mid = w2.pid
        WHERE w1.cname = w2.cname
    ) AS companyConstraintSatisfied;

-- Connect to default database
\c postgres;

-- Drop database created for this assignment
DROP DATABASE joseshep;