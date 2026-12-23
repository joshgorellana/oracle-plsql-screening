--------------------------------------------------------------------------------
-- Script:  02_q3_proc_ejecutar_ddl.sql
-- Autor:   Joshua Orellana
-- Desc:    Pregunta 3 - Procedimiento para ejecución controlada de DDL dinámico
--------------------------------------------------------------------------------

CREATE OR REPLACE PROCEDURE ejecutar_sentencia_ddl (
    p_ddl_statement IN VARCHAR2
) IS
    -- Excepciones personalizadas
    e_ddl_null          EXCEPTION;
    e_ddl_empty         EXCEPTION;
    e_ddl_not_allowed   EXCEPTION;
    e_ddl_execution     EXCEPTION;

    -- Códigos de error de aplicación
    c_err_null          CONSTANT NUMBER := -20001;
    c_err_empty         CONSTANT NUMBER := -20002;
    c_err_not_allowed   CONSTANT NUMBER := -20003;
    c_err_execution     CONSTANT NUMBER := -20004;

    l_statement         VARCHAR2(32000);
    l_first_keyword     VARCHAR2(30);
BEGIN
    l_statement := TRIM(p_ddl_statement);

    -- 1) Validar parámetro NULL
    IF l_statement IS NULL THEN
        RAISE e_ddl_null;
    END IF;

    -- 2) Validar cadena vacía
    IF LENGTH(l_statement) = 0 THEN
        RAISE e_ddl_empty;
    END IF;

    -- 3) Extraer primera palabra y validar lista blanca DDL
    l_first_keyword := UPPER(REGEXP_SUBSTR(l_statement, '^[[:space:]]*([A-Za-z_]+)', 1, 1, NULL, 1));

    IF l_first_keyword NOT IN ('CREATE', 'ALTER', 'TRUNCATE', 'DROP', 'RENAME') THEN
        RAISE e_ddl_not_allowed;
    END IF;

    -- 4) Ejecutar DDL dinámico
    BEGIN
        EXECUTE IMMEDIATE l_statement;
        DBMS_OUTPUT.PUT_LINE('Complete Transaction.');
    EXCEPTION
        WHEN OTHERS THEN
            RAISE e_ddl_execution;
    END;

EXCEPTION
    WHEN e_ddl_null THEN
        RAISE_APPLICATION_ERROR(c_err_null, 'La sentencia DDL no puede ser NULL.');
    WHEN e_ddl_empty THEN
        RAISE_APPLICATION_ERROR(c_err_empty, 'La sentencia DDL no puede estar vacía.');
    WHEN e_ddl_not_allowed THEN
        RAISE_APPLICATION_ERROR(c_err_not_allowed, 'Sentencia DDL no permitida: ' || l_first_keyword);
    WHEN e_ddl_execution THEN
        RAISE_APPLICATION_ERROR(c_err_execution, 'Error al ejecutar DDL: ' || SQLERRM);
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20099, 'Error no esperado: ' || SQLCODE || ' - ' || SQLERRM);
END ejecutar_sentencia_ddl;
/