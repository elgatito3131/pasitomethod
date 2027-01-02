-- this file is SQL. two dashes make a comment

-- ✅ STEP 4: make a table. its name is cases. it has two columns: name (text) and days (int)
-- the same shape, with cats (only to look at):
--     CREATE TABLE cats (
--         name text,
--         age int
--     );

-- ✅ STEP 5: run this file in the terminal. PostgreSQL reads it and makes the table
--     psql -d cases_office -f cases.sql
--     d = database (cases_office, with _ )   f = file (cases.sql)

-- ✅ STEP 6: put two cases in the table: Juanchito, 4 days, and Ana, 30 days
-- the same shape, with cats (only to look at):
--     INSERT INTO cats VALUES ('Luna', 3);

-- ✅ STEP 6, last part: delete the old table first
--
-- WHY? the table already has Juanchito. if you run this file again, you get:
--     Juanchito 4
--     Juanchito 4     <- two times!
--     Ana 30
--
-- so each run must do 3 things, from top to bottom:
--     1. delete the old table     DROP TABLE      (you have it)
--     2. make a new, empty table  CREATE TABLE    (you have it)
--     3. put the two cases in     INSERT INTO     (you have it)
--
-- the same shape, with cats (only to look at):
--     DROP TABLE IF EXISTS cats;
--     IF EXISTS = only if there is one. if not, no error

-- ✅ STEP 7: run this file again, in the terminal
--     psql -d cases_office -f cases.sql
-- you must see 4 lines:
--     DROP TABLE
--     CREATE TABLE
--     INSERT 0 1
--     INSERT 0 1

-- ✅ STEP 8: read all the cases
-- WHY? this is how the app gets the cases, to show them on the page
-- the same shape, with cats (only to look at):
--     SELECT * FROM cats;
--     SELECT = show me     * = all the columns     FROM = from this table

