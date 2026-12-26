-- WHERE

SELECT *
FROM employee_salary
WHERE first_name = 'Leslie'; -- Esto sirve para buscar elementos en una columna dada

SELECT *
FROM employee_salary
WHERE salary > 60000;  -- Poner un filtro de orden en la columna

SELECT *
FROM employee_salary
WHERE salary <= 60000;  -- Otro filtro

SELECT *
FROM employee_demographics
WHERE gender != 'Female'; -- Buscando valores alternativos

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-21'; -- Filtros por fechas yyyy-mm--dd

-- Operadores lógicos

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-21' AND gender = 'male'; -- Podemos implementar operaciones lógicas

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-21' OR NOT gender = 'male'; -- Más operaciones lógicas

SELECT *
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age = 44) OR age > 55;

-- LIKE

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'Jer%'; -- Podemos buscar similitudes en el inicio de un texto o fechas

SELECT *
FROM employee_demographics
WHERE first_name LIKE '%er%'; -- Podemos buscar similitudes en el inicio y al final

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a'; -- Las busca sean mayúsculas o minúsculas

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__'; -- POdemos buscar coincidencias con solo dos letras faltantes

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__%'; -- Buscamos de manera mixta aseguramos que empieza con a, tiene al menos otros dos caracteres y el final no importa