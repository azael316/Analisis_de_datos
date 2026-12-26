-- Temporary Tables

CREATE TEMPORARY TABLE temp_table	-- Con esto creamos una tabla temporal
(first_name varchar(50),	-- Se crea igual que una tabla normal
last_name varchar(50),
favorite_movie varchar(100)
);

SELECT *
FROM temp_table;

INSERT INTO temp_table	-- Se introducen los datos igual
VALUES('Alex','Freberg','Lord of the Rings: The Two Towers');

SELECT *
FROM temp_table;

SELECT *
FROM employee_salary;

CREATE TEMPORARY TABLE salary_over_50k	-- Podemos llenar la tabla con los datos de otra tabla que cumplan alguna condición
SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM salary_over_50k;

-- Estas tablas temporales existirán entre scripts de SQL mientras no se cierre la conexión