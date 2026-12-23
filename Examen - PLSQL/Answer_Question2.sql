DECLARE
    CURSOR c_employees IS
        SELECT em.emp_id,  em.first_name,
               em.last_name, em.salary,
               SUM(sal.amount) AS total_sales_2019
        FROM emp em, sales sal
        WHERE sal.created_date >= DATE '2019-01-01'
          AND sal.created_date <  DATE '2020-01-01'
          and sal.emp_id = em.emp_id
        GROUP BY em.emp_id,em.first_name, em.last_name,  em.salary
        HAVING SUM(sal.amount) > 5000;

    l_updated_rows NUMBER := 0;
BEGIN
    FOR r_employee IN c_employees LOOP
        UPDATE emp
           SET salary = salary * 1.10
           WHERE  emp_id = r_employee.emp_id;

        l_updated_rows := l_updated_rows + SQL%ROWCOUNT;

        DBMS_OUTPUT.PUT_LINE(
            'Actualizado: ' || r_employee.first_name || ' ' || r_employee.last_name || ' | Ventas 2019: ' || TO_CHAR(r_employee.total_sales_2019, 'FM999G999G990D00') );
    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'Total de empleados actualizados: ' || l_updated_rows
    );
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(
            'Error: ' || SQLERRM
        );
        RAISE;
END;
/