
CREATE DATABASE assignment2;

\c assignment2;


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
   ('Databases'),
   ('WebDevelopment');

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
 (1017,'Programming'),
 (1018,'AI'),
 (1019,'Networks'),
 (1003,'WebDevelopment');

INSERT INTO hasManager VALUES
 (1004, 1003),
 (1006, 1003),
 (1015, 1003),
 (1016, 1004),
 (1016, 1006),
 (1008, 1015),
 (1010, 1008),
 (1007, 1017),
 (1002, 1001),
 (1009, 1001),
 (1014, 1012),
 (1011, 1005);

TRUNCATE TABLE Knows;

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
 (1012,1001),
 (1014,1001),
 (1018,1001),
 (1001,1001),
 (1002,1002),
 (1003,1003),
 (1004,1004),
 (1005,1005),
 (1006,1006),
 (1007,1007),
 (1008,1008),
 (1009,1009),
 (1010,1010),
 (1011,1011),
 (1012,1012),
 (1013,1013),
 (1014,1014),
 (1015,1015),
 (1016,1016),
 (1017,1017),
 (1018,1018),
 (1019,1019);


create table PC(parent integer,
               child integer);
insert into PC values
(1,2),
(1,3),
(1,4),
(2,5),
(2,6),
(3,7),
(5,8),
(8,9),
(8,10),
(8,11),
(7,12),
(7,13),
(12,14),
(14,15);

CREATE TABLE Hierarchy (
    parent_id integer,
    child_id integer,
    gold_accumulated integer
);

INSERT INTO Hierarchy (parent_id, child_id, gold_accumulated) VALUES
(NULL, 1, 100), 
(1, 2, 70),
(2, 3, 20),
(3, 4, 15),
(4, 5, 63),
(5, 6, 33),
(6, 7, 121),
(7, 8, 42);

\qecho 'Problem-1b'
--Formulate this query in RA SQL
--Find each triple (c, p, s) where c is the cname of a company, p is the pid of a person
--who earns the lowest salary at that company and knows at least someone who has Operating Systems skill, and s is the salary of p.
(SELECT w.cname, w.pid, w.salary
FROM worksFor w
JOIN knows k ON w.pid = k.pid1
JOIN personskill ps ON k.pid2 = ps.pid
WHERE ps.skill = 'OperatingSystems')
INTERSECT
(SELECT w2.cname, w2.pid, w2.salary
FROM worksFor w2
EXCEPT
SELECT w3.cname, w3.pid, w3.salary 
FROM worksFor w3
JOIN worksFor w4 ON w3.cname = w4.cname
WHERE w3.salary > w4.salary)

\qecho 'Problem-2b'
--Formulate this query in RA SQL
--Find the name, salary and city of each person who (a) lives in a city where no one has the Networks skill and 
--(b) earns the highest salary in his/her company.
((SELECT p.pname, w.salary, p.city
FROM person p
NATURAL JOIN worksfor w)
EXCEPT
(SELECT p1.pname, w1.salary, p1.city
FROM person p1
NATURAL JOIN worksfor w1
JOIN personskill pS ON p1.pid=pS.pid
WHERE pS.skill = 'Networks'))
INTERSECT
((SELECT p2.pname, w2.salary, p2.city
FROM person p2
NATURAL JOIN worksfor w2)
EXCEPT
(SELECT p3.pname, w3.salary, p3.city
FROM person p3
NATURAL JOIN worksfor w3
JOIN worksfor w4 ON w3.cname=w4.cname
WHERE w3.salary < w4.salary))

\qecho 'Problem-3b'
--Formulate this query in RA SQL
--Find each pair (c1, c2) of cnames of different companies such that
--no employee of c1 and no employee of c2 live in Chicago.
((SELECT DISTINCT w1.cname, w2.cname
FROM worksfor w1
JOIN worksfor w2 ON w1.cname <> w2.cname)
EXCEPT
(SELECT DISTINCT w3.cname, w4.cname
FROM worksfor w3
JOIN worksfor w4 ON w3.cname <> w4.cname
JOIN person p ON w3.pid=p.pid
WHERE p.city = 'Chicago'
UNION
SELECT DISTINCT w5.cname, w6.cname
FROM worksfor w5
JOIN worksfor w6 ON w5.cname <> w6.cname
JOIN person p1 ON w6.pid=p1.pid
WHERE p1.city = 'Chicago'))


