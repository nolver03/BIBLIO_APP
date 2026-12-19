----PROCEDIMIENTO ALMACENADO PARA VALIDAR EL USUARIO

CREATE OR REPLACE PROCEDURE SP_VALIDAR_LOGIN_USUARIO (
    p_usuario_bd     IN  VARCHAR2,
    p_pass_hash   IN  VARCHAR2,
    p_valido      OUT NUMBER,
    p_nombre      OUT VARCHAR2,
    p_tipo_usuario      OUT VARCHAR2
) AS
BEGIN
    SELECT 1, U.NOMBRE, U.TIPO_USUARIO
    INTO p_valido, p_nombre, p_tipo_usuario 
    FROM USUARIO_SISTEMA U 
    WHERE LOWER(U.USUARIO_BD) = LOWER(p_usuario_bd)
    AND U.PASS_HASH = p_pass_hash;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_valido := 0;
        p_nombre := NULL;
        p_tipo_usuario := NULL;
END;
/

--SELECT * FROM USUARIO_SISTEMA;

--UPDATE USUARIO_SISTEMA SET USUARIO_BD = 'LuciaUser' WHERE NOMBRE = 'Lucía Elena Castro';




