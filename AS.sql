*/
-- --------------------------------------------------------

/* TOPIC 1 - AS STATEMENT

1."AS" clause/Statement - allows us to create an "Alias" for a column or result.
2.SYNTAX -
		 SELECT column_name AS new_name FROM table_name 
3.We can also use "AS" on FUNCTIONS of column.
		SELECT SUM(column_name) AS new_name FROM table
4."AS" operator gets executed at the very end of the query meaning that we 
can not use the ALIAS inside a WHERE operator (or) GROUP BY. You can use "AS"
inside the SELECT statement anywhere else we cannot use.

*/

SELECT customer_id FROM payment;
SELECT amount AS rental_price FROM payment LIMIT 5;

--2.functions
SELECT SUM(amount) AS net_revenue 
FROM payment;

SELECT COUNT(*) AS num_transactions
FROM payment;

SELECT customer_id , SUM(amount) AS total_spent
FROM payment
GROUP BY customer_id
HAVING total_spent > 100; --❌

-- ✅️Correct clause is  = (HAVING SUM(amount)>100)
	/*
      1.Above query will throw a error because the Alias"total_spent" will be only available at the 
	    very end of the data output , Since alias is assigned at the very end we cannot use the alias
		in WHERE or HAVING clause to filter by, so we have to give the original column_name (or) functions .
	*/

SELECT customer_id , amount AS new_name
FROM payment
WHERE new_name>2 --❌
;


-- INTERVIEW question - Can we use ALIAS in WHERE/GROUP BY filter clauses ?
-- ANSWER : NO , Alias is used only at the DATA OUTPUT , use original column name if you want to perform filtering /comparison operation on it.