\qecho 'Problem 12'
/*Create a materialized view CompanyKnownPerson such that, for each company,
the view returns the pid of people who are known by at least two different people (other than pid)
from the same company and earns more salary than them. Then test your view.*/
CREATE MATERIALIZED VIEW CompanyKnownPerson AS
SELECT DISTINCT w.pid
FROM knows k
JOIN knows k1 ON k.pid1 = k1.pid2 AND k.pid2 <> k1.pid1
JOIN knows k2 ON k.pid1 = k2.pid2 AND k.pid2 <> k2.pid1
JOIN worksfor w ON w.pid = k.pid1
JOIN worksfor w1 ON w.cname = w1.cname AND w1.pid = k1.pid1
JOIN worksfor w2 ON w.cname = w2.cname AND w2.pid = k2.pid1
WHERE k1.pid1 <> k2.pid1 AND w.salary > w1.salary AND w.salary > w2.salary;

SELECT *
FROM CompanyKnownPerson;

\qecho 'Problem 13'
/*Create a parameterized view SkillOnlyOnePerson (skill1 text) that returns pair of different persons pid1, 
pid2 such that
pid1 should have the skill identified by skill1 and pid2 should not have the skill identified by skill1. 
Note that pid2 should have at least one skill
Test your view for skill1 = 'WebDevelopement'*/
CREATE VIEW SkillOnlyOnePerson AS
SELECT DISTINCT s1.pid AS pid1, s2.pid AS pid2
FROM personSkill s1
JOIN personSkill s2 ON s1.pid <> s2.pid
WHERE s1.skill = 'WebDevelopment'
  AND s2.skill <> 'WebDevelopment';
  
SELECT *
FROM SkillOnlyOnePerson
ORDER BY pid2
 
\qecho 'Problem 14'
/*Let PC(parent: integer, child: integer) be a rooted parent-child tree. So a pair (n,m) in PC indicates that node n is a parent of node m.
The sameGeneration(n1, n2) binary relation is inductively defined using the following two rules:
If n is a node in PC, then the pair (n,n) is in the sameGeneration relation. (Base rule)
If n_1 is the parent of m1 in PC and n2 is the parent of m2 in Tree and (n1,n2) is a pair in the sameGeneration relation then (m1,m2) is a pair in the sameGeneration relation. (Inductive Rule)
Write a recursive view for the sameGeneration relation.
Test your view. */
WITH RECURSIVE sameGeneration AS (
    SELECT parent, parent AS child
    FROM PC
    UNION ALL
    SELECT p1.parent, p2.parent
    FROM sameGeneration p1
    JOIN PC p2 ON p1.child = p2.child
)
	
SELECT DISTINCT parent, child
FROM sameGeneration
ORDER BY parent, child;

\qecho 'Problem 15'
/*Suppose we have a rooted parent-child tree represented by the Hierarchy(parent: integer, child: integer, gold: integer)relation. Each tuple (n, m, p) in the Hierarchy relation signifies
that node n is the parent of node m, and m has earned p units of gold. Additionally, the Inheritance(m, p) binary relation describes the gold inheritance of each node m, considering both the
gold earned by m and any inheritance from their parent.
Assuming that the Hierarchy table represents a single linear tree where each person passes down their earned gold to the next generation, the Inheritance relation is defined by the following rules:
(a) Base Rule: If (n, m, p) is a node in the Hierarchy relation where the parent is missing, then the pair (m, p) is included in the Inheritance relation.
(b) Inductive Rule: If n1 is the parent of n2 in the Hierarchy relation, and p1 is the gold earned by n1 while p2 is the gold earned by n2, then the sum p3 of p1 and p2 represents the
total gold inheritance for n2. Thus, the pair (n2, p3) is added to the Inheritance relation.
Write a recursive view for the Inheritance relation
Test your view. */
WITH RECURSIVE CalculateInheritance AS (
    SELECT child_id, gold_accumulated
    FROM Hierarchy
    WHERE parent_id IS NULL
    
    UNION ALL
    
    SELECT h.child_id, ci.gold_accumulated + h.gold_accumulated
    FROM Hierarchy h
    JOIN CalculateInheritance ci ON h.parent_id = ci.child_id
)
SELECT *
FROM CalculateInheritance;


-- Connect to default database
\c postgres

-- Drop database created for this assignment
DROP DATABASE assignment2;