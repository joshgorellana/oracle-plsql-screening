# Oracle SQL & PL/SQL Developer Screening

Portafolio técnico con la resolución documentada de una evaluación de **Oracle SQL y PL/SQL** (esquema `EMP` y `SALES`). El objetivo de este repositorio no es solo mostrar que las consultas compilan, sino dejar un entorno **reproducible, auditable y fácil de revisar**.

## Qué se está haciendo en este repositorio

1. **Preparación del entorno (`sql/01_schema_and_seed.sql`)**: crea las tablas `EMP` y `SALES` con sus relaciones y carga los datos de prueba eliminando dependencias rígidas de esquema para que cualquier evaluador pueda ejecutarlo en su propia instancia.
2. **Consulta analítica (`sql/02_q1_avg_salary_by_dept.sql`)**: calcula el salario promedio por departamento redondeado a 2 decimales. Incluye la versión con función de ventana (`OVER (PARTITION BY)`) por rendimiento y la subconsulta correlacionada como referencia.
3. **Cursor y control transaccional (`plsql/01_q2_cursor_raise_2019.sql`)**: identifica empleados con ventas superiores a `$5,000` en 2019, aplica el incremento del `10%`, registra el avance con `DBMS_OUTPUT` y protege la operación con `COMMIT` / `ROLLBACK`.
4. **DDL dinámico seguro (`plsql/02_q3_proc_ejecutar_ddl.sql` y `plsql/03_q3_anonymous_block_tests.sql`)**: implementa `ejecutar_sentencia_ddl` con validación de `NULL`/vacío, lista blanca de comandos (`CREATE`, `ALTER`, `TRUNCATE`, `DROP`, `RENAME`) y códigos de error personalizados (`-20001` a `-20099`), junto con pruebas de éxito y fallo.
5. **Documentación y QA (`docs/SafePaaS_Oracle_PLSQL_Screening_JoshuaOrellana_v2.docx`)**: reúne el enunciado mejorado, tablas de referencia y observaciones de calidad.

## Estructura

```text
oracle-plsql-developer-screening/
├── .gitignore
├── README.md
├── sql/
│   ├── 01_schema_and_seed.sql
│   └── 02_q1_avg_salary_by_dept.sql
├── plsql/
│   ├── 01_q2_cursor_raise_2019.sql
│   ├── 02_q3_proc_ejecutar_ddl.sql
│   └── 03_q3_anonymous_block_tests.sql
└── docs/
    └── SafePaaS_Oracle_PLSQL_Screening_JoshuaOrellana_v2.docx