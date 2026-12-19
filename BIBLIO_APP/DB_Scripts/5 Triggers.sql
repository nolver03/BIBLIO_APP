-- ============================================================================
-- 1. TRIGGER DE HISTORIAL PARA CATEGORIA
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_categoria_hist
AFTER INSERT OR UPDATE OR DELETE ON categoria
FOR EACH ROW
DECLARE
    v_detalles VARCHAR2(1000);
BEGIN
    IF INSERTING THEN
        v_detalles := 'Nueva categoría registrada: ID=' || :NEW.id_categoria ||
                      ', Nombre=' || :NEW.nombre_categoria ||
                      ', Descripción=' || NVL(:NEW.descripcion, 'Sin descripción') ||
                      ', Estado=' || :NEW.estado;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('CATEGORIA', :NEW.id_categoria, 'INSERT', v_detalles);

    ELSIF UPDATING THEN
        v_detalles := 'Categoría actualizada: ID=' || :OLD.id_categoria;
        IF NVL(:OLD.nombre_categoria, ' ') <> NVL(:NEW.nombre_categoria, ' ') THEN
            v_detalles := v_detalles || ' | Nombre: "' || :OLD.nombre_categoria || '" -> "' || :NEW.nombre_categoria || '"';
        END IF;
        IF NVL(:OLD.descripcion, ' ') <> NVL(:NEW.descripcion, ' ') THEN
            v_detalles := v_detalles || ' | Descripción: "' || :OLD.descripcion || '" -> "' || :NEW.descripcion || '"';
        END IF;
        IF NVL(:OLD.estado, ' ') <> NVL(:NEW.estado, ' ') THEN
            v_detalles := v_detalles || ' | Estado: "' || :OLD.estado || '" -> "' || :NEW.estado || '"';
        END IF;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('CATEGORIA', :OLD.id_categoria, 'UPDATE', v_detalles);

    ELSIF DELETING THEN
        v_detalles := 'Categoría eliminada: ID=' || :OLD.id_categoria ||
                      ', Nombre=' || :OLD.nombre_categoria ||
                      ', Estado=' || :OLD.estado;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('CATEGORIA', :OLD.id_categoria, 'DELETE', v_detalles);
    END IF;
END;
/

-- ============================================================================
-- 2. TRIGGER DE HISTORIAL PARA LIBRO
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_libro_hist
AFTER INSERT OR UPDATE OR DELETE ON libro
FOR EACH ROW
DECLARE
    v_detalles VARCHAR2(1500);
BEGIN
    IF INSERTING THEN
        v_detalles := 'Nuevo libro registrado: ID=' || :NEW.id_libro ||
                      ', Título=' || :NEW.titulo ||
                      ', Autor=' || :NEW.autor ||
                      ', ISBN=' || NVL(:NEW.isbn, 'N/A') ||
                      ', Categoría ID=' || NVL(TO_CHAR(:NEW.id_categoria), 'N/A') ||
                      ', Stock=' || :NEW.stock_disponible ||
                      ', Estado=' || :NEW.estado;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('LIBRO', :NEW.id_libro, 'INSERT', v_detalles);

    ELSIF UPDATING THEN
        v_detalles := 'Libro actualizado: ID=' || :OLD.id_libro;
        IF NVL(:OLD.titulo, ' ') <> NVL(:NEW.titulo, ' ') THEN
            v_detalles := v_detalles || ' | Título: "' || :OLD.titulo || '" -> "' || :NEW.titulo || '"';
        END IF;
        IF NVL(:OLD.autor, ' ') <> NVL(:NEW.autor, ' ') THEN
            v_detalles := v_detalles || ' | Autor: "' || :OLD.autor || '" -> "' || :NEW.autor || '"';
        END IF;
        IF NVL(:OLD.isbn, ' ') <> NVL(:NEW.isbn, ' ') THEN
            v_detalles := v_detalles || ' | ISBN: "' || :OLD.isbn || '" -> "' || :NEW.isbn || '"';
        END IF;
        IF NVL(:OLD.id_categoria, -1) <> NVL(:NEW.id_categoria, -1) THEN
            v_detalles := v_detalles || ' | Categoría ID: ' || :OLD.id_categoria || ' -> ' || :NEW.id_categoria;
        END IF;
        IF NVL(:OLD.stock_disponible, -1) <> NVL(:NEW.stock_disponible, -1) THEN
            v_detalles := v_detalles || ' | Stock: ' || :OLD.stock_disponible || ' -> ' || :NEW.stock_disponible;
        END IF;
        IF NVL(:OLD.estado, ' ') <> NVL(:NEW.estado, ' ') THEN
            v_detalles := v_detalles || ' | Estado: "' || :OLD.estado || '" -> "' || :NEW.estado || '"';
        END IF;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('LIBRO', :OLD.id_libro, 'UPDATE', v_detalles);

    ELSIF DELETING THEN
        v_detalles := 'Libro eliminado: ID=' || :OLD.id_libro ||
                      ', Título=' || :OLD.titulo ||
                      ', Autor=' || :OLD.autor ||
                      ', ISBN=' || NVL(:OLD.isbn, 'N/A') ||
                      ', Stock=' || :OLD.stock_disponible;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('LIBRO', :OLD.id_libro, 'DELETE', v_detalles);
    END IF;
