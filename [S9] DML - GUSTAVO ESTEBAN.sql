--Clientes de Brasil
SELECT first_name, last_name, email
FROM customer
WHERE country = 'Brazil'
ORDER BY last_name ASC;

--Álbumes de un artista específico
SELECT a.title
FROM album a
JOIN artist ar ON a.artist_id = ar.artist_id
WHERE ar.name = 'AC/DC';

--Canciones que contengan “love” (ignorando mayúsculas)
SELECT track_id, name, album_id
FROM track
WHERE name ILIKE '%love%';

--Facturas mayores a 10 dólares
SELECT invoice_id, invoice_date, billing_country, total
FROM invoice
WHERE total > 10.00
ORDER BY total DESC;

--Los 5 clientes más recientes
SELECT customer_id, first_name, last_name, country
FROM customer
ORDER BY customer_id DESC
limit 5;

--Canciones de más de 5 minutos
SELECT track_id, name, round(milliseconds / 60000.0,2) AS duration_minutes
FROM track
WHERE milliseconds > 300000
ORDER BY duration_minutes DESC;

--Cantidad de clientes por país
SELECT country, count(customer_id) as total_customer
from customer
group by country
order by total_customer DESC;

--Empleados con título específico
SELECT employee_id, first_name, last_name, title, hire_date
FROM employee
WHERE title = 'Sales Support Agent';

--Top 10 canciones más largas
SELECT track_id, name, round(milliseconds / 60000.0,2) AS duration_minutes
FROM track
ORDER BY duration_minutes DESC
LIMIT 10;

--Clientes cuyo apellido empiece con “S”
SELECT customer_id, first_name, last_name, country
FROM customer
WHERE UPPER(last_name) LIKE 'S%';
