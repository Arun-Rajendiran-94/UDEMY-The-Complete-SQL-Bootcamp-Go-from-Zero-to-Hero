/*TOPIC 1 - INTRO TO SECTION

	1.SECTION OVERVIEW:
		a.Data types
		b.Primary and foreign keys
		c.Constraints
		d.CREATE
		e.INSERT
		f.UPDATE
		g.DELETE,ALTER,DROP
		
	2.We are first going to focus on learing a few theoretical concepts, such as choosing the correct data type for
	a Stored value and setting possible constraints on it

	3. We will also learn about primary and foreign keys 

*/

/*TOPIC 2- DATA TYPES

	1.Boolean
		i.T or F
	2.CHAR
		i.Char,VarChar and Text
	3.NUMERIC
		i.Int and Floating-point number
	4.TEMPORAL
		i.date,time,timestamp and interval

	5.UUID:
		i.Universally unique identifiers - algothrithmic unique code in order to make sure you have a unique identifier 

	6.Array
		i.Stores an array of strings,numbers,..etc.
	
	7.JSON

	8.Hstore: Key-Value pair

	9.Special types such as network address and geometric data.

1.When creating a database and tables , you should carefully consider which data types should be 
used for the data to be stored.

2.Review the documnetation to see limitation of data types:

3.For example:
	i.Imagine we want to store a phone number, should it be stored as numeric?
	ii.If so , what type of numeric?
	iii.Check documentation [PostgreSQL] for all available options .And decide which is 
		better.
			a.Based on the limitation , you may think it makes sense to store it as a 
			  BIGINT data type, but we should be really be thinking what is best for the 
			  situation
			  
			b.Why bother with numeric at all?
			
			c.We don't perform arithmetic with numbers, so it probably makes more sense as a 
			VARCHAR data type instead.
			
			d.In fact, searching for the best practice online "How to store a phone number on a SQL ?", you will discover its 
			  usually recommeded to store as a TEXT based data type due to a variety of issues.
					1.No arithmetic is performed
					2.Leading Zeros could cause issues, 7 and 07 treated same numerically, but are not the same
					  phone number.
			e.Remember there is no Phonenumber DATATYPE specially available in Postgres - Rather you can install
			  special lib designed to store Phone number in postgres.
			  
4.Also when creating a database and table , take your time to plan for longterm storage

5.Remember you can always remove historical info you've decided you aren't using,but you can't go back in 
  time to add in info.
  
* Always do google search for best practices
* Also read the documentation to find the full range of options[Datatype] available to store your data.

*/


-- ----------------------------------------------------
/*TOPIC 3 - PRIMARY KEYS AND FOREIGN KEYS
-- ----------------------------------------------------
A.PRIMARY KEY
	1.A primary key is a column or a group of columns used to identify a row uniquely in a table
		a.EXAMPLE :
			In our dvdrental database we saw customers had a unique[Distinct for every row], non-null[There must be a entry] customer_id column 
			as their primary key.

			Remember : Primary key column should be unique.
			
	2.Primary key are also imp since they allow us to easily discern[to notice] what columns shoule be used for joining tables
  		together.

	3.Example : SELECT * FROM customer;
		a.Column -'customer_id' is the primary key here identified by [PK] followed by data type
		b.Customer_id is unique for each row representing induvidual customer
			1.We cannot use "first_name" as a Primary key - since ppl can share same first name and its not unique
		c.It should be non-NULL , since there exist no customer without a customer_id

B.FORGEIN KEY 
	1.A foreign key is a field or group of fields in a table that uniquely identifies a row in another table.

	2.A foreign key is defined in a table that ref to the primary key of the other table.

	3.The table that contains the foreign key is called referencing table or child table.

	4.The table to which the foreign key references is called referenced table or parent table

	5.A table can have multiple foreign keys depending on its relationships with other tables.

	6.Recall in the dvdrental database payment table,each payment row had its unique payment_id(a primary key)
	and identified the customer that made the payment through the customer_id(a foreign key since it references the 
	customer table's primary key)
		a.Pgadmin will not tell you whether a column is a Foreign key or not on a simple query call.
			1.Navigate to Schema->public->Tables->Payment table->Constraints
				a.Here
					1.Payment_customer_id ==> FKEY
					2.Payment_id ==> PKEY
					3.payement_rental_id==>FKEY
					4.Payment_staff_id==>FKEY
				b.OR you can right click on the "Payment_customer_id" and select[Properties ->Columns] to know which columns customer_id is referrencing to.
				
					
		b.They are foreign key , because they are refrenced as a primary key in other table.
			1.Here customer_id is foreign to payment since it is primary to customer table
			2.Same holds for staff_id and rental_id
	7.VERY IMP :
		Now you may start to realize primary key and foreign key typically make good column choices for 
		Joining together two or more tables.

		-> Primary key basically is the combination of [ Unique + Not Null constraints]


1.When creating tables and defining columns , we can use constraints to define columns as being 
  a primary key , or attaching a foreign key relationship to another table.
*/

