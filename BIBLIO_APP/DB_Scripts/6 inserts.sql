--Select * from historial;

INSERT INTO usuario_sistema (nombre, correo, pass_hash, tipo_usuario, estado, fecha_alta)
VALUES (
    'María Fernanda Solís',
    'm.solis@biblioteca.edu',
    'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
    'Bibliotecario',
    'Activo',
    DATE '2026-01-15'
);

INSERT INTO usuario_sistema (nombre, correo, pass_hash, tipo_usuario, estado, fecha_alta)
VALUES (
    'Carlos Eduardo Rojas',
    'crojas@biblioteca.edu',
    '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92',
    'Docente',
    'Activo',
    DATE '2026-02-10'
);

INSERT INTO usuario_sistema (nombre, correo, pass_hash, tipo_usuario, estado, fecha_alta)
VALUES (
    'Valeria Jiménez Mora',
    'vjimenez@biblioteca.edu',
    '4b227777d4dd1fc61c6f884f48641d02b4d121d3fd328cb08b5531fcacdabf8a',
    'Estudiante',
    'Activo',
    DATE '2026-03-05'
);

INSERT INTO usuario_sistema (nombre, correo, pass_hash, tipo_usuario, estado, fecha_alta)
VALUES (
    'Diego Andrés Vargas',
    'dvargas@biblioteca.edu',
    'ef2d127de37b942baad06145e54b0c619a1f22327b2ebbcfbec78f5564afe39d',
    'Estudiante',
    'Suspendido',
    DATE '2026-03-20'
);

INSERT INTO usuario_sistema (nombre, correo, pass_hash, tipo_usuario, estado, fecha_alta)
VALUES (
    'Lucía Elena Castro',
    'lcastro@biblioteca.edu',
    '7902699be42c8a8e46fbbb4501726517e86b22c56a189f7625a6da49081b2451',
    'Docente',
    'Inactivo',
    DATE '2026-04-01'
);

COMMIT;

-- ============================================================================
-- 1. CATEGORIA (id_categoria se autogenera vía seq_categoria_id / trg_categoria_bi)
-- ============================================================================
INSERT INTO categoria (nombre_categoria, descripcion, estado)
VALUES ('Programación', 'Desarrollo de software, algoritmos y bases de datos', 'A');

INSERT INTO categoria (nombre_categoria, descripcion, estado)
VALUES ('Literatura', 'Novela, cuento y narrativa clásica o contemporánea', 'A');

INSERT INTO categoria (nombre_categoria, descripcion, estado)
VALUES ('Ciencia', 'Física, matemáticas, astronomía y divulgación científica', 'A');

INSERT INTO categoria (nombre_categoria, descripcion, estado)
VALUES ('Historia', 'Historia universal, regional y biografías', 'A');

INSERT INTO categoria (nombre_categoria, descripcion, estado)
VALUES ('Administración', 'Gestión de proyectos, finanzas y organización', 'I');

-- ============================================================================
-- 2. LIBRO (id_libro se autogenera vía seq_libro_id / trg_libro_bi)
-- ============================================================================
INSERT INTO libro (titulo, autor, isbn, id_categoria, stock_disponible, estado)
VALUES ('Clean Code', 'Robert C. Martin', '978-0132350884', 1, 5, 'A');

INSERT INTO libro (titulo, autor, isbn, id_categoria, stock_disponible, estado)
VALUES ('Database System Concepts', 'Abraham Silberschatz', '978-0078022159', 1, 3, 'A');

INSERT INTO libro (titulo, autor, isbn, id_categoria, stock_disponible, estado)
VALUES ('Cien años de soledad', 'Gabriel García Márquez', '978-0307474728', 2, 4, 'A');

INSERT INTO libro (titulo, autor, isbn, id_categoria, stock_disponible, estado)
VALUES ('Breve historia del tiempo', 'Stephen Hawking', '978-0553380163', 3, 2, 'A');

INSERT INTO libro (titulo, autor, isbn, id_categoria, stock_disponible, estado)
VALUES ('Sapiens: De animales a dioses', 'Yuval Noah Harari', '978-0062316097', 4, 0, 'A');

-- ============================================================================
-- 3. PRESTAMO (id_prestamo se autogenera vía seq_prestamo_id / trg_prestamo_bi)
--    Ajusta id_usuario (1, 2, 3) según los IDs reales que tengas en USUARIO_SISTEMA
-- ============================================================================
INSERT INTO prestamo (
    id_libro, id_usuario, fecha_prestamo,
    fecha_devolucion_esperada, fecha_devolucion_real,
    estado_prestamo, observaciones
) VALUES (
    1, 1, DATE '2026-12-01',
    DATE '2026-12-15', NULL,
    'Activo', 'Entrega programada en mostrador principal'
);

INSERT INTO prestamo (
    id_libro, id_usuario, fecha_prestamo,
    fecha_devolucion_esperada, fecha_devolucion_real,
    estado_prestamo, observaciones
) VALUES (
    3, 2, DATE '2026-11-20',
    DATE '2026-12-04', DATE '2026-12-03',
    'Devuelto', 'Devuelto en buen estado'
);

INSERT INTO prestamo (
    id_libro, id_usuario, fecha_prestamo,
    fecha_devolucion_esperada, fecha_devolucion_real,
    estado_prestamo, observaciones
) VALUES (
    4, 3, DATE '2026-11-10',
    DATE '2026-11-24', NULL,
    'Vencido', 'Pendiente de recordatorio por correo'
);

-- ============================================================================
-- 4. HISTORIAL (id_historial se autogenera vía seq_historial_id / trg_historial_bi)
-- ============================================================================
INSERT INTO historial (
    tabla_afectada, id_registro, accion, usuario_sistema, fecha_accion, detalles
) VALUES (
    'CATEGORIA', 1, 'INSERT', USER, CURRENT_TIMESTAMP,
    'Carga inicial de categoría Programación'
);

INSERT INTO historial (
    tabla_afectada, id_registro, accion, usuario_sistema, fecha_accion, detalles
) VALUES (
    'LIBRO', 1, 'INSERT', USER, CURRENT_TIMESTAMP,
    'Carga inicial de libro Clean Code con stock 5'
);

INSERT INTO historial (
    tabla_afectada, id_registro, accion, usuario_sistema, fecha_accion, detalles
) VALUES (
    'PRESTAMO', 1, 'INSERT', USER, CURRENT_TIMESTAMP,
    'Carga inicial de préstamo activo para libro 1'
);

-- ============================================================================
-- 5. LOGS (id_log se autogenera vía seq_log_id / trg_log_bi)
-- ============================================================================
INSERT INTO logs (mensaje, usuario, fecha)
VALUES ('Inserción inicial de categorías, libros y préstamos completada.', USER, SYSTIMESTAMP);

INSERT INTO logs (mensaje, usuario, fecha)
VALUES ('Verificación de restricciones CHECK y FK en esquema biblioteca.', USER, SYSTIMESTAMP);

COMMIT;