-- Add you solution queries below:

-- Question 1: Write a query to display for each store its store ID, city, and country.

SELECT 
	s.store_id, 
	ci.city, 
	co.country
FROM store s 
JOIN address a 
	ON s.address_id = a.address_id
JOIN city ci 
	ON s.address_id = ci.city_id
JOIN country co 
	ON ci.country_id = co.country_id; 

	
-- Question 2: Write a query to display how much business, in dollars, each store brought in.

SELECT
	s.store_id,
	SUM(p.amount) AS total_revenue
FROM store s
JOIN staff st
	ON s.store_id = st.store_id
JOIN payment p
	ON st.staff_id = p.staff_id
GROUP BY s.store_id
ORDER BY total_revenue DESC;


-- Question 3: What is the average running time of films by category?
SELECT
	c.name AS category,
	ROUND(AVG(f.length), 2) AS average_running_time
FROM category c
JOIN film_category fc
	ON c.category_id = fc.category_id 
JOIN film f
	ON fc.film_id = f.film_id 
GROUP BY c.name
ORDER BY average_running_time DESC;

-- Question 4: Which film categories are longest?
SELECT
	c.name AS category,
	ROUND(AVG(f.length), 2) AS average_running_time
FROM category c
JOIN film_category fc
	ON c.category_id = fc.category_id 
JOIN film f
	ON fc.film_id = f.film_id 
GROUP BY c.name
ORDER BY average_running_time DESC
LIMIT 5;

-- Question 5: Display the most frequently rented movies in descending order.
SELECT
	f.film_id,
	f.title,
	COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i
	ON f.film_id = i.film_id
JOIN rental r
	ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title 
ORDER BY rental_count DESC; 

-- Question 6: List the top five genres in gross revenue in descending order. 
SELECT 
	c.name AS genre,
	ROUND(SUM(p.amount), 2) AS gross_revenue
FROM category c
JOIN film_category fc
	ON c.category_id = fc.category_id
JOIN inventory i
	ON fc.film_id = i.film_id 
JOIN rental r
	ON i.inventory_id = r.inventory_id
JOIN payment p
	ON r.rental_id = p.rental_id
GROUP BY c.name
ORDER BY gross_revenue DESC
LIMIT 5; 

-- Question 7: Is "Academy Dinosaur" available for rent from Store 1?
SELECT
	f.title,
	i.store_id,
	COUNT(i.inventory_id) AS total_copies,
	SUM(
		CASE
			WHEN r.rental_id IS NULL THEN 1
			WHEN r.rental_date IS NOT NULL THEN 1
			ELSE 0
		END
	) AS available_copies
FROM film f
JOIN inventory i
	ON f.film_id = i.film_id
LEFT JOIN rental r
	ON i.inventory_id = r.inventory_id
	AND r.return_date IS NULL
WHERE f.title = 'Academy Dinosaur'
	AND i.store_id = 1
GROUP BY f.title, i.store_id; 

-- Answer: No, the "Academy Dinosaur" movie is currently not available for rent in store 1. 