SELECT * FROM payment;

-- ----------------------------------------------------
/*TOPIC 4 - CONSTRAINTS
-- ----------------------------------------------------
1.Constraints are the rules enforced on data columns on table
2.These are used to prevent invalid data from being entered into the database
3.This ensures the accuracy and reliability of the data in the database.
4.Constraints can be divided into two main categories
	1.COLUMN CONSTRAINTS
		a.Constrains the data in a column to adhere to certain conditions
	2.TABLE CONSTRAINTS
		a.Applied to the entire table rather than to an individual column
5.The most common COLUMN CONSTRAINTS used:
	a.NOT NULL constraints
		i.Ensures that a column cannot have a NULL value
	b.UNIQUE constraint
		i.Ensures that all the values in the column are different
	c.PRIMARY KEY
		i.Uniquely identifies each row/records in a database table
	d.FOREIGN KEY
		i.Constraints data based on column in other tables.
	e.CHECK constraints
		i.Ensures that all values in a column satisfy certain conditions.
	f.EXCLUSION:
		Ensures that if any two rows are compared on the specified column or expression using 
		the specified operator,not all of these comparisions will return TRUE.

6.TABLE CONSTRAINTS
		Some Table constraints also use the same keywords that are used in the column constraints
	a.CHECK(condition)
		i.To check a condition when inserting or updating data
	b.REFERENCES
		i.To constrain the value stored in the column that must exist in a column in another table.
	c.UNIQUE(Column_list)
		i.Forces the values stored in the columns listed inside the parentheses to be unique
	d.PRIMARY KEY(column_list)
		i.Allows you to define the primary key that consist of multiple columns in a table.

*/

-- ----------------------------------------------------
/*TOPIC 5 - CREATE TABLE
-- ----------------------------------------------------
1.CREATE keyword is used to create a [table + Column ] in a SQL 

2.Full Gen Syntax:
	CREATE TABLE table_name(
	column_name DATA_TYPE column_constraint,
	column_name DATA_TYPE column_constraint,
	table_constratint table_constraint)
	) INHERITS existing_table_name;
		a.Use comma ',' to seperate out the columns
		b.Can provide table level constraint
		c.Incase if there exist any relationship with other table we can also inherit those existing tables.

3.CREATING TABLE and SETTING UP COLUMNS;

	a.Common Syntax:
		CREATE TABLE players(
		player_id SERIAL   PRIMARY_KEY,
		AGE       SMALLINT NOT NULL);
		
	b.SERIEL data-type:
		1.In postgresql , a sequece is a special kind of database obj that generates a 
		  sequence of integers
		2.A sequence is often used as the primary key column in a table.
		3.It will create a sequence obj and set the next value generated by the sequence as the 
		  default value for the column.
		4.It is perfect for a primary key , because it logs unique integers entried for you automatically
		upon insertion.
			a.Means as u insert more data into the table , you don't have to worry about providing unique ID 
			  everytime ,instead SERIAL is going to do that for you.
		5.If a row is later removed,the column with the SERIEL data type will not adjust[Will not reformate everything], marking the fact that a
		  row was removed from the sequence ,for example
		  	a.Previous : 1 2 3 4 5 6 7
			b.row removed : 1 2 3 5 6 7
				You know now row 4 was removed at some point.
		6.Diff Types of SERIAL Data types:
			a.SMALL SERIAL [2 bytes]
			b.SERIAL [4 bytes]
			c.BIG SERIAL[8bytes]
*/

-- 1.Create table [Table2] for database : 'LEARNING'
CREATE TABLE account (
	user_id SERIAL PRIMARY KEY,
	user_name VARCHAR(50) UNIQUE NOT NULL,
	password VARCHAR(50) NOT NULL,
	email VARCHAR(250) UNIQUE NOT NULL,
	created_on TIMESTAMP NOT NULL,
	last_login TIMESTAMP -- No constraints on last_login because it creates confusion for ppl who just did signup and logged first time.
);
	-- a.Remember we can run the table creation query for only one time.
		--i.When executing the same query again will result in ERROR -"relation Accont already exist."

--2.Create another table[Table2] for database :"LEARNING"
	CREATE TABLE job (
	job_id SERIAL PRIMARY KEY,
	job_name VARCHAR(50) UNIQUE NOT NULL
);

