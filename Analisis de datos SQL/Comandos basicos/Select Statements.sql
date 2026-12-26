-- SELECT statements

SELECT * -- Con esto cargamos todos los datos de una tabla 
FROM employee_demographics; -- Con esto indicamos de qué tabla

SELECT first_name, last_name	-- Con esto indicamos solamente las columnas de interes
FROM Parks_and_Recreation.employee_demographics; -- Esto es importante si tenemos varias bases de datos

SELECT first_name,
last_name,
age,
age * 2	-- Podemos hacer operaciones con los valores numéricos
FROM employee_demographics;

SELECT DISTINCT gender	-- Esto sirve para dar sin repetir, puesto que el genero se repite entre los distintos empleados
FROM employee_demographics;

SELECT DISTINCT first_name, last_name	-- Podemos abarcar dos campos para por ejemplo dar nombres sin repetir
FROM employee_demographics;