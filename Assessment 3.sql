/* -----------------------------
FINAL ASSESSMENT
------------------------------*/
SELECT * FROM teacher;
--1.CREATE TABLES 
CREATE TABLE teacher (
    teacher_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL UNIQUE,
    last_name VARCHAR(50) NOT NULL UNIQUE,
    homeroom_number INTEGER NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(100)  CHECK (email ILIKE '%@%'),
    phone VARCHAR(12) NOT NULL CHECK (phone ILIKE '___-___-____'),
    UNIQUE (email),
    UNIQUE (phone)
);

CREATE TABLE student (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL UNIQUE,
    last_name VARCHAR(50) NOT NULL UNIQUE,
    homeroom_number INTEGER NOT NULL UNIQUE,
    graduation_year VARCHAR(4) NOT NULL UNIQUE CHECK(graduation_year LIKE '____' ),
	email VARCHAR(100)  CHECK (email ILIKE '%@%'),
    phone VARCHAR(12) NOT NULL CHECK (phone ILIKE '___-___-____'),
    UNIQUE (email),
    UNIQUE (phone)
);

ALTER TABLE student
DROP CONSTRAINT student_email_check;


--2.INSERT VALUES INTO COLUMNS
INSERT INTO teacher (first_name,last_name,homeroom_number,department,email,phone)
VALUES ('jonas','Salk',5,'Biology','jsalk@school.org','777-555-4321');

INSERT INTO student (first_name,last_name,homeroom_number,graduation_year,email,phone)
VALUES ('Mark','Watney',5,2035,'','777-555-4321');

INSERT INTO student(first_name,last_name, homeroom_number,phone,graduation_year)VALUES ('Ma','Way',6,'775-558-1234',1035);
select * from student;

--3.USING UPDATE on Student record.
UPDATE  student
SET first_name='Raj',
last_name='Sunder'
WHERE student_id=5;
