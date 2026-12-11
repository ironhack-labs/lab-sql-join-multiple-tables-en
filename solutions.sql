SELECT s.store_id,
ci.city, co.country
FROM store as s
LEFT JOIN address as a
ON s.address_id = a.address_id
LEFT JOIN city as ci
ON a.city_id = ci.city_id
LEFT JOIN country as co
ON ci.country_id = co.country_id;

----2-----
SELECT 
st.store_id,
SUM(py.amount) AS total
FROM payment as py
LEFT JOIN staff AS st
ON py.staff_id = st.staff_id
GROUP BY st.store_id;

-------3-----------
SELECT
c.name,
AVG(f."length") AS av_run_time
FROM film AS f
LEFT JOIN film_category as fc
ON f.film_id = fc.film_id
LEFT JOIN category AS c
ON fc.category_id = c.category_id
GROUP BY c.name;

-------4--------------
SELECT
c.name,
AVG(f."length") AS av_run_time
FROM film AS f
LEFT JOIN film_category as fc
ON f.film_id = fc.film_id
LEFT JOIN category AS c
ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY av_run_time DESC;

-----------------5---------------
SELECT
f.title,
COUNT(r.inventory_id) AS total_count
FROM rental AS r
LEFT JOIN inventory AS inv
ON r.inventory_id = inv.inventory_id
LEFT JOIN film AS f
ON inv.film_id = f.film_id
GROUP BY f.title
ORDER BY total_count DESC;

------------6----------------
SELECT
c.name,
SUM(py.amount) AS gross_revenue
FROM payment AS py
LEFT JOIN rental AS r
ON py.rental_id = r.rental_id
LEFT JOIN inventory AS i
ON r.inventory_id = i.inventory_id
LEFT JOIN film AS f
ON i.film_id = f.film_id
LEFT JOIN film_category as fc
ON f.film_id = fc.film_id
LEFT JOIN category AS c
ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY gross_revenue DESC
LIMIT 5;

-----7---------
SELECT f.title, i.store_id, r.return_date
FROM film AS f
JOIN inventory AS i
ON f.film_id = i.film_id
INNER JOIN rental AS r
ON i.inventory_id = r.inventory_id
WHERE f.title = 'ACADEMY DINOSAUR' AND i.store_id = 1 AND r.rental_date IS NULL AND r.return_date IS NULL