END;
/

-- ============================================================================
-- 3. TRIGGER DE HISTORIAL PARA USUARIO_SISTEMA
--    (No se registra pass_hash en el historial por seguridad)
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_usuario_sistema_hist
AFTER INSERT OR UPDATE OR DELETE ON usuario_sistema
FOR EACH ROW
DECLARE
    v_detalles VARCHAR2(1500);
BEGIN
    IF INSERTING THEN
        v_detalles := 'Nuevo usuario registrado: ID=' || :NEW.id_usuario ||
                      ', Nombre=' || :NEW.nombre ||
                      ', Correo=' || :NEW.correo ||
                      ', Tipo=' || :NEW.tipo_usuario ||
                      ', Estado=' || :NEW.estado ||
                      ', Fecha Alta=' || TO_CHAR(:NEW.fecha_alta, 'YYYY-MM-DD');
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('USUARIO_SISTEMA', :NEW.id_usuario, 'INSERT', v_detalles);

    ELSIF UPDATING THEN
        v_detalles := 'Usuario actualizado: ID=' || :OLD.id_usuario;
        IF NVL(:OLD.nombre, ' ') <> NVL(:NEW.nombre, ' ') THEN
            v_detalles := v_detalles || ' | Nombre: "' || :OLD.nombre || '" -> "' || :NEW.nombre || '"';
        END IF;
        IF NVL(:OLD.correo, ' ') <> NVL(:NEW.correo, ' ') THEN
            v_detalles := v_detalles || ' | Correo: "' || :OLD.correo || '" -> "' || :NEW.correo || '"';
        END IF;
        IF NVL(:OLD.pass_hash, ' ') <> NVL(:NEW.pass_hash, ' ') THEN
            v_detalles := v_detalles || ' | Contraseña actualizada';
        END IF;
        IF NVL(:OLD.tipo_usuario, ' ') <> NVL(:NEW.tipo_usuario, ' ') THEN
            v_detalles := v_detalles || ' | Tipo: "' || :OLD.tipo_usuario || '" -> "' || :NEW.tipo_usuario || '"';
        END IF;
        IF NVL(:OLD.estado, ' ') <> NVL(:NEW.estado, ' ') THEN
            v_detalles := v_detalles || ' | Estado: "' || :OLD.estado || '" -> "' || :NEW.estado || '"';
        END IF;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('USUARIO_SISTEMA', :OLD.id_usuario, 'UPDATE', v_detalles);

    ELSIF DELETING THEN
        v_detalles := 'Usuario eliminado: ID=' || :OLD.id_usuario ||
                      ', Nombre=' || :OLD.nombre ||
                      ', Correo=' || :OLD.correo ||
                      ', Tipo=' || :OLD.tipo_usuario;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('USUARIO_SISTEMA', :OLD.id_usuario, 'DELETE', v_detalles);
    END IF;
END;
/

-- ============================================================================
-- 4. TRIGGER DE HISTORIAL PARA PRESTAMO
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_prestamo_hist
AFTER INSERT OR UPDATE OR DELETE ON prestamo
FOR EACH ROW
DECLARE
    v_detalles VARCHAR2(1500);
