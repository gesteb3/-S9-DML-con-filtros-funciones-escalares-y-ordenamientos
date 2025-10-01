# Consultas SQL - Base de Datos Chinook (PostgreSQL)

## 1. Clientes de Brasil
```sql
SELECT first_name, last_name, email
FROM customer
WHERE country = 'Brazil'
ORDER BY last_name ASC;
```

**Qué hace:**  
Muestra los nombres, apellidos y correos de clientes cuyo país es **Brasil**, ordenados alfabéticamente por `last_name`.

**Resultado esperado (ejemplo):**

| first_name | last_name | email                             |
|------------|-----------|-----------------------------------|
| Roberto    | Almeida   | roberto.almeida@riotur.gov.br     |
| Fernanda   | Ramos     | luisg@embraer.com.br             |

---

## 2. Álbumes de un artista específico (AC/DC)
```sql
SELECT a.title
FROM album a
JOIN artist ar ON a.artist_id = ar.artist_id
WHERE ar.name = 'AC/DC';
```

**Qué hace:**  
Lista los títulos de los álbumes del artista **AC/DC**.

**Resultado esperado (ejemplo):**

| title                                  |
|----------------------------------------|
| For Those About To Rock We Salute You  |
| Let There Be Rock                      |

---

## 3. Canciones que contengan “love” (ignorando mayúsculas)
```sql
SELECT track_id, name, album_id
FROM track
WHERE name ILIKE '%love%';
```

**Qué hace:**  
Muestra canciones cuyo nombre contiene la palabra **love**, sin importar mayúsculas/minúsculas.

**Resultado esperado (ejemplo):**

| track_id | name                               | album_id |
|----------|------------------------------------|----------|
| 24       | Love In An Elevator                | 5        |
| 56       | Let Me Love You Baby               | 7        |

---

## 4. Facturas mayores a 10 dólares
```sql
SELECT invoice_id, invoice_date, billing_country, total
FROM invoice
WHERE total > 10.00
ORDER BY total DESC;
```

**Qué hace:**  
Muestra facturas con un total mayor a **10 dólares**, ordenadas de mayor a menor.

**Resultado esperado (ejemplo):**

| invoice_id | invoice_date        | billing_country | total  |
|------------|---------------------|----------------|--------|
| 412        | 2010-05-03 00:00:00 | USA            | 25.86  |
| 298        | 2009-08-15 00:00:00 | Brazil         | 23.86  |

---

## 5. Los 5 clientes más recientes
```sql
SELECT customer_id, first_name, last_name, country
FROM customer
ORDER BY customer_id DESC
LIMIT 5;
```

**Qué hace:**  
Muestra los **últimos 5 clientes registrados**, según `customer_id`.

**Resultado esperado (ejemplo):**

| customer_id | first_name | last_name  | country     |
|-------------|------------|------------|-------------|
| 59          | Puja       | Srivastava | India       |
| 58          | Manoj      | Pareek     | Chile       |

---

## 6. Canciones de más de 5 minutos
```sql
SELECT track_id, name, round(milliseconds / 60000.0,2) AS duration_minutes
FROM track
WHERE milliseconds > 300000
ORDER BY duration_minutes DESC;
```

**Qué hace:**  
Muestra las canciones cuya duración sea **mayor a 5 minutos (300000 ms)**, convirtiendo la duración a minutos (con 2 decimales).

**Resultado esperado (ejemplo):**

| track_id | name                      | duration_minutes |
|----------|---------------------------|------------------|
| 2820     | Occupation / Precipice    | 88.12            |
| 3224     | Through a Looking Glass   | 84.81            |

---

## 7. Cantidad de clientes por país
```sql
SELECT country, count(customer_id) as total_customer
FROM customer
GROUP BY country
ORDER BY total_customer DESC;
```

**Qué hace:**  
Cuenta el número de clientes en cada país y los ordena de mayor a menor.

**Resultado esperado (ejemplo):**

| country    | total_customer |
|------------|----------------|
| USA        | 13             |
| Canada     | 8              |
| France     | 5              |

---

## 8. Empleados con título específico
```sql
SELECT employee_id, first_name, last_name, title, hire_date
FROM employee
WHERE title = 'Sales Support Agent';
```

**Qué hace:**  
Muestra los empleados cuyo cargo es **Sales Support Agent**.

**Resultado esperado (ejemplo):**

| employee_id | first_name | last_name | title               | hire_date  |
|-------------|------------|-----------|---------------------|------------|
| 3           | Jane       | Peacock   | Sales Support Agent | 2002-04-01 |
| 4           | Margaret   | Park      | Sales Support Agent | 2003-05-01 |

---

## 9. Top 10 canciones más largas
```sql
SELECT track_id, name, round(milliseconds / 60000.0,2) AS duration_minutes
FROM track
ORDER BY duration_minutes DESC
LIMIT 10;
```

**Qué hace:**  
Muestra las **10 canciones más largas** de la base, expresadas en minutos.

**Resultado esperado (ejemplo):**

| track_id | name              | duration_minutes |
|----------|-------------------|------------------|
| 2820     | Echoes            | 88.12            |
| 3224     | In-A-Gadda-Da-Vida| 84.81            |

---

## 10. Clientes cuyo apellido empiece con “S”
```sql
SELECT customer_id, first_name, last_name, country
FROM customer
WHERE UPPER(last_name) LIKE 'S%';
```

**Qué hace:**  
Muestra los clientes cuyo apellido empieza con la letra **S**.

**Resultado esperado (ejemplo):**

| customer_id | first_name | last_name | country |
|-------------|------------|-----------|---------|
| 17          | Mark       | Smith     | USA     |
| 25          | Sara       | Stevens   | USA     |

