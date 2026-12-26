-- Triggers and Events

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

DELIMITER $$
CREATE TRIGGER employee_insert		-- El triggrr sirve cuando se realiza alguna acción por el usuario
	AFTER INSERT ON employee_salary	-- El after sirve para realizar alguna accion, despúes, si (en este caso) se inseta algo en la tabla employee_salary
									-- Se puede usar BEFORE si antes de realizar la acción se quiere hacer otra cosa, por ejemplo, antes de borrar algo mandar la acción a una bitácora de acciones
    FOR EACH ROW	-- Aplica la acción para cada renglón
	BEGIN				-- EMpezamos la acción que se realizará
		INSERT INTO employee_demographics (employee_id,first_name,last_name)
        VALUES (NEW.employee_id,NEW.first_name,NEW.last_name);	-- New sirve cuando los datos son nuevos por el after
	END $$
DELIMITER ;
-- Los triggers no se pueden editar o borrar

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)	-- Probamos
VALUES (13, 'Jean', 'Saperstein', 'Entertainment 720 CEO', 1000000,NULL);


DELIMITER $$
SELECT *
FROM employee_demographics;

CREATE EVENT delete_retirees	-- COn esto creamos eventos que se realizan de acuerdo a un determinado tiempo o en una fecha específica
	ON SCHEDULE EVERY 30 SECOND	-- Esto hace la revisión cada 30 s
	DO
		BEGIN
			DELETE						-- Borra empleados jubilados
            FROM employee_demographics
            WHERE age >= 60;
		END $$
DELIMITER ;

SHOW VARIABLES LIKE 'event%'