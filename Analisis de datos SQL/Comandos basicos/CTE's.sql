-- Common table expression CTE's

SELECT gender, AVG(salary), MAX(salary), COUNT(salary)
FROM (employee_demographics dem
	JOIN employee_salary sal
		ON dem.employee_id = sal.employee_id)
GROUP BY gender;

SELECT *
FROM	-- POdemos tomar la tabla como un subquery y calcular cosas en ella
(
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, COUNT(salary) count_sal
FROM (employee_demographics dem
	JOIN employee_salary sal
		ON dem.employee_id = sal.employee_id)
GROUP BY gender) example_subquery; -- Sin embargo, puede ser confusa

WITH CTE_Example (Gender, AVG_sal, MAX_sal, Count_sal) AS	-- Con esto generamos una tabla que se llamara CTE_Example temporalmente con los datos de la de arriba pero renombra las columnas
(
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, COUNT(salary) count_sal
FROM (employee_demographics dem
	JOIN employee_salary sal
		ON dem.employee_id = sal.employee_id)
GROUP BY gender)
SELECT *	-- Aqui le damos para mostrar la tabla
FROM CTE_Example;

WITH CTE_Example AS
(
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, COUNT(salary) count_sal
FROM (employee_demographics dem
	JOIN employee_salary sal
		ON dem.employee_id = sal.employee_id)
GROUP BY gender)
SELECT AVG(avg_sal) -- Igualmente podemos calcular cosas con sus columnas
FROM CTE_Example;

SELECT AVG(avg_sal) -- No guarda los datos
FROM CTE_Example;

WITH CTE_Example AS	-- Primer tabla
(
SELECT employee_id, gender, birth_date
FROM employee_demographics
WHERE birth_date > '1985-01-21'
),
CTE_Example2 AS	-- Segunda tabla
(
SELECT *
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM (CTE_Example
	JOIN CTE_Example2	-- Podemos unir tablas con estos nombres temporales
		ON CTE_Example.employee_id = CTE_Example2.employee_id)