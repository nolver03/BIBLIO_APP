SET SERVEROUTPUT ON;

-- 1. ÚNICA TABLA CREADA CON BLOQUE PL/SQL (CATEGORIA)
DECLARE
    v_count NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count FROM user_tables WHERE table_name = 'CATEGORIA';
    IF v_count = 0 THEN
        EXECUTE IMMEDIATE '
            CREATE TABLE categoria (
                id_categoria     NUMBER NOT NULL,
                nombre_categoria VARCHAR2(100) NOT NULL,
                descripcion      VARCHAR2(250),
                estado           CHAR(1) DEFAULT ''A'' NOT NULL,
                CONSTRAINT pk_categoria PRIMARY KEY (id_categoria)
                    USING INDEX TABLESPACE TS_VENTAS_INDEX,
                CONSTRAINT uq_categoria_nombre UNIQUE (nombre_categoria)
                    USING INDEX TABLESPACE TS_VENTAS_INDEX,
                CONSTRAINT ck_categoria_estado CHECK (estado IN (''A'', ''I''))
            ) TABLESPACE TS_VENTAS_DATA
        ';
        DBMS_OUTPUT.PUT_LINE('✔ Tabla CATEGORIA creada.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('⚠ Tabla CATEGORIA ya existe.');
    END IF;
END;
/

CREATE SEQUENCE seq_categoria_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

CREATE OR REPLACE TRIGGER trg_categoria_bi
BEFORE INSERT ON categoria
FOR EACH ROW
BEGIN
    IF :NEW.id_categoria IS NULL THEN
        SELECT seq_categoria_id.NEXTVAL INTO :NEW.id_categoria FROM DUAL;
    END IF;
END;
/

-- 2. TABLAS NORMALES
CREATE TABLE libro (
    id_libro         NUMBER NOT NULL,
    titulo           VARCHAR2(150) NOT NULL,
    autor            VARCHAR2(100) NOT NULL,
    isbn             VARCHAR2(20),
    id_categoria     NUMBER,
    stock_disponible NUMBER DEFAULT 0 NOT NULL,
    estado           CHAR(1) DEFAULT 'A' NOT NULL,
    CONSTRAINT pk_libro PRIMARY KEY (id_libro)
        USING INDEX TABLESPACE TS_VENTAS_INDEX,
    CONSTRAINT uq_libro_isbn UNIQUE (isbn)
        USING INDEX TABLESPACE TS_VENTAS_INDEX,
    CONSTRAINT fk_libro_categoria FOREIGN KEY (id_categoria)
        REFERENCES categoria(id_categoria),
    CONSTRAINT ck_libro_stock CHECK (stock_disponible >= 0),
    CONSTRAINT ck_libro_estado CHECK (estado IN ('A', 'I'))
) TABLESPACE TS_VENTAS_DATA;

CREATE SEQUENCE seq_libro_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

CREATE OR REPLACE TRIGGER trg_libro_bi
BEFORE INSERT ON libro
FOR EACH ROW
BEGIN
    IF :NEW.id_libro IS NULL THEN
        SELECT seq_libro_id.NEXTVAL INTO :NEW.id_libro FROM DUAL;
    END IF;
END;
/


--------------------------------------------------------------------------------------------------------------------------------------------------------------


CREATE TABLE usuario_sistema (
    id_usuario   NUMBER NOT NULL,
    nombre       VARCHAR2(100) NOT NULL,
    correo       VARCHAR2(100) NOT NULL,
    pass_hash    VARCHAR2(256) NOT NULL,
    tipo_usuario VARCHAR2(30) NOT NULL,
    estado       VARCHAR2(20) DEFAULT 'Activo' NOT NULL,
    fecha_alta   DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT pk_usuario_sistema PRIMARY KEY (id_usuario)
        USING INDEX TABLESPACE TS_VENTAS_INDEX,
    CONSTRAINT uq_usuario_correo UNIQUE (correo)
        USING INDEX TABLESPACE TS_VENTAS_INDEX,
    CONSTRAINT ck_usuario_tipo CHECK (tipo_usuario IN ('Estudiante', 'Docente', 'Bibliotecario')),
    CONSTRAINT ck_usuario_estado CHECK (estado IN ('Activo', 'Suspendido', 'Inactivo'))
) TABLESPACE TS_VENTAS_DATA;

CREATE SEQUENCE seq_usuario_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

CREATE OR REPLACE TRIGGER trg_usuario_bi
BEFORE INSERT ON usuario_sistema
FOR EACH ROW
BEGIN
    IF :NEW.id_usuario IS NULL THEN
        SELECT seq_usuario_id.NEXTVAL INTO :NEW.id_usuario FROM DUAL;
    END IF;
END;
/

ALTER TABLE usuario_sistema
ADD (usuario_bd VARCHAR2(30));

ALTER TABLE usuario_sistema
ADD CONSTRAINT uq_usuario_bd UNIQUE (usuario_bd)
    USING INDEX TABLESPACE TS_VENTAS_INDEX;
    
--------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE prestamo (
    id_prestamo               NUMBER NOT NULL,
    id_libro                  NUMBER NOT NULL,
    id_usuario                NUMBER NOT NULL,
    fecha_prestamo            DATE DEFAULT SYSDATE NOT NULL,
    fecha_devolucion_esperada DATE NOT NULL,
    fecha_devolucion_real     DATE,
    estado_prestamo           VARCHAR2(20) DEFAULT 'Activo' NOT NULL,
    observaciones             VARCHAR2(255),
    CONSTRAINT pk_prestamo PRIMARY KEY (id_prestamo)
        USING INDEX TABLESPACE TS_VENTAS_INDEX,
    CONSTRAINT fk_pres_libro FOREIGN KEY (id_libro)
        REFERENCES libro(id_libro),
    CONSTRAINT fk_pres_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuario_sistema(id_usuario),
    CONSTRAINT ck_prestamo_estado CHECK (estado_prestamo IN ('Activo', 'Devuelto', 'Vencido')),
    CONSTRAINT ck_prestamo_fechas CHECK (fecha_devolucion_esperada >= fecha_prestamo)
) TABLESPACE TS_VENTAS_DATA;

CREATE SEQUENCE seq_prestamo_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

CREATE OR REPLACE TRIGGER trg_prestamo_bi
BEFORE INSERT ON prestamo
FOR EACH ROW
BEGIN
    IF :NEW.id_prestamo IS NULL THEN
        SELECT seq_prestamo_id.NEXTVAL INTO :NEW.id_prestamo FROM DUAL;
    END IF;
END;
/

-- TABLA HISTORIAL (estilo Tablas.sql)
CREATE TABLE historial (
    id_historial    NUMBER NOT NULL,
    tabla_afectada  VARCHAR2(50) NOT NULL,
    id_registro     NUMBER NOT NULL,
    accion          VARCHAR2(20) NOT NULL,
    usuario_sistema VARCHAR2(50) DEFAULT USER NOT NULL,
    fecha_accion    TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    detalles        VARCHAR2(1000),
    CONSTRAINT pk_historial PRIMARY KEY (id_historial)
        USING INDEX TABLESPACE TS_VENTAS_INDEX,
    CONSTRAINT ck_historial_accion CHECK (accion IN ('INSERT', 'UPDATE', 'DELETE'))
) TABLESPACE TS_VENTAS_DATA;

CREATE SEQUENCE seq_historial_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

CREATE OR REPLACE TRIGGER trg_historial_bi
BEFORE INSERT ON historial
FOR EACH ROW
BEGIN
    IF :NEW.id_historial IS NULL THEN
        SELECT seq_historial_id.NEXTVAL INTO :NEW.id_historial FROM DUAL;
    END IF;
END;
/

-- TABLA LOGS (estilo Tablas.sql)
CREATE TABLE logs (
    id_log  NUMBER NOT NULL,
    mensaje VARCHAR2(4000) NOT NULL,
    usuario VARCHAR2(100) DEFAULT USER NOT NULL,
    fecha   TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT pk_logs PRIMARY KEY (id_log)
        USING INDEX TABLESPACE TS_VENTAS_INDEX
) TABLESPACE TS_VENTAS_DATA;

CREATE SEQUENCE seq_log_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

CREATE OR REPLACE TRIGGER trg_log_bi
BEFORE INSERT ON logs
FOR EACH ROW
BEGIN
    IF :NEW.id_log IS NULL THEN
        SELECT seq_log_id.NEXTVAL INTO :NEW.id_log FROM DUAL;
    END IF;
END;
/

-- ÍNDICES SECUNDARIOS
CREATE INDEX idx_libro_titulo       ON libro (titulo) TABLESPACE TS_VENTAS_INDEX;
CREATE INDEX idx_libro_autor        ON libro (autor) TABLESPACE TS_VENTAS_INDEX;
CREATE INDEX idx_libro_categoria    ON libro (id_categoria) TABLESPACE TS_VENTAS_INDEX;
CREATE INDEX idx_usuario_nombre     ON usuario_sistema (nombre) TABLESPACE TS_VENTAS_INDEX;
CREATE INDEX idx_prestamo_usuario   ON prestamo (id_usuario) TABLESPACE TS_VENTAS_INDEX;
CREATE INDEX idx_prestamo_libro     ON prestamo (id_libro) TABLESPACE TS_VENTAS_INDEX;
CREATE INDEX idx_prestamo_estado    ON prestamo (estado_prestamo) TABLESPACE TS_VENTAS_INDEX;
CREATE INDEX idx_historial_tabla    ON historial (tabla_afectada, id_registro) TABLESPACE TS_VENTAS_INDEX;