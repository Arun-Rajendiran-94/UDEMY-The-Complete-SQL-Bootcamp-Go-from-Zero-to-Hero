/*--------------------------------------
TOPIC 1 - CONDITIONAL EXPRESSIONS AND PROCEDURES
--------------------------------------

1.SECTION OVERVIEW:
	a.CASE
	b.COALESCE
	c.NULLIF
	d.CAST
	e.Views
	f.Import and Export functionality.

	These keywords and functions will allows us to add logic to our commands and workflows in SQL

*/

/*--------------------------------------
TOPIC 2 - CASE
--------------------------------------
1.We can use the CASE statment to only execute SQL code when certain conditions are met

2.This is very similar to IF /ELSE statements in other programming lang

3.There are two main ways to use a CASE statement , either a 
	a.GENERAL CASE 
	b.CASE EXPRESSION.

4.Both methods can lead to the same results.

5.GENERAL CASE:
		a.Unlike 'CASE EXPRESSION' which restricts checking if the values are equal or not 'equality check'
			'GENERAL CASE' allows you to check multiple conditions 'add/sub/inbetween/> /<..etc' on the values
			 induvidually or uniquely.
		b.GENERAL CASE is more FLEXIBLE than 'CASE EXPRESSION'
	5.1: CASE
		   WHEN condition1 THEN result1
		   WHEN condition2 THEN result2
		   ELSE some_other_result
	      END;

    5.2: EXAMPLE :

	  Table:
      	a --<Column
	  ----
	    1
		2
		
		   SELECT a , --a is column of a table
		   CASE
		    	WHEN a=1 THEN 'one' 
			    WHEN a=2 THEN 'two'
                ELSE 'other'
		    END  AS LABEL --Using 'Alias'
		    FROM test;

				i-Meaning when instance of the column 'a' is 1 then return a string 'one'
				ii-Same goes for instance of column 'a' is 2
				iii-Here on output a new column is created with the column name 'case' and the result
				    string 'one' & 'two' is written there based on the instanace of the column 'a'.
				     [a]. Incase if u want you can rename the 'case' column using AS 'alias'
7: CASE EXPRESSION:
	The case expression syntax first evaluates an expression then compares the result 
	with each value in the WHEN clauses sequentially.
		1-Evaluates one expression and checks possible values equal to that expression
		2-Useful to check if something is equal or equality check
		3- "REMEMBER" - Ofter the expression here is just a COLUMN call , like in the example 
		    Expression just calls the column.

	7.1 :SYNTAX
		CASE expression
			WHEN value1 THEN result 1
			WHEN value2 THEN result 2
			ELSE some_other_result
		END

			1.You can see expression right next to CASE that needs to be evaluated first 
			2.You can see the WHEN clause has 'value' presence check rather than checking 
			  for a condition like in 'GENERAL CASE'

	7.2 :EXAMPLE :
			SELECT a,
			CASE a 
				WHEN 1 THEN 'one'
				WHEN 2 THEN 'two'
				ELSE 'other'
			END 
			FROM test,
	
*/

SELECT * FROM customer;

--1.GENERAL CASE 
SELECT customer_id,
CASE 
	WHEN customer_id  BETWEEN 1 AND 100 THEN 'Premium'
	WHEN (customer_id<=200) THEN 'Economy Plus'
	ELSE 'Economy' 	
END AS customer_class
FROM customer;


--2.CASE EXPRESSION [Equality check]
SELECT customer_id,
CASE customer_id --Expression [ here its just a simple column call]
	WHEN 1 THEN 'Winner' --Since the expression [Customer_id ] is provided you no longer have to mention [Customer_id=1] in WHEN
	WHEN 2 THEN '2nd place'
	WHEN 3 THEN '3rd place'
	ELSE 'Losers'
END AS Lottery_results
FROM customer;

	-- "CASE EXPRESSION" saves lot of time , since you don't have to mention the condition like [Customer_id=1 ,customer_id=2] , simply you can provide the value alone.

