/*TOPIC 1 - OVERVIEW OF ADVANCED SQL TOPICS:

	1.Timestamps and EXTRACT [Dates and Time]
	2.Math functions
	3.String Functions
	4.Sub-query
	5.Self-Join

*/
-- -----------------------------------------

/* TOPIC 2- TIMESTAMPS AND EXTRACT

PART 1: DISPLAYING CURRENT TIME INFORMATION 

1.We will go over few commands that report back time and date information
  These will be more useful when creating our own tables and databases , rather
  than when querying a database.

2.PostgreSQL can hold DATE and TIME informations
	a.TIME - Contains only time
	b.DATE - Contains only date
	c.TIMESTAMP - contains date and time
	d.TIMESTAMPZ - Contains date,time and timezone.
3.Careful considerations should be made when designing a table and database
,and choosing a time data type.

4.Depending on the situation you may or may not need the full level of TIMESTAMPTZ
	a.Because TIMESTAMPZ may include Time,Date & Timezone related information - Consider
	  tracking employee work shift , its unnecessary to track the timezone ,since he is not 
	  changing his worklocation frequently.
	 

5.⚠️ Remember , you can always remove historical information , but you can't add it.
		a.Consider you only designed your database to include TIMESTAMP [ Time & date] information
		  But later date your company is expanding globally and now want to track the Geolocation [Timezone]
		  you can't backdate and enter Timezone related information on historical TIMESTAMP date, since the record
		  for Timezone is never existed in first place. 

		 b.So its very important to design the fields of the database thinking on Long term perspective.

6.Let's explore functions and operations related to these specific data types:
	a.TIMEZONE
	b.NOW
	c.TIMEOFDAY
	d.CURRENT_TIME
	e.CURRENT_DATE
	 --Queries mostly helpful when creating a DATABASE or TABLE data.
*/

--1
 -- SHOW - "It shows the list of runtime parameters"

SHOW ALL;

SHOW TIMEZONE;

SELECT NOW(); -- Provides TIMESTAMP info right now.

SELECT TIMEOFDAY(); -- Provides TIMESTAMP data but in more readable "STRING" Format.
    --It is a Text string and is no longer a timestamp - so its easy to play around with.

SELECT CURRENT_TIME; -- Gives current time with timezone

SELECT CURRENT_DATE; -- Gives Current date 




-- -----------------------------------------

/* TOPIC 3- TIMESTAMPS AND EXTRACT

PART 2: EXTRACTING TIME AND DATE INFORMATION.

1.Explore extracting information from a time based data type using :
	a.EXTRACT() --Extract DATE component
	b.AGE()
	c.TO_CHAR() -- Used for Formating time information

2.EXTRACT()
	Allows you to extract or obtain a sub-component of a date value
		a.YEAR
		b.MONTH
		c.DAY
		d.WEEK
		e.QUARTER
		f.DOW - Day of the week [ Extract Monday,Tuesday, Like that]
		
	SYNTAX: 
		EXTRACT(YEAR FROM date_col)

3.AGE()
	Calculates and return the current age given a timestamp
		a.Syntax:
			AGE(date_col)
		b.Returns
			13 years 1mon 5days 01:34:13:003423

			-What this does is - Takes the current date from your Query and calculates how old the timestamp in 
			 the actual database is .

4.TO_CHAR()
	a.General function to convert data types to Text
	b.Useful for timestamp formatting 
	c.Usage:
		TO_CHAR(date_col,"mm-dd-yyyy")

		--- [ TO_CHAR(Parameter, Formatting you want to be done on the parameter )]

5.PostgreSQL considers Sunday as the Start of the week(Indexed at O)


*/

SELECT * FROM payment;

--EXTRACT()

SELECT EXTRACT(YEAR FROM payment_date) AS my_year FROM payment;

SELECT EXTRACT(MONTH FROM payment_date) AS Pay_Month FROM payment;


--AGE()

SELECT AGE (payment_date) FROM payment;


--TO_CHAR()
	-- Read the PostgreSQL documentation on "Data Type formatting functions"
	-- "https://www.postgresql.org/docs/current/functions-formatting.html"
	-- Implement the different Formating template patterns provided in the documentation.

SELECT TO_CHAR(payment_date,'MONTH-YYYY') 
FROM payment;

SELECT TO_CHAR(payment_date,'mon/dd/YYYY') 
FROM payment;

SELECT TO_CHAR(payment_date,'MM-dd-YYYY') 
FROM payment;

SELECT TO_CHAR(payment_date,'dd-MM-YYYY') 
FROM payment;

SELECT COUNT(DISTINCT(payment_id)) 
FROM payment
WHERE (TO_CHAR(payment_date,'DAY'))= 'MONDAY   ';

 -- ? Why blank padding after 'MONDAY   ' - it is because certain codes are "blank padded to 9 characters"
 -- Which means instead of returing 'Monday' it returns 'Monday  ' with extra spaces to fill up at least 9
 -- Spaces.




 -- -----------------------------------------

