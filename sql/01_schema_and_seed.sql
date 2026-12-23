/*---

## 3. Archivo: `sql/01_schema_and_seed.sql`

```sql*/
--------------------------------------------------------------------------------
-- Script:  01_schema_and_seed.sql
-- Autor:   Joshua Orellana
-- Desc:    Creación de tablas EMP y SALES + carga de datos de prueba
--------------------------------------------------------------------------------

CREATE TABLE emp (
    emp_id       NUMBER PRIMARY KEY,
    first_name   VARCHAR2(50) NOT NULL,
    last_name    VARCHAR2(50) NOT NULL,
    mgr_id       NUMBER,
    dept_id      NUMBER NOT NULL,
    salary       NUMBER(10, 2) NOT NULL,
    created_date DATE DEFAULT SYSDATE
);

CREATE TABLE sales (
    sale_id      NUMBER PRIMARY KEY,
    emp_id       NUMBER NOT NULL,
    amount       NUMBER(12, 2) NOT NULL,
    product_name VARCHAR2(100) NOT NULL,
    created_date DATE DEFAULT SYSDATE,
    CONSTRAINT fk_sales_emp FOREIGN KEY (emp_id) REFERENCES emp(emp_id)
);

-- Carga de empleados (10 registros del dataset proporcionado)
INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (1,  'Larry',     'Ellison',   NULL, 10, 5000, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (2,  'Juan',      'Perez',     1,    10, 3500, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (3,  'Keith',     'Block',     1,    10, 3800, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (4,  'Mark',      'Salser',    3,    20, 2850, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (6,  'Alejandro', 'Perez',     4,    30, 1600, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (7,  'Andrea',    'Barlow',    1,    10, 3200, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (8,  'Matias',    'Perez',     3,    20, 2390, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (9,  'Mark',      'Hurd',      1,    10, 2950, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (10, 'Juan',      'Gutierrez', 9,    30,  800, SYSDATE);

INSERT INTO emp (emp_id, first_name, last_name, mgr_id, dept_id, salary, created_date)
VALUES (11, 'Rodrigo',   'Perez',     8,    30, 1280, SYSDATE);

-- Carga de ventas
INSERT INTO sales (sale_id, emp_id, amount, product_name, created_date)
VALUES (1, 11,  5000, 'Oracle DB 10.g Lic', TO_DATE('02/02/2019 13:05', 'DD/MM/YYYY HH24:MI'));

INSERT INTO sales (sale_id, emp_id, amount, product_name, created_date)
VALUES (2,  8, 10000, 'BIEE Support',       TO_DATE('15/02/2019 15:35', 'DD/MM/YYYY HH24:MI'));

INSERT INTO sales (sale_id, emp_id, amount, product_name, created_date)
VALUES (3, 11,  5000, 'Oracle DB 11.g Lic', TO_DATE('16/02/2020 15:35', 'DD/MM/YYYY HH24:MI'));

INSERT INTO sales (sale_id, emp_id, amount, product_name, created_date)
VALUES (4,  9,  7500, 'OBS Imp',            TO_DATE('16/02/2019 16:30', 'DD/MM/YYYY HH24:MI'));

INSERT INTO sales (sale_id, emp_id, amount, product_name, created_date)
VALUES (5,  9, 15000, 'APEX Install',       TO_DATE('16/02/2019 18:30', 'DD/MM/YYYY HH24:MI'));

INSERT INTO sales (sale_id, emp_id, amount, product_name, created_date)
VALUES (6, 11,  5000, 'Oracle DB 10.g Lic', TO_DATE('16/02/2020 18:32', 'DD/MM/YYYY HH24:MI'));

INSERT INTO sales (sale_id, emp_id, amount, product_name, created_date)
VALUES (7,  4,  2500, 'OBS mant e imp',     TO_DATE('17/02/2019 10:42', 'DD/MM/YYYY HH24:MI'));

INSERT INTO sales (sale_id, emp_id, amount, product_name, created_date)
VALUES (8,  4,  2500, 'OBS mant e imp',     TO_DATE('18/02/2019 10:42', 'DD/MM/YYYY HH24:MI'));

COMMIT;