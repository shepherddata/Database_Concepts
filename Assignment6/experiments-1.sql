/* --------------------------------- B561 Assignment 6, Fall 2023 ---------------------------------*/


/* --------------------------------- Create tables ---------------------------------*/
DROP TABLE IF EXISTS Person;
CREATE TABLE Person(pid integer,
                    pname text,
                    primary key (pid));

DROP TABLE IF EXISTS Company;
CREATE TABLE Company(cname text,
                     headquarter text,
                     primary key (cname));

DROP TABLE IF EXISTS worksFor;
CREATE TABLE worksFor(pid integer,
                      cname text,
                      salary integer,
                      primary key (pid),
                      foreign key (pid) references Person (pid),
                      foreign key (cname) references Company(cname));


/* --------------------------------- Insert into Company (run this only once) ---------------------------------*/
INSERT INTO Company VALUES
     ('Apple', 'Cupertino'),
     ('Amazon', 'Seattle'),
     ('Google', 'MountainView'),
     ('Netflix', 'LosGatos'),
     ('Microsoft', 'Redmond'),
     ('IBM', 'NewYork'),
     ('ACM', 'NewYork'),
     ('Yahoo', 'Sunnyvale'),
     ('Adobe','Georgia'),
     ('Nvidia','Austin'),
     ('Splunk','Pittsburgh'),
     ('Databricks','Seattle'),
     ('Salesforce','Indianapolis'),
     ('RedHat','Redmond'),
     ('Stripe','LosGatos');


/* --------------------------------- Populate the tables with random data ---------------------------------*/

CREATE OR REPLACE FUNCTION insertNewRecords(recSize int)
RETURNS VOID AS 
$$ 

-- Delete existing records
 DELETE FROM worksFor;
 DELETE FROM Person;
 
-- Generate random values for the Person Table
INSERT INTO Person (pid,pname) 
   SELECT
   *,(ARRAY['Jake','John','Tim','Bob','O.J','Chris', 'Rock','Fred','Seema','Nirma',
			'Oscar','Michael','Craig','Simpson','Lata','Will' ,'Smith','Bruce','Wayne',
		    'Luffy','Zoro','Sanji','Nami','Chopper','Usopp','Brook','Robin','Franky',
		    'Yamato','Shanks','Kaido','Linlin','Teach','Link','Dante'])
			[floor(random() * (34) + 1) :: int]
   FROM generate_series(1001,1001 + recSize,1);

-- Generate random values for the worksFor Table
INSERT INTO worksFor
   SELECT p.pid,
   (ARRAY(SELECT cname FROM company))[floor(random() * (14) + 1) :: int],
   floor(random()*(85000 - 20000)) :: int
   from Person p;

$$ LANGUAGE SQL;


/* --------------------------------- Explanation ---------------------------------*/


-- Clears and Inserts New Records in Person and worksFor
select * from insertNewRecords(10000); -- 1000, 10000

-- View records
select * from Person;
select * from worksFor;

-- Test your Indexes 
-- create index ...
DROP INDEX worksFor_pid_index

-- Without indexes
explain analyze select pid, cname
				from worksFor where salary between 20000 and 30000;

CREATE INDEX worksFor_pid_index ON worksFor USING hash (pid);



-- https://www.postgresql.org/docs/current/sql-explain.html
explain analyze select pid, cname
				from worksFor where salary between 20000 and 30000;
				-- test across different values for s1 and s2



explain analyze select pid, pname
				from Person where pid in (select pid from worksFor where cname = 'Apple');
				-- test across different cnames

-- use this command to clear your cache after running a trial
VACUUM;
-- https://www.postgresql.org/docs/current/sql-vacuum.html

/* --------------------------------- Helper Functions ---------------------------------*/

create or replace function 
BinaryRelationOverIntegers(n int, l_1 int, u_1 int, l_2 int, u_2 int) 
returns table (x int, y int) as
$$
   select floor(random() * (u_1-l_1+1) + l_1)::int as x, 
          floor(random() * (u_2-l_2+1) + l_2)::int as y
   from   generate_series(1,n);
$$ language sql;


create or replace function 
FunctionOverIntegers(n int, l_1 int, u_1 int, l_2 int, u_2 int) 
returns table (x int, y int) as
$$
   select x, floor(random() * (u_2-l_2+1) + l_2)::int as y
   from   generate_series(l_1,u_1) x order by random() limit(n);
$$ language sql;


create or replace function 
SetOfIntegers(n int, l int, u int)
returns table (x int) as
     $$  
        select floor(random() * (u-l+1) + l)::int as x 
        from   generate_series(1,n) 
        group by (x) order by 1;
$$ language sql;

create or replace function 
makeS (n integer)
returns void as
$$
begin 
    drop table if exists S;
    create table S (x int);
    insert into S select * from SetOfIntegers(n,1,n);
end;    
$$ language plpgsql;


-- Generate relation P
CREATE OR REPLACE FUNCTION GenerateP(n INT, l INT, u INT)
RETURNS TABLE (a INT)
AS $$
BEGIN
    RETURN QUERY SELECT * FROM SetOfIntegers(n, l, u);
END;
$$ LANGUAGE plpgsql;

-- Generate relation S
CREATE OR REPLACE FUNCTION GenerateS(n INT, l INT, u INT)
RETURNS TABLE (b INT)
AS $$
BEGIN
    RETURN QUERY SELECT * FROM SetOfIntegers(n, l, u);
END;
$$ LANGUAGE plpgsql;

-- Generate relation R
CREATE OR REPLACE FUNCTION GenerateR(n INT, l1 INT, u1 INT, l2 INT, u2 INT)
RETURNS TABLE (a INT, b INT)
AS $$
BEGIN
    RETURN QUERY SELECT * FROM BinaryRelationOverIntegers(n, l1, u1, l2, u2);
END;
$$ LANGUAGE plpgsql;


select makeS(1000000);
explain analyze select distinct x from S;
explain analyze select distinct x from S order by 1;

select makeS(10000000);
explain analyze select x from S group by x;

explain analyze select x from S group by x order by 1;

VACUUM