-- ✅ STEP 9: give each case a number
-- go up to CREATE TABLE cases( . add a new line under it, above name text
-- WHY? two people can have the name Ana. the number says which Ana
-- the same shape, with cats (only to look at):
--     CREATE TABLE cats (
--         id int PRIMARY KEY,      <- the new line
--         name text,
--     PRIMARY KEY = each number is there only one time, and it is never empty
-- don't run the file yet

-- ✅ STEP 10: give Juanchito the number 1, and Ana the number 2
-- go up to the two INSERT lines. put the number first
-- WHY? the table has 3 columns now: id, name, days. the values go in the same order
-- the same shape, with cats (only to look at):
--     INSERT INTO cats VALUES (1, 'Luna', 3);
-- don't run the file yet

-- ✅ STEP 11: run the file, in the terminal
--     psql -d cases_office -f cases.sql
-- you must see the table with 3 columns:
--      id |   name    | days
--       1 | Juanchito |    4
--       2 | Ana       |   30

-- ✅ STEP 12: make a second table, for the officers. an officer works on the cases
-- its name is officers. it has two columns: id (the primary key) and name
-- WHY? one officer has many cases. so you write the officer one time, in a table for officers
-- it is above cases, because SQL runs from top to bottom, and cases needs officers

-- ✅ STEP 13: delete the old officers table too, so you can run the file many times
-- WHY? it is the same idea as step 6. without it, the second run says: officers already exists

-- ✅ STEP 14: put two officers in the officers table: 42 is Rosa, and 21 is Luis
-- write the two lines above INSERT INTO cases
-- WHY above? soon each case says who its officer is, so the officers must be there first
-- you made this shape before, in steps 6 and 10

-- ✅ STEP 15: say which officer has each case. add the column officer_id
-- like this, with cats:     owner_id int REFERENCES owners(id)
-- REFERENCES = the number must be in the other table. this is a foreign key

-- ✅ STEP 16: give each case its officer: Juanchito has Rosa (42), and Ana has Luis (21)
-- put the officer's number at the end
-- like this, with cats:     INSERT INTO cats VALUES (1, 'Luna', 2);

-- ✅ STEP 17: run the file, in the terminal:     psql -d cases_office -f cases.sql
-- you must see a new column, officer_id, with 42 and 21

-- ✅ STEP 18: show each case with the name of its officer. write a new SELECT
-- like this, with cats:     SELECT cats.name, owners.name FROM cats JOIN owners ON cats.owner_id = owners.id;
-- JOIN = put the two tables together. ON = the two numbers that must be the same
-- cats.name = the name in the table cats. you need the table, because the two tables have a name

-- ✅ STEP 19: run the file, in the terminal:     psql -d cases_office -f cases.sql
-- you must see, at the end:
--     Juanchito | Rosa
--     Ana       | Luis

-- ✅ STEP 20: make two columns from the column "name": first_name and last_name. go to CREATE TABLE cases
-- WHY? soon you search by last name, so the last name needs its own column
-- you made this shape in step 4. the name of the column is first, and then its type (Java does the opposite)

-- ✅ STEP 21: give Juanchito the last name Hernandez, and Ana the last name Lopez. change the two INSERT lines of cases
-- the values go in the same order as the columns: the last name is after the first name

-- ✅ STEP 22: add two more cases: 3 is Melissa Fernandez, with Rosa, and 4 is Ana Hernandez, with Luis
-- WHY? now two people are Ana, and two people are Hernandez. the search must find the right person
-- you made this shape in step 16. the officer is a number

-- ✅ STEP 23: your join (step 18) asks for the old column "name" of cases. change it: show the first name and the last name
-- WHY? when a column changes, each line that uses it must change too
-- the table officers did not change, so the officer's name is the same

-- ✅ STEP 24: run the file, in the terminal:     psql -d cases_office -f cases.sql
-- you must see 4 cases, each with its officer:
--     Hernandez | Juanchito | Rosa
--     Lopez     | Ana       | Luis
--     Fernandez | Melissa   | Rosa
--     Hernandez | Ana       | Luis

-- ✅ STEP 26: show only the cases with the last name Hernandez. write a new SELECT under your join
-- like this, with cats:     SELECT * FROM cats WHERE color = 'black';
-- WHERE = only the rows where this is true. SQL uses one = to compare (Java uses ==)

-- ✅ STEP 27: run the file, in the terminal:     psql -d cases_office -f cases.sql
-- you must see, at the end, only Juanchito Hernandez and Ana Hernandez

-- ✅ STEP 28: make your search like a Java method. its name is find_cases, and it gets one input: the last name. change the SELECT of step 26
-- like this, with cats:     PREPARE find_cats(text) AS SELECT * FROM cats WHERE color = $1;
-- PREPARE = keep this search, and run it later. (text) = the type of the input. $1 = the first input

-- ✅ STEP 29: call your search with the last name Hernandez. write it under your PREPARE
-- like this, with cats:     EXECUTE find_cats('black');
-- EXECUTE = run it now, with this input. it is like when you call a method in Java

-- ✅ STEP 30: run the file, in the terminal:     psql -d cases_office -f cases.sql
-- you must see the line PREPARE, and then the same two people: Juanchito Hernandez and Ana Hernandez

-- ✅ STEP 31: your search gets a second input: the first name. change your PREPARE in two places: the types, and the end
-- like this, with cats:     WHERE color = 'black' AND age = 3
-- AND = the two must be true, like && in Java. $1 is the first input, so what is the second?

-- ✅ STEP 32: call the search with two inputs: Hernandez and Ana. change your EXECUTE line
-- it is like a Java method with two parameters: the same order, and a comma between them

-- ✅ STEP 33: run the file, in the terminal:     psql -d cases_office -f cases.sql
-- you must see, at the end, only one person: Ana Hernandez. Ana Lopez is not there

-- ✅ STEP 34: now the user writes only the last name. call the search one more time, with NULL and Hernandez. the first name is your first input. write it under your EXECUTE
-- NULL = empty, no value, like null in Java. it is not a text, so it has no ' '
-- you want to see all the people with the last name Hernandez

-- ✅ STEP 35: run the file, in the terminal:     psql -d cases_office -f cases.sql
-- the last table shows (0 rows), and this is wrong: you want the two Hernandez
-- WHY? in Java, null == null is true. in SQL, = NULL is never true, so first_name = NULL finds no person

-- ✅ STEP 36: fix the search. a row is good when the first input is empty OR the first name is the same. change your PREPARE
-- like this, with cats:     SELECT * FROM cats WHERE owner_id IS NULL;     <- the cats with no owner
-- IS NULL = it is empty. OR = one of the two is true, like || in Java
-- put ( ) around the two parts of the OR, because AND goes before OR, like in Java

-- ✅ STEP 37: run the file, in the terminal:     psql -d cases_office -f cases.sql
-- the call with null must show Juanchito Hernandez and Ana Hernandez. the call with Ana must show only Ana Hernandez
-- if you see Ana Lopez in one of the calls, the ( ) are not there
-- this was a real interview question, and you wrote the answer. PART 1 is done

-- ✅ STEP 38: start Git in this folder. in the terminal:     git init
-- WHY? Git keeps each version of your work, so you can always go back
-- then look at your files:     git status     (red = Git doesn't keep it yet)

-- ✅ STEP 39: choose the files that you want to save. in the terminal:     git add cases.sql steps.txt
-- then look again:     git status     (green = ready for the commit)

-- ✅ STEP 40: save this version. first add the files again, because I wrote this step in them:     git add cases.sql steps.txt
-- then, with a message in your own words. like this, with cats:     git commit -m "add the cats table and the search by color"
-- commit = one saved version. -m = the message: what you did
-- then look at it:     git log --oneline

-- ✅ STEP 41: send your saved version to GitHub. first connect the folder:     git remote add origin https://github.com/elgatito3131/pasitomethod.git
-- then send it:     git push -u origin main
-- origin = the short name of the GitHub address. push = send your commits there

-- ================ THE CODE ================

DROP TABLE IF EXISTS cases;
DROP TABLE IF EXISTS officers;

CREATE TABLE officers(
id int PRIMARY KEY,
name text
);

CREATE TABLE cases(
    id int PRIMARY KEY,
    first_name text,
    last_name text,
    days int,
    officer_id int REFERENCES officers(id)
);

INSERT INTO officers VALUES (42, 'Rosa');
INSERT INTO officers VALUES (21, 'Luis');

INSERT INTO cases VALUES (1,'Juanchito', 'Hernandez',4,42);
INSERT INTO cases VALUES (2,'Ana', 'Lopez',30,21);
INSERT INTO cases VALUES (3,'Melissa', 'Fernandez',12,42);
INSERT INTO cases VALUES (4,'Ana', 'Hernandez',9,21);

SELECT cases.last_name, cases.first_name, officers.name AS officers_name
FROM cases JOIN officers ON cases.officer_id = officers.id;

SELECT * FROM cases WHERE first_name = 'Ana';

PREPARE find_cases(text, text) AS SELECT * FROM cases WHERE ($1 IS NULL OR first_name = $1) AND last_name = $2;

EXECUTE find_cases(null,'Hernandez');










-- Count all cases.
SELECT COUNT(*) AS total_cases FROM cases;
-- Count cases by last name.
SELECT last_name, COUNT(*) AS total_cases FROM cases GROUP BY last_name;
-- Find the five most common last names.
SELECT last_name, COUNT(*) AS total_cases FROM cases WHERE last_name IS NOT NULL GROUP BY last_name ORDER BY total_cases DESC, last_name LIMIT 5;
-- Count cases with no last name.
SELECT COUNT(*) AS cases_without_last_name FROM cases WHERE last_name IS NULL;
-- Count cases with no first name.
SELECT COUNT(*) AS cases_without_first_name FROM cases WHERE first_name IS NULL;

-- Count cases missing a first or last name.
SELECT COUNT(*) AS cases_with_missing_names FROM cases WHERE first_name IS NULL OR last_name IS NULL;
-- Count cases where both names are missing.
SELECT COUNT(*) AS cases_missing_both_names FROM cases WHERE first_name IS NULL AND last_name IS NULL;
-- Count cases where both first and last names are present.
SELECT COUNT(*) AS cases_with_both_names FROM cases WHERE first_name IS NOT NULL AND last_name IS NOT NULL;
