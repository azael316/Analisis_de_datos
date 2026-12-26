-- LIMIT & ALIASING

SELECT *
FROM employee_demographics
LIMIT 3;	-- Sirve para mostrar solo 3 renglones

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3;	-- COn esto estaríamos tomando los tres más grandes

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 1;	-- Con esto primero saltamos a los 2 más grandes y tomamos solo 1 elemento dando el tercero más viejo

SELECT gender, AVG(age) AS average_age	-- Así le asignamos nombre al promedio (en lugar de asignar AVG(age) por defecto)
FROM employee_demographics
GROUP BY gender
HAVING average_age > 40;