--3.Create a table that references both [Table1 ]account and [Table2]job.Kind of intermediary table.
	CREATE TABLE account_job(
 	user_id INTEGER REFERENCES account(user_id), --Foreign key reference
 	job_id INTEGER REFERENCES job(job_id),
	 hire_date TIMESTAMP
 );
 	--a.Here we are not using SERIAL data-type since we are not creating a primary key table instead just referencing the column in diff table.
	--b.Formate  "Current_table_Column_name DATATYPE FK_table_name(FK_column_name)"
		--i.This should create a FK reference in the current table
	--c.Once query is executed check Schema->table->Column->Constrains 
		--i.To confirm the presence of constraints

		
select * from account_job;

-- ----------------------------------------------------
/*TOPIC 6 - INSERT
-- ----------------------------------------------------

1.INSERT allows you to add in rows to a table .
2.General SYNTAX:
	INSERT INTO table (column1,column2,...)
	VALUES
		(value1,value2,...)
		(value1,value2,...)...,...;
		
3.SYNTAX for inserting values from another table 

	INSERT INTO table(column1,column2,...)
	SELECT column1,column2,...
	FROM another_table
	WHERE condition; --Condition when its 'True'

4.Keep in mind ,the inerted row values must match up for the table, including 'constraints'

5.SERIAL columns do not need to be provided a value

*/

--1 .Inserting rows in 'account' table
INSERT INTO account(user_name,password,email,created_on)
VALUES
('jose','password','jose@mail.com',CURRENT_TIMESTAMP);

SELECT * from account;


--2.Inserting rows in 'jobs' table
INSERT INTO job(job_name)
VALUES ('Astronaut','president');
INSERT INTO job(job_name)
VALUES ('President');

SELECT * FROM job;

--3.Inserting rows to 'account_job' - Intermediary table that has columns of Job and account table as FK

INSERT INTO account_job(user_id,job_id,hire_date)
VALUES (1,1,CURRENT_TIMESTAMP);

SELECT * FROM account_job;

		--3.a : If you try to insert data into account_job table which doesn't exist in job,account table . You will get a error

		 			INSERT INTO account_job(user_id,job_id,hire_date)
					VALUES (10,10,CURRENT_TIMESTAMP); -- Job_id[FK],user_id [FK] provided does not exist.

-- ----------------------------------------------------
/*TOPIC 7 - UPDATE
-- ----------------------------------------------------
1.The UPDATE keyword allows for the changing of values of the column in a table.
2.SYNTAX
	
	UPDATE table_name
	SET column1=value1,
	 column2=value2,....
	WHERE 
	 condition;
3.EXAMPLE:
	UPDATE account
	SET last_login=CURRENT_TIMESTAMP
	WHERE last_login is NULL;

		->If there exist any NULL value at the last_login column - go ahead and update it to Current timestamp value.

	3.a - To override all the records without restricting it on a condition .Remove ' WHERE '
				UPDATE account
	            SET last_login=CURRENT_TIMESTAMP

4.To Update based on another column of same table
	UPDATE account 
	SET last_login=created_on

5.Using another table's values(UPDATE join)
	UPDATE TableA
	SET original_col=TableB.new_col
	FROM tableB
	WHERE tableA.id=TableB.id
	⚠️--> We don't use JOIN keyword here 

6.Return affected rows
	-We don't want to use SELECT * FROM table query everytime after we make an update.
	UPDATE account
	SET last_login=created_on
	RETURNING account_id,last_login

*/

SELECT * FROM account_job;

--1.Update last_login and return the affect row value.
UPDATE account
SET last_login=CURRENT_TIMESTAMP
RETURNING last_login;

--2.To update based on other column of same table.
UPDATE account
SET last_login=created_on
WHERE user_id=1
RETURNING created_on,last_login;
	
--3.Update based on records of two tables.

UPDATE account_job --Update table A
SET hire_date=account.created_on --Target column of tableA to be updated based on columns in tableB
FROM account --TableB
WHERE account_job.user_id=account.user_id --To Filter out which rows of data to be targetted for update.
RETURNING account_job.hire_date,account.created_on ;
		

-- ----------------------------------------------------
/*TOPIC 8 - DELETE 
-- ----------------------------------------------------
1.DELETE clause is used to remove rows from a table.

2.Example:
	DELETE FROM table
	Where row_id=1;

3.We can delete rows based on their presence in other tables
	Example[DELETE Join]:	
			DELETE FROM tableA
			USING tableB
			WHERE tableA.id=tableB.id
4.We can delete all rows from a table
	Example:
		DELETE FROM table
5.Similar to UPDATE command , you can also add in a RETURNING call to return rows that were
  removed

*/

--1
SELECT * FROM job;

--Add new job
INSERT INTO job(job_name) --Since Job_id is a Primary key
VALUES ('Cowboy');

--DELETE new job
DELETE FROM job
WHERE job_name='Cowboy'
RETURNING job_id,job_name;


/*DELETE FROM job
USING account_job
WHERE job.job_id != account_job.job_id*/


