/*SECTION -- " JOINS "

1.JOINS - used to combine information from  tables in our database
2.Section overview:
	
	a.Understanding diff kinds of JOINS
		i.Inner joins - ✅️
		ii.Outer joins 
			a.Full OUTER joins -✅️
			b.Left OUTER joins
			c.Right OUTER joins
		iv.Unions		
*/
-- --------------------------------------------------------


------------------------------------------------------------
/* TOPIC 1 - INNER JOIN

1.It is simplist of all JOINS type.
2. What is a JOIN operation?
	a.JOIN allows us to combine multiple tables together
	b.The main reason for the different JOIN type is to decide how to deal with 
	information only persent in one of the joined tables.
	c.what does inner joins do ?
		- An INNER JOIN will result with the set of records that match in both tables.
		meaning we use INNER JOIN to play with the Records that is present in both the tables.
3.SYNTAX
	SELECT * FORM TableA INNER JOIN TableB 
	ON TableA.col_match=TableB.col_match
	
4.RESULT of INNER JOINS are SYMMETRICAL - Meaning Inner join TableA with TableB or vice-versa produces same results.

5.📌
Switching the order of tables or Columns doesn't matter.

*/

--1
SELECT payment_id,payment.customer_id,first_name --We need to specify which tables we refer for the columns which are common for both the columns [ Here its customer_id]
FROM payment
INNER JOIN customer
ON payment.customer_id=customer.customer_id

--2
SELECT payment_id,payment.customer_id,first_name -- Here first_name and payment_id is unique to induvidual tables and are not commonly shared between the tables so postgres automatically understands this
FROM customer
INNER JOIN payment
ON customer.customer_id=payment.customer_id

--- >  1 & 2 produces the same results , switching the order of tables and columns of those tables doesn't have any impact on the end result.





------------------------------------------------------------
/* TOPIC 2 - FULL OUTER JOINS

1.There are few diff types of outer joins
	a.FULL OUTER JOINS
	b.LEFT OUTER JOINS -- Hardest to understand
	c.RIGHT OUTER JOINS -- Reverse of LEFT OUTER JOINS
2.They will allow us to specify how to deal with values only present in one of the tables being joined
3.These are more complex JOINS.

----------
a-FULL OUTER JOINS
----------
 1. SELECT * FROM TableA
    FULL OUTER JOIN TableB
	ON TableA.col_match =TableB.col_match
	
 2. SELECT * FROM Registrations
    FULL OUTER JOIN Logins
	ON Registrations.name =Logins.name
	
 	  (2.a).Here OUTER JOIN will include all the values of both Registration and Login Tables
	       for name that doesn't match between Login and registration table - it is filled with 
		   "null" value - means empty 
 3.FULL OUTER JOIN with WHERE [ Get rows unique to either tables - (Rows not found in both tables)]
 	a.This is ideally opposite to INNER JOINS
	b.SYNTAX:
		SELECT * FROM TableA
        FULL OUTER JOIN TableB
	    ON TableA.col_match =TableB.col_match
		WHERE TableA.id IS null OR Table.id IS null
	 
	c.SELECT * FROM Registrations
      FULL OUTER JOIN Logins
	  ON Registrations.name =Logins.name
	  WHERE Registration.reg_id IS null OR Login.log_id IS null
	    
		(c.1) -> Applying the WHERE filter after performing the OUTER JOIN to further filteration.
		(c.2) -> The results only contains values which are unique to Registration and Login tables. 
		
 4. Here the Venn Diagram is symmetrical - Order of placement of Tables/Columns in the Query doesn't matter. Much like INNER JOIN

*/

SELECT * FROM customer
FULL OUTER JOIN payment
ON customer.customer_id=payment.customer_id 
WHERE customer.customer_id IS null 
OR payment_id IS null;
 -- We can confirm that we don't have any customers info (email..etc) who hasn't made any payment before (or) Any payment info not associated with the customer.

-- To confirm the above query results use the below to find unique customer_id in both customer/payment tables
SELECT COUNT(DISTINCT(customer_id)) FROM customer;
SELECT COUNT(DISTINCT(customer_id)) FROM payment;


