--------------------------------------------------------------------------------
-- Script:  03_q3_anonymous_block_tests.sql
-- Autor:   Joshua Orellana
-- Desc:    Pregunta 3 - Bloques anónimos de prueba (éxito y error controlado)
--------------------------------------------------------------------------------

SET SERVEROUTPUT ON;

-- Caso 1: Sentencia DDL válida (Debe imprimir: Complete Transaction.)
BEGIN
    ejecutar_sentencia_ddl(
        'CREATE TABLE test_table (
            id NUMBER PRIMARY KEY,
            description VARCHAR2(100),
            created_date DATE DEFAULT SYSDATE
        )'
    );
END;
/

-- Caso 2: Sentencia NO permitida (Debe lanzar ORA-20003)
BEGIN
    ejecutar_sentencia_ddl('SELECT * FROM emp');
END;
/

-- Caso 3: Sentencia NULL (Debe lanzar ORA-20001)
BEGIN
    ejecutar_sentencia_ddl(NULL);
END;
/