/* TOPIC 4- MATHEMATICAL FUNCTIONS AND OPERATORS

--DOC - https://www.postgresql.org/docs/current/functions-math.html
1.Math operation are performed between columns 
	a.Add one column to another 
	b.Sub one column to another
	..etc
2.There also exist math functions like abs(x) ,round(x) ,exp(ap or numeric)..etc
3.Also we have
	a.Random func
	b.Trignometric func
	c.Hyperbolic func
	
*/

SELECT * FROM film;
SELECT * FROM customer;

SELECT ROUND (rental_rate/replacement_cost,2)*100 AS Percent_cost
FROM film;

SELECT 0.1*replacement_cost AS deposit
FROM film;


 -- -----------------------------------------

/* TOPIC 5- STRING FUNCTIONS AND OPERATORS

1.String functions & Operators allows us to edit /combine/alter text data columns.
2.Check SQL documentation page - "STRING FUNCTION AND OPERATORS"
*/

--1.Find length
SELECT LENGTH (first_name),first_name FROM CUSTOMER WHERE first_name ILIKE 'Ja%';

--2.Concatenate
SELECT UPPER (first_name) || ' ' || LOWER(last_name) AS name
FROM customer;
       --> ||-Used for concatenation
	   --> '  '- Empty space to provide the space between first and last name. 

--3.To concatenate and form custom data.
SELECT first_name || last_name || '@gmail.com' FROM customer;

SELECT LOWER(LEFT(first_name,1)) || LOWER(last_name) || '@gmail.com' 
AS custom_email
FROM customer;




 -- -----------------------------------------

/* TOPIC 6- SUB QUERY

1.We will learn about how to perform SubQuery as well as the EXISTS function of a subquery.
2.A sub-query allows you to construct complex queries , essentially performing a query 
on the results of  another query.
3.The syntax is straightforward and involves two SELECT Statements.

Example:
	SELECT student,grade 
	FROM test_scores
	WHERE grade>(SELECT AVG(grade) FROM test_scores)

4.Remember SubQuery gets executed first since it is inside the parenthesis and then main Query follows.
5.We can also use the IN operator in conjunction with a subquery to check against multiple results returned.
	
	EXAMPLE :
		SELECT student,grade
		FROM test_scrores
		WHERE student IN
		(SELECT student 
		FROM honor_roll_table)

		-->To check the presence of students from test_score table in honor_roll_table 
		--> Can also implement the same using JOIN

6.EXISTS Operator:
	1. EXISTS operator is used to test for existence of rows in a subquery .
	2. Typically a subquery is passed in the EXISTS() function to check if any rows are returned with the 
	   subquery
	       -It returns `TRUE` if the subquery has at least one row, and `FALSE` if it is empty.
	 Example :
	 	SELECT column_name
		 FROM table_name
		 WHERE EXISTS
		 (SELECT column_name FROM 
		 table_name WHERE condition)

*/
SELECT title,rental_rate 
FROM film
WHERE rental_rate > ( SELECT AVG(rental_rate) FROM film);


-- JOIN+SUBQUERY
SELECT film_id,title 
FROM film
WHERE film_id IN
(SELECT inventory.film_id
FROM rental
INNER JOIN inventory
ON rental.inventory_id=inventory.inventory_id
WHERE rental.return_date BETWEEN '2005-05-29' AND '2005-05-30')
ORDER BY film_id ASC;


--NESTED QUERY
SELECT * FROM actor
WHERE actor_id IN
(SELECT actor_id FROM film_actor
WHERE film_id =
(SELECT film_id FROM film
WHERE title = 'Ace Goldfinger')
)



--EXISTS operator
SELECT first_name , last_name
FROM customer AS c
WHERE EXISTS -- You can add NOT operator "NOT EXISTS" to perform the opposite
(SELECT * FROM payment as p 
WHERE p.customer_id=c.customer_id
AND p.amount>11)

 -- -----------------------------------------

/* TOPIC 7- SELF JOINS

1.A SELF JOIN is a query in which a table is joined to itself
2.SELF JOIN are useful for comparing values in a column of rows within the same table.
3.SELF JOIN can be viewed as a join of two copies of the same table
4.The table is not actually copied, but SQL performs the command as though it were.
5.There is no special keyword for a self join,its simply standard JOIN syntax with the same
table in both parts.
6.However when using a self-join it is necessary to use an alias for the table, otherwise the table
names would be ambiguous

7.SYNTAX :
	SELECT tableA.col,tableB.col
	FROM table AS tableA
	JOIN table AS tableB 
	ON tableA.some_col=tableB.other_col;

	-- Assigning two diff alias to the same table.

EXAMPLE :
	SELECT emp.name,report.name FROM
	EMPLOYEES AS emp
	JOIN EMPLOYEES AS report
	ON  emp.emp_id=report.report_id

*/

SELECT  A.title,B.title, A.length
FROM film AS A
INNER JOIN film AS B
ON A.film_id != B.film_id
AND A.length = B.length
ORDER BY A.title ASC 
LIMIT 10
;

