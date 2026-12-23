--------------------------------------------------------------------------------
-- Script:  02_q1_avg_salary_by_dept.sql
-- Autor:   Joshua Orellana
-- Desc:    Pregunta 1 - Salario promedio por departamento (redondeado a 2 dec)
--------------------------------------------------------------------------------

-- Opción A (Recomendada): Función analítica de ventana OVER (PARTITION BY)
SELECT e.first_name,
       e.last_name,
       e.dept_id,
       e.salary,
       ROUND(AVG(e.salary) OVER (PARTITION BY e.dept_id), 2) AS avg_salary_by_depto
  FROM emp e
 ORDER BY e.emp_id;

-- Opción B: Subconsulta correlacionada (equivalente lógico)
SELECT e.first_name,
       e.last_name,
       e.dept_id,
       e.salary,
       ROUND((SELECT AVG(e2.salary)
                FROM emp e2
               WHERE e2.dept_id = e.dept_id), 2) AS avg_salary_by_depto
  FROM emp e
 ORDER BY e.emp_id;