--3.Perform operation on the result 'CASE' table
SELECT 
SUM(CASE rental_rate
	WHEN  0.99 THEN 1
	ELSE 0
END) AS bargain, --Remember to put the colon ',' to display the upcoming query in a seperate table.

SUM(CASE rental_rate
	WHEN  2.99 THEN 1
	ELSE 0
END) AS regular,

SUM(CASE rental_rate
	WHEN  4.99 THEN 1
	ELSE 0
END) AS premium
FROM film;


/*--------------------------------------
TOPIC 3 - COALESCE (co-al-es)
--------------------------------------
1.THe COALESCE function accepts an unlimited number of arguments, it returns the first argument that is not null.
  if all arguments are null, the COALESCE func will return null.

	COALESCE(arg_1,arg_2,.....arg_n)

2.EXAMPLE 
	a.SELECT COALESCE(1,2)
		result: 1
	b.SELECT COALESCE(NULL,2,3)
		result: 2

3. COALESCE func becomes useful when querying a table that contains null values and 
	substituting it with another value.

	Example: Product table
	
		item	price	discount
		 A		100		20					
		 B		300		null  --COALESCE helps in replacing 'null' values with '0'
		 C		200		10

	 Query:
	 	WRONG ❌:
		 	SELECT item,(price-discount)AS final from product;

			 item	final
			  A		80	
			  B		null [300-null]
			  C		190

		CORRECT✅️:
			SELECT item, (price-COALESCE(discount,0)) AS final FROM product;
	 	   
			 item	final
			  A		80	
			  B		300 [300-0]
			  C		190

			 --Here COALESCE 
			 	1.Checks first item - its not null '80' so returns it
				2.Check Second item - COALESCE finds the 'Null' so replaces the NULL value with '0'
				3.Checks third item - its '130' so returns the non-null value

4.keep the COALESE func in mind in case you encounter a table with null values, that you want to perform 
  operations on!
    SYNTAX:
	  COALESE(column_name, value_to_replace)
	  		1.Place the column_name where you need to find the 'NULL'value
			2.Replace those 'NULL' value with the value provided on the Right ('value to replace')


*/

/*--------------------------------------
TOPIC 4 - CAST 
--------------------------------------
1.CAST operator let's you convert from one data type into another
2.Keep in mind:
	Not every instance of a data type can be CAST to another data type,it 
	must be reasonable to convert the data , for example '5' to an integer will
	work,'five' to an integer will not work
	
3.Two ways 
	3.1 SYNTAX for CAST function
		SELECT CAST('5' AS INTEGER)

	3.2🚨 postgreSQL CAST operator
		SELECT '5' :: INTEGER

			-> Here [3.2] is a short hand for a CAST function call [3.1] , it is a special feature for PostgreSQL
			
4.Keep in mind you can then use this in a SELECT query with a column name instead of a single instance.
	SELECT CAST(date AS TIMESTAMP) FROM table;
		->If the date column in table set initally to 'STRING' you can CAST it to 'TIMESTAMP'

  */

--1.Single instance

	 --Normal CAST fuction
 		SELECT CAST ('5' AS INTEGER) AS new_int ; 
 
 	--🚨[PostgreSQL specific] Specialized / Short-hand Operator.
 		SELECT  '5' :: INTEGER;
 		SELECT  1960:: VARCHAR;


--2.CAST function on a Table
		SELECT CHAR_LENGTH(CAST(inventory_id AS VARCHAR)) FROM rental;

	--a.We are casting the integer value to String 
	--b.After casting to String , we are finding the length of the string [Basically counting the total digit ]
	
-- Please visit SQL documentation , to learn about various functions available for STRING .


/*--------------------------------------
TOPIC 5 - NULLIF
--------------------------------------
1.The NULLIF func takes in 2 inputs and returns NULL if both are equal, otherwise it returns 
the first argument passed.
	a. NULLIF(arg1,arg2)
2.Example :
	a.NULLIF(10,10)		 
		Returns NULL
	b.NULLIF(10,12)
		Returns 10
3.This becomes very useful in cases where a NULL value would cause an error or unwanted result.

4.Example:
  Given this table ,Calculate the ratio of Department A to Department B
		
		Name	Department
		Lauren		A
		Vinton		A
		Claire		B
 
*/

