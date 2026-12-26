-- Having

SELECT gender, AVG(age)
FROM employee_demographics
WHERE AVG(age) > 40	-- Esto está mal escrito porque el promedio se toma hasta después de agrupar
GROUP BY gender;

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
WHERE AVG(age) > 40; -- Esto tampoco funciona

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40; -- Esta función precisamente sirve para esto

SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'	-- Esto funciona porque no hay operación que hacer
GROUP BY occupation;

SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000;