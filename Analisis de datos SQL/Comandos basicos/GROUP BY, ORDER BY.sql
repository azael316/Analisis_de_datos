-- GROUP BY

SELECT gender
FROM employee_demographics; -- Esto nos da el género de cada renglón

SELECT gender
FROM employee_demographics
GROUP BY gender;	-- Esto nos da solo los géneros existentes (como el distinct)

SELECT first_name	-- Si seleccionamos este valor no devuelve nada porque no podemos agrupar los nombres en sí o no podemos operar con ellos más bien
FROM employee_demographics
GROUP BY gender;

SELECT gender, AVG(age) -- Esto genera la operación por separado en cada genero
FROM employee_demographics
GROUP BY gender;

SELECT occupation, salary -- Podemos agrupar por dos campos
FROM employee_salary
GROUP BY occupation, salary;

SELECT gender, AVG(age), MAX(age), MIN(age) -- Operaciones juntas
FROM employee_demographics
GROUP BY gender;

SELECT gender, COUNT(first_name) -- Para contar por grupos, podemos usar cualquier columna
FROM employee_demographics
GROUP BY gender;

-- ORDER BY

SELECT *
FROM employee_demographics
ORDER BY first_name;	-- Ordena respecto a la primer columna de manera ascendente por orden alfabetico

SELECT *
FROM employee_demographics
ORDER BY first_name DESC; -- Ordena en orden descendente

SELECT *
FROM employee_demographics
ORDER BY gender, age; -- Podemos ordenar con dos filtros y el primero tiene mayor jerarquia

SELECT *
FROM employee_demographics
ORDER BY 5, 4;	-- Podemos hacerlo rápidamente por el número de columna (aunque puede saltar un error si se modifican las columnas)