-- Stored Procedures

SELECT *	-- Digamos que esta consulta es usual
FROM employee_salary
WHERE salary > 60000;

CREATE PROCEDURE large_salaries()	-- Con esto construimos una función de consulta
SELECT *
FROM employee_salary
WHERE salary > 60000;

CALL large_salaries();	-- La podemos mandar a llamar con esta expresión

-- Podemos hacer una doble consulta cambiando el ; como delimitador por $$ o //

DELIMITER $$	-- Esto cambia el símbolo usado como delimitador
CREATE PROCEDURE large_salaries2()
BEGIN				-- Empezamos con la función
	SELECT *
    FROM employee_salary
    WHERE salary > 50000;
    SELECT *
    FROM employee_salary
    WHERE salary <= 50000;
END $$			-- Terminamos con el delimitador elegido
DELIMITER ;			-- Restauramos el delimitador anterior para no tener problemas

CALL large_salaries2();

-- En la barra de esquemas podemos editar los procedimientos

DELIMITER $$
CREATE PROCEDURE salaries(id INT) -- Con esto creamos un procedimiento que reciba alguna entrada tipo entero
BEGIN
		SELECT salary
        FROM employee_salary
        WHERE employee_id = id;	-- Aquí entra el valor
END $$
DELIMITER ;

CALL salaries(1);	