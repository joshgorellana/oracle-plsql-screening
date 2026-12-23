CREATE OR REPLACE PROCEDURE jorella1.ejecutar_sentencia_ddl ( p_ddl_statement IN VARCHAR2) IS
 
 -- Excepction
    e_ddl_null          EXCEPTION;
    e_ddl_empty         EXCEPTION;
    e_ddl_not_allowed   EXCEPTION;
    e_ddl_execution     EXCEPTION;

    -- Exception Code
    c_err_null          number := -20001;
    c_err_empty         number := -20002;
    c_err_not_allowed   number := -20003;
    c_err_execution     number := -20004;

    l_statement         VARCHAR2(32000);
    l_first_keyword     VARCHAR2(30);

BEGIN

    l_statement := TRIM(p_ddl_statement);

    -- 1) Check Parameter is not null
    IF l_statement IS NULL THEN
        RAISE e_ddl_null;
    END IF;

    -- 2) Check Parameter length is not empty
    IF LENGTH(l_statement) = 0 THEN
        RAISE e_ddl_empty;
    END IF;
	
	-- 3) First Word of the ddl sentence
	BEGIN
		l_first_keyword := UPPER(REGEXP_SUBSTR(l_statement, '^[[:space:]]*([A-Za-z_]+)', 1, 1, NULL, 1));

		IF l_first_keyword NOT IN ('CREATE', 'ALTER', 'TRUNCATE', 'DROP', 'RENAME') THEN
			RAISE e_ddl_not_allowed;
		END IF;
	END;
	
	-- 5) Execute DDL
    BEGIN
        EXECUTE IMMEDIATE l_statement;

        DBMS_OUTPUT.PUT_LINE('Complete Transaction.');
    EXCEPTION
        WHEN OTHERS THEN
            RAISE e_ddl_execution;
    END;

EXCEPTION
    -- Exceptions
    WHEN e_ddl_null THEN
        RAISE_APPLICATION_ERROR(c_err_null, 'La sentencia DDL no puede ser NULL.');

    WHEN e_ddl_empty THEN
        RAISE_APPLICATION_ERROR(c_err_empty, 'La sentencia DDL no puede estar vacía.');

    WHEN e_ddl_not_allowed THEN
        RAISE_APPLICATION_ERROR(c_err_not_allowed,'Sentencia DDL no permitida: ' || l_first_keyword);

    WHEN e_ddl_execution THEN
        RAISE_APPLICATION_ERROR(c_err_execution,'Error al ejecutar DDL: ' || SQLERRM);
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20099,'Error no esperado: ' || SQLCODE || '-' || SQLERRM);

END ejecutar_sentencia_ddl;