BEGIN
    IF INSERTING THEN
        v_detalles := 'Nuevo préstamo registrado: ID=' || :NEW.id_prestamo ||
                      ', Libro ID=' || :NEW.id_libro ||
                      ', Usuario ID=' || :NEW.id_usuario ||
                      ', Fecha Préstamo=' || TO_CHAR(:NEW.fecha_prestamo, 'YYYY-MM-DD') ||
                      ', Devolución Esperada=' || TO_CHAR(:NEW.fecha_devolucion_esperada, 'YYYY-MM-DD') ||
                      ', Estado=' || :NEW.estado_prestamo;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('PRESTAMO', :NEW.id_prestamo, 'INSERT', v_detalles);

    ELSIF UPDATING THEN
        v_detalles := 'Préstamo actualizado: ID=' || :OLD.id_prestamo;
        IF NVL(:OLD.id_libro, -1) <> NVL(:NEW.id_libro, -1) THEN
            v_detalles := v_detalles || ' | Libro ID: ' || :OLD.id_libro || ' -> ' || :NEW.id_libro;
        END IF;
        IF NVL(:OLD.id_usuario, -1) <> NVL(:NEW.id_usuario, -1) THEN
            v_detalles := v_detalles || ' | Usuario ID: ' || :OLD.id_usuario || ' -> ' || :NEW.id_usuario;
        END IF;
        IF NVL(:OLD.fecha_prestamo, DATE '1900-01-01') <> NVL(:NEW.fecha_prestamo, DATE '1900-01-01') THEN
            v_detalles := v_detalles || ' | Fecha Préstamo: ' || TO_CHAR(:OLD.fecha_prestamo, 'YYYY-MM-DD') || ' -> ' || TO_CHAR(:NEW.fecha_prestamo, 'YYYY-MM-DD');
        END IF;
        IF NVL(:OLD.fecha_devolucion_esperada, DATE '1900-01-01') <> NVL(:NEW.fecha_devolucion_esperada, DATE '1900-01-01') THEN
            v_detalles := v_detalles || ' | Devolución Esperada: ' || TO_CHAR(:OLD.fecha_devolucion_esperada, 'YYYY-MM-DD') || ' -> ' || TO_CHAR(:NEW.fecha_devolucion_esperada, 'YYYY-MM-DD');
        END IF;
        IF NVL(:OLD.fecha_devolucion_real, DATE '1900-01-01') <> NVL(:NEW.fecha_devolucion_real, DATE '1900-01-01') THEN
            v_detalles := v_detalles || ' | Devolución Real: ' || NVL(TO_CHAR(:OLD.fecha_devolucion_real, 'YYYY-MM-DD'), 'NULL') || ' -> ' || NVL(TO_CHAR(:NEW.fecha_devolucion_real, 'YYYY-MM-DD'), 'NULL');
        END IF;
        IF NVL(:OLD.estado_prestamo, ' ') <> NVL(:NEW.estado_prestamo, ' ') THEN
            v_detalles := v_detalles || ' | Estado: "' || :OLD.estado_prestamo || '" -> "' || :NEW.estado_prestamo || '"';
        END IF;
        IF NVL(:OLD.observaciones, ' ') <> NVL(:NEW.observaciones, ' ') THEN
            v_detalles := v_detalles || ' | Observaciones: "' || :OLD.observaciones || '" -> "' || :NEW.observaciones || '"';
        END IF;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('PRESTAMO', :OLD.id_prestamo, 'UPDATE', v_detalles);

    ELSIF DELETING THEN
        v_detalles := 'Préstamo eliminado: ID=' || :OLD.id_prestamo ||
                      ', Libro ID=' || :OLD.id_libro ||
                      ', Usuario ID=' || :OLD.id_usuario ||
                      ', Estado=' || :OLD.estado_prestamo;
        INSERT INTO historial (tabla_afectada, id_registro, accion, detalles)
        VALUES ('PRESTAMO', :OLD.id_prestamo, 'DELETE', v_detalles);
    END IF;
END;
/

-- ============================================================================
-- 5. TRIGGERS COMPLEMENTARIOS (OPCIONALES, ESTILO Triggers.sql)
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_prestamo_devolucion_fecha
BEFORE UPDATE OF estado_prestamo ON prestamo
FOR EACH ROW
BEGIN
    IF :NEW.estado_prestamo = 'Devuelto' AND :NEW.fecha_devolucion_real IS NULL THEN
        :NEW.fecha_devolucion_real := SYSDATE;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_validar_stock_libro
BEFORE INSERT OR UPDATE OF stock_disponible ON libro
FOR EACH ROW
BEGIN
    IF :NEW.stock_disponible < 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'El stock disponible del libro no puede ser negativo.');
    END IF;
END;
/