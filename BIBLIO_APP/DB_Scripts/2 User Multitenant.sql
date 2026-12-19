SET SERVEROUTPUT ON;
BEGIN
    DECLARE
        v_contadorUsuario NUMBER := 0;
    BEGIN
        DBMS_OUTPUT.PUT_LINE(CHR(10)
        || '-----------------------------------------------------' ||
        CHR(10) || 'SERVER OUTPUT, ACTIVADO!');
        
        SELECT COUNT(*) INTO v_contadorUsuario FROM dba_users WHERE  username = 'BIBLIOTECARIO';
        
        IF v_contadorUsuario = 0 THEN
            EXECUTE IMMEDIATE 'CREATE USER BIBLIOTECARIO IDENTIFIED BY "1234567"';
            DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Usuario BIBLIOTECARIO creado correctamente.');
            
            EXECUTE IMMEDIATE 'ALTER USER BIBLIOTECARIO DEFAULT TABLESPACE TS_VENTAS_DATA';
            DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Tablespace por default asignado correctamente = TS_VENTAS_DATA.');
            
            EXECUTE IMMEDIATE 'ALTER USER BIBLIOTECARIO TEMPORARY TABLESPACE TS_VENTAS_TEMP';
            DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Tablespace por TEMPORAL asignado correctamente = TS_VENTAS_TEMP.');
            
            EXECUTE IMMEDIATE 'ALTER USER BIBLIOTECARIO QUOTA UNLIMITED ON TS_VENTAS_DATA';
            DBMS_OUTPUT.PUT_LINE(CHR(10) || 'cCantidad de espacio asignado es: Ilimitado en TS_VENTAS_DATA.');
            
            EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE, DBA TO BIBLIOTECARIO';
            DBMS_OUTPUT.PUT_LINE(CHR(10) || 'Permiso de crear sesiones, crear, trabajar con objetos y administrar en la BD.');
        ELSE
            DBMS_OUTPUT.PUT_LINE(CHR(10) || '- El usuario BIBLIOTECARIO ya existe.');
        END IF;
    END;
        DBMS_OUTPUT.PUT_LINE(CHR(10) || '- SERVER OUTPUT, DESACTIVADO!.' || CHR(10) 
                || '-----------------------------------------------------' );
END;
/

SET SERVEROUTPUT OFF;

--DROP USER BIBLIOTECARIO CASCADE;