-- ----------------------------------------------------
/*TOPIC 9 - ALTER TABLE 
-- ----------------------------------------------------
1.ALTER clause allows for changes to an existing table structure,
such as :
	a.Adding , dropping,or renaming columns
	b.Changing a column's data type
	c.Set DEFAULT values for a column
	d.Add CHECK constraints
	e.Rename table.

	ALTER clause as lots of usecases.

2.GENERAL SYNTAX
	a. Add column
	   ALTER TABLE table_name
	   ADD COLUMN new_col TYPE

	 b.Remove column
	 	ALTER TABLE table_name
		DROP COLUMN col_name

     c.Alter constraints
	 	ALTER TABLE table_name
		ALTER COLUMN col_name
		SET DEFAULT value
		     -- [or] DROP default value [Or] SET/DROP NOT NULL
			 -- ADD CONSTRAINT constraint_name

!!!!! -> Its hard to remember all the ALTER commands availble - its always adviced 
to visit the documentation for POSTGRES to refer all possible ALTER commands available.

*/

--1.CREATE NEW TABLE
CREATE TABLE information(
info_id SERIAL PRIMARY KEY,
title VARCHAR(500) NOT NULL,
person VARCHAR(50) UNIQUE NOT NULL
)

--2 RENAME the table using ALTER
ALTER TABLE information
RENAME TO new_info;

--3 RENAME the COLOUMN
ALTER TABLE new_info
RENAME COLUMN person TO people;

--4 INSERT data into the table to verify ALTER - CONSTRAINT func
INSERT INTO new_info(title)
VALUES('some new title');
	--You will get error that 'person' column should be NOT NULL .
	--Now we need to ALTER the constraint of the table and remove NOT NULL
ALTER TABLE new_info
ALTER COLUMN people
DROP NOT NULL;


-- 5 - Check new_info table to see all ALTER queries are executed successfully
SELECT * FROM new_info;

-- ----------------------------------------------------
/*TOPIC 10 - DROP TABLE 
-- ----------------------------------------------------
1.DROP allows for the complete removal of a column in a table

2.In postgreSQL this will also automatically remove all of its indexes and constraints
involving the column.
	a.Removes constraints like - NOT NULL , CHECK , UNIQUE constraints ..etc

3.However, it will not remove columns used in views, triggers, or stored procedures 
without the additional CASCADE clause.
	a.With CASCADE clause we can remove the column and their associated dependencies.
		

	a.General Syntax:
 		ALTER TABLE table_name
 		DROP COLUMN column_name

	b.To remove all dependencies
		ALTER TABLE table_name
		DROP COLUMN column_name CASCADE;

			--> Essentially cascading  that removal to all those dependencies.

			
4.Check for existence of column first to avoid error
	ALTER TABLE table_name
	DROP COLUMN IF EXIST col_name

5.DROP multiple column
	ALTER TABLE table_name
	DROP COLUMN col_name1,
	DROP COLUMN col_name2

*/

SELECT * FROM new_info;

--1.DROP people column from new_info

	ALTER TABLE new_info
	DROP COLUMN IF EXISTS people;
		-- If there exist no 'people' column in the table 'new_info' , then ALTER command will be skipped.

-- ----------------------------------------------------
/*TOPIC 11 - CHECK CONSTRAINTS 
-- ----------------------------------------------------
1.The CHECK constraints allows us to create more customized constraints that adhere to a certain condition

2.Such as making sure all inserted integer values fall below a certain threshold-3.SYNTAX:
	CREATE TABLE example(
	ex_id SERIAL PRIMARY KEY,
	age SMALLINT CHECK(age>21),
	parent_age SMALLINT CHECK(parent_age>(age+18))
	);
*/
--1.Adding table with a constraint
CREATE TABLE employees(
emp_id SERIAL PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
birthdate DATE CHECK (birthdate>'1900-01-01'),
hire_date DATE CHECK (hire_date>birthdate),
salary INTEGER CHECK (salary>0)
);

--2.Insert values into the employees table.
	--a.Throws error due to check constraint violation.
		INSERT INTO employees
		(first_name,
		 last_name,
		 birthdate,
		 hire_date,
		 salary)
		VALUES ('arun',
		'rajendiran',
		'1890-01-10',
		'2010-12-1'
		,2100);

	--b.Works correctly 
		INSERT INTO employees
		(first_name,
		 last_name,
		 birthdate,
		 hire_date,
		 salary)
		VALUES ('arun',
		'rajendiran',
		'1990-01-10',
		'2010-12-1'
		,2100);

SELECT * from employees;

/* Intresting thing to note here if you see 'emp_id' column in the employees table, you can see that entry is made as '2'
 this is because - Postgres takes into to account of Failed query [a.] as count 1 [ SERIAL PRIMARY KEY]
 , so for every entry pass/failed into employees table is updated in emp_id column.*/