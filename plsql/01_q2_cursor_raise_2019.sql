--------------------------------------------------------------------------------
-- Script:  01_q2_cursor_raise_2019.sql
-- Autor:   Joshua Orellana
-- Desc:    Pregunta 2 - Aumento salarial del 10% usando cursor para ventas
--          mayores a $5,000 en 2019.
--------------------------------------------------------------------------------

SET SERVEROUTPUT ON;

DECLARE
    CURSOR c_employees IS
        SELECT em.emp_id,
               em.first_name,
               em.last_name,
               em.salary,
               SUM(sal.amount) AS total_sales_2019
          FROM emp em
          JOIN sales sal
            ON sal.emp_id = em.emp_id
         WHERE sal.created_date >= DATE '2019-01-01'
           AND sal.created_date <  DATE '2020-01-01'
         GROUP BY em.emp_id,
                  em.first_name,
                  em.last_name,
                  em.salary
        HAVING SUM(sal.amount) > 5000;

    l_updated_rows PLS_INTEGER := 0;
BEGIN
    FOR r_employee IN c_employees LOOP
        UPDATE emp
           SET salary = salary * 1.10
         WHERE emp_id = r_employee.emp_id;

        l_updated_rows := l_updated_rows + SQL%ROWCOUNT;

        DBMS_OUTPUT.PUT_LINE(
            'Actualizado: ' || r_employee.first_name || ' ' || r_employee.last_name ||
            ' | Ventas 2019: ' || TO_CHAR(r_employee.total_sales_2019, 'FM999G999G990D00')
        );
    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Total de empleados actualizados: ' || l_updated_rows);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        RAISE;
END;
/

-- Verificación posterior
SELECT emp_id, first_name, last_name, salary
  FROM emp
 WHERE emp_id IN (8, 9)
 ORDER BY emp_id;