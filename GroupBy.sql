/*---------------------------------------

                 PART 2

----------------------------------------*/

SELECT * FROM payment;

SELECT customer_id ,SUM(amount) AS total FROM payment
GROUP BY customer_id -- Aggregating all customer_id's - Kind of like DISTINCT Select satement.
ORDER BY total DESC ; -- This is total ( sum amount /per customer_id)

--COUNT
SELECT customer_id ,COUNT(amount) AS total_transactions FROM payment
GROUP BY customer_id
ORDER BY total_transactions DESC ;

--MULTIPLE COLUMN
SELECT customer_id,staff_id,SUM(amount) FROM payment -- Order of columns doesn't matter in select statement - it matters only on GROUP/ORDER BY
GROUP BY staff_id ,customer_id 
ORDER BY customer_id,staff_id; -- Here say customer with id=1 Spent 53.85$ on staff with ID=2

--DATE COLUMN
SELECT DATE (payment_date),SUM(amount) FROM payment --DATE function to convert the time-stamp to Date.
GROUP BY DATE(payment_date)
ORDER BY SUM(amount) DESC; -- To sort the dates which had most dollar transaction.

/* ------------------------------------
               HAVING
--------------------------------------*/
-- Having allows to filter after aggregation has already taken place
-- -------------------------------

SELECT customer_id,SUM(amount) FROM payment
WHERE customer_id NOT IN (184,87,477) 
GROUP BY customer_id
HAVING SUM(amount)>100;


SELECT store_id , COUNT(*) FROM customer
GROUP BY store_id
HAVING COUNT(*)>300; --COUNT(*) returns the no of rows you can also write it as COUNT(customer_id)
  /* 
  1.Here we can place filter"WHERE filter" before GROUP BY for 'category column'
  2.We cannot use WHERE filter for 'aggregate column' - its because SUM(sales) [agg column] will not get executed
    untill the GROUP BY [Category column] executed first