--Database : Test_me 

	CREATE TABLE depts(
	first_name VARCHAR(50), 
	department VARCHAR(50));

	INSERT INTO depts(first_name,department)
	VALUES ('Vinton','A'),
	('Lauren','A') ,('Claire','B');

SELECT * FROM depts;

--1-To find ratio of Male and Female member count
	SELECT 
	SUM((CASE WHEN department='A' THEN 1  ELSE 0 END))
	/
	SUM((CASE WHEN department='B' THEN 1  ELSE 0 END))
	AS deptartment_ratio --Result is 2:1 [2/1]
	FROM depts;

--2.DELETE Depertment B [Claire data is removed.]
	
	DELETE FROM depts
	WHERE department='B';

	SELECT 
	SUM((CASE WHEN department='A' THEN 1  ELSE 0 END))
	/
	SUM((CASE WHEN department='B' THEN 1  ELSE 0 END))
	AS deptartment_ratio --Result is 2:1 [2/1]
	FROM depts;
		--Here if you execute the above - you get a 'Division by Zero' Erro ,since
		--We removed 'B' from departments , We have only 'A' effectively divided by 'B' which is Zero
 
--3. Now to get the Ratio of A and B , without getting 'Division by Zero' error ,We
--   we can use "NULLIF" Function.

	SELECT 
	SUM((CASE WHEN department='A' THEN 1  ELSE 0 END))
	/
	NULLIF (SUM((CASE WHEN department='B' THEN 1  ELSE 0 END)),0)
	
	AS deptartment_ratio --Result is 2:Null [Null]
	FROM depts;

	/*
	1.What happens here is NULLIF function has two parts 
		SYNTAX : 
			(Return) NULL IF ( Condition , value)
				i.If Condition result=Value
				ii.'Null' is returned back
	2.In our above case.
		SUM((CASE WHEN department='A' THEN 1  ELSE 0 END))
	    /
	    NULLIF (SUM((CASE WHEN department='B' THEN 1  ELSE 0 END)),0)

			i. NULLIF (SUM((condition)),0[Value])
			ii.Since the condition returns the value=0 
			iii.'Null' value is returned back.
			iv.Anything divide by 'Null' is 'Null'
			v.Basically 'NULLIF' acts as a check when returning Zero.
	  */

/*--------------------------------------
TOPIC 6 - VIEWS
--------------------------------------
1.Often there are specific combination of tables and conditions that you find yourself using quite often
  for a project.
2.Instead of having to perform the same query over and over again as a starting point,
  you can create a VIEW to quickly see this query with a simple call.

3.A view is a database object that is of a stored query

4.A view can be accessed as a virtual table in postgreSQL

5.Notice, that a view does not store data physically,it simply stores
the query.

6.You can also update and alter existing views

*/

--We frequently need customer_name and address for the same.


--1 Creating a view
    CREATE VIEW customer_info AS (
	SELECT
		customer.first_name,
		customer.last_name, 
		address.address 
	FROM customer
	INNER JOIN address
	ON customer.address_id=address.address_id );

--2 Accessing the query through VIEW table(customer_info)
	SELECT * FROM customer_info;


--3.To change the query info from the VIEW table use CREATE OR REPLACE Command.
	CREATE OR REPLACE VIEW customer_info AS 
    SELECT 
	  customer.first_name,
	  customer.last_name,
	  address.address,
	  address.district
    FROM customer
    INNER JOIN address
    ON customer.address_id = address.address_id;

		--1.Remember the order of placement of columns in the Query matters if you place to make changes
	    --  in the already created VIEW

--4.To Change name of the view
	ALTER VIEW customer_info RENAME TO c_info;

--5.To Remove

	DROP VIEW IF EXISTS c_info;

/*--------------------------------------
TOPIC 7 - IMPORT and EXPORT
--------------------------------------

1.