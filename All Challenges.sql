--1.
SELECT last_name , first_name ,email FROM customer;

--2.
SELECT DISTINCT (rating) FROM film;

/*--------------------------------------
      WHERE CLAUSE
----------------------------------------*/
SELECT email FROM customer WHERE first_name='Nancy' AND last_name='Thomas';
SELECT description from film WHERE title='Outlaw Hanky';
SELECT phone FROM address WHERE address='259 Ipoh Drive';

/*--------------------------------------
      ORDER BY & LIMIT CHALLENGE
----------------------------------------*/	  
SELECT customer_id FROM payment 
ORDER BY payment_date ASC
LIMIT 10;

SELECT title,length FROM film 
ORDER BY length ASC
LIMIT 5 ;

SELECT COUNT(title) FROM film WHERE length<=50; 
		/*It is not necessary we need to count only Title-We can use any
		  column untill the Where clause is applied(Filter)*/

SELECT * FROM film WHERE length BETWEEN 40 AND 50 ORDER BY length ASC;

/*--------------------------------------
      GENERAL CHALLENGE - 1 [SECTION 2]
----------------------------------------*/	 

--1.How many payment transactions were greater than $5.00?
SELECT COUNT(amount) FROM payment WHERE amount>=5;

--2.How many actors have a first name that starts with the letter P?
SELECT COUNT(actor) FROM actor WHERE first_name LIKE 'P%';

--3.How many unique districts are our customers from?
SELECT  COUNT(DISTINCT(district)) FROM address;

--4.Retrieve the list of names for those distinct districts from the previous question.
SELECT DISTINCT district  FROM address;

--5.How many films have a rating of R and a replacement cost between $5 and $15?
SELECT COUNT(film) FROM film WHERE rating='R' AND replacement_cost BETWEEN 5 AND 15 ;

--6.How many films have the word Truman somewhere in the title?
SELECT COUNT(*) FROM film WHERE title LIKE '%Truman%';
SELECT COUNT(*) FROM film WHERE title ILIKE '%TRUMAN%';

/*--------------------------------------
      GROUP BY 
----------------------------------------*/	 

-- 1. 
SELECT staff_id,COUNT(payment_id) FROM payment
GROUP BY staff_id
ORDER BY COUNT(Payment_id) DESC;

-- 2.

SELECT rating , ROUND(AVG(replacement_cost),2) AS average_replacement_cost FROM film 
GROUP BY rating 
ORDER BY average_replacement_cost DESC ;

--3.
SELECT customer_id,SUM(amount) AS sum FROM payment 
GROUP BY customer_id
ORDER BY SUM(amount) DESC 
LIMIT 5;


/*--------------------------------------
               JOINS 
----------------------------------------*/	

--1
SELECT * FROM address;
SELECT * FROM customer;


SELECT address.district,customer.email 
FROM address 
INNER JOIN customer
ON customer.address_id=address.address_id
WHERE address.district='California';



--2 -- JOINING MORE THAN 2 TABLES.

select * from film;
select * from actor;
select * from film_actor;


SELECT film.title,actor.first_name,actor.last_name
FROM film 
INNER JOIN film_actor 
ON film.film_id=film_actor.film_id
INNER JOIN actor 
ON film_actor.actor_id=actor.actor_id
WHERE actor.first_name='Nick' AND actor.last_name='Wahlberg';

/*--------------------------------------
               TIMESTAMP 
----------------------------------------*/	

--1
SELECT DISTINCT(TO_CHAR(payment_date,'MONTH'))FROM payment;

--2
SELECT COUNT(DISTINCT(payment_id)) 
FROM payment
WHERE (TO_CHAR(payment_date,'DAY'))= 'MONDAY   ';

 --OR
SELECT COUNT(*) 
FROM payment
WHERE EXTRACT(DOW from payment_date)=1;

/*--------------------------------------
   CONDITIONAL EXPRESSIONS AND PROCEDURES
----------------------------------------*/	
SELECT rating ,COUNT(title) FROM film GROUP BY rating ;


SELECT 
SUM(
CASE rating
	WHEN 'R' THEN 1	
END )AS r ,
SUM(
CASE rating
	WHEN 'PG' THEN 1	
END )AS pg ,
SUM(
CASE rating
	WHEN 'PG-13' THEN 1	
END )AS pg13
FROM film;
