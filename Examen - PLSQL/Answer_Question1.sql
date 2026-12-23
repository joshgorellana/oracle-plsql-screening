DECLARE
    CURSOR c_employees IS
        SELECT e.emp_id,
               e.first_name,
               e.last_name,
               e.salary,
               SUM(s.amount) AS total_sales_2019
        FROM emp e
        JOIN sales s
          ON s.emp_id = e.emp_id
        WHERE s.created_date >= DATE '2019-01-01'
          AND s.created_date <  DATE '2020-01-01'
        GROUP BY
            e.emp_id,
            e.first_name,
            e.last_name,
            e.salary
        HAVING SUM(s.amount) > 5000;

    l_updated_rows PLS_INTEGER := 0;
BEGIN
    FOR r_employee IN c_employees LOOP
        UPDATE emp
           SET salary = salary * 1.10
         WHERE CURRENT OF c_employees;

        l_updated_rows := l_updated_rows + SQL%ROWCOUNT;

        DBMS_OUTPUT.PUT_LINE(
            'Actualizado: ' ||
            r_employee.first_name || ' ' ||
            r_employee.last_name ||
            ' | Ventas 2019: ' ||
            TO_CHAR(r_employee.total_sales_2019, 'FM999G999G990D00')
        );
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