------------------------------------------------------------
/* TOPIC 3 - LEFT OUTER JOINS [ Alias LEFT JOIN]

1.A LEFT OUTER JOIN results in the set of records that are in the left table, if there is no match with the right table
then those results are NULL

2.SYNTAX
	SELECT * FROM TableA
	LEFT OUTER JOIN TableB   
	ON TableA.col_match=TableB.col_match

	{LEFT OUTER JOIN or LEFT JOIN - either Keywords can be used in the Query}
	
		a.Here we want to select every thing from TableA and going to do a LEFT OUTER JOIN with TableB.
		b.LEFT OUTER JOIN includes
			i.Everything in TableA
			ii.Records From TableB that Matches with Table A
		c.LEFT OUTER JOIN Excludes
			i.Records From TableB that doesnot match with Table A
		
3.LEFT OUTER JOIN - Venn Diagram is not Symmetrical [ASYMMETRIC] meaning the order of placement of Tables/Columns matters.
	a.Here Table order matters 
	b.We have to specify what is the LEFT Table going to be  in our case its TableA

4.EXAMPLE:
	SELECT * FROM Registrations
	LEFT OUTER JOIN Logins
	ON Registration.name=Login.name

	a.Returns everything from Registration table [ LEFT Table]
	b.Returns records from Logins only if it matches with the any of the records in Registration
	c.Returns NULL in Logins table for records not matching with the records in Registration Table.
	    ->Records which are only exclusive to Logins Table is not returned.
	d.Now you get why table order matters in the SQL syntax for LEFT OUTER JOIN

5.WHERE FILTER
	a. LEFT OUTER JOIN with WHERE [ Get rows unique only to LEFT table]
	b.SYNTAX:
		SELECT * FROM TableA [L]
		LEFT JOIN TableB[R]
		ON TableA.Col_match[L] = TableB.col_match[R]
		WHERE TableB.id[R] IS null;

		i.WHERE filters the records unique to TableA[LEFT] meaning 
		  For records of TableA ,for which TableB has no matching records
		  Return NULL , This symbolize that those records of TableA is unique
		  to TableA alone . WHERE statement helps in filtering the 
		  Unique records of Table A
		  
	c.EXAMPLE
		SELECT * FROM Registrations
	    LEFT OUTER JOIN Logins
	    ON Registration.name=Login.name
		WHERE Logins.log_id IS NUll;

		   - Returns the rows that are exclusive only to the LEFT table [Registration table].
 6.You can still achieve RIGHT JOIN by using only the LEFT JOIN query but changing the Table Order . 
 	    SELECT * FROM TableB [R]
		LEFT JOIN TableA[L]
		ON TableA.Col_match[L] = TableB.col_match[R]
		WHERE TableA.id[L] IS null;

		-->Else you can use the RIGHR JOIN query itself.
*/

SELECT film.film_id ,title,inventory_id,store_id
FROM Film
LEFT JOIN inventory
ON film.film_id=inventory.film_id
WHERE inventory.film_id IS NULL; -- finds flims that we have info about but not avaialble in inventory/store. 


------------------------------------------------------------
/* TOPIC 4 - RIGHT OUTER JOINS [ Alias RIGHT JOIN]

1.A RIGHT JOIN is essentially the same as a LEFT JOIN , except the tables are switched.
2.This would be the same as switching the table order in a LEFT OUTER JOIN
3.SYNTAX:
	SELECT * FROM TableA
	RIGHT OUTER JOIN TableB
	ON TableA.col.match=TableB.col_match;
	
		 a.Returns all the records of Table B[R]
		 b.Returns the records of TableA[L] which matches with TableB[R]
		 c.Excludes the records which are Exclusive to TableA only
4.Using WHERE Filter:
    SELECT * FROM TableA
	RIGHT OUTER JOIN TableB
	ON TableA.col.match=TableB.col_match;
	WHERE TableA.id IS NULL;

		a.Returns records which are exclusive to only TableB[R]

5.Its up to you and how you have the tables organized "in your mind" when it comes to 
choosing a LEFT or RIGHT join, since depending on the table order you specify 
in the JOIN, you can perform duplicate JOIN's with either method
	- Meaning you can perform LEFT JOIN by using RIGHT JOIN statment or vice versa by only 
	  switching the order of the tables in the query.
	  
6.Advice from instructor: Learn the LEFT JOIN thoroughly - If you know it well you can play 
around with JOINS easily. You can sticj to LEFT JOINS only and can switch the table order to 
perform the RIGHT JOIN

*/





------------------------------------------------------------
/* TOPIC 5 - UNION

1.UNION operator is used to combine the result set of two or more SELECT statment 

2.It basically serves to directly concatenate two results together, essentially " pasting" them together.

3.SYNTAX :
	SELECT column_name(s) FORM table1
	UNION
	SELECT column_name(s) FROM table2

4.You can consolidate and apply filters on the concatenated results
	SELECT * FROM sales2021_Q1
	UNION
	SELECT * FROM sales2021_Q2
	ORDER BY name;

	 a.Here the results of Q1 is stacked on top of Q2 and we can apply filter on top of the results.

	 */



