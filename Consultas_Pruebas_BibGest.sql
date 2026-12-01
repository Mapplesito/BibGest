
-- ============================================================
-- PROYECTO: BibGest
-- ENTREGA 4: CONSULTAS SQL Y PRUEBAS DE FUNCIONAMIENTO
-- MOTOR: PostgreSQL 15.19
-- BASE DE DATOS: bibgest_db
-- ============================================================


-- ============================================================
-- 1. CONSULTA GENERAL DE PRESTAMOS
-- Relaciona libros, lectores y prestamos mediante JOIN.
-- ============================================================

SELECT
    p.id AS prestamo_id,
    l.titulo AS libro,
    le.nombre AS lector,
    p.fecha_prestamo,
    p.fecha_limite,
    p.fecha_devolucion_real,
    p.estado
FROM prestamos p
INNER JOIN libros l ON p.libro_id = l.id
INNER JOIN lectores le ON p.lector_id = le.id
ORDER BY p.id;


-- ============================================================
-- 2. CONSULTAR PRESTAMOS ACTIVOS
-- ============================================================

SELECT
    p.id,
    l.titulo AS libro,
    le.nombre AS lector,
    p.fecha_prestamo,
    p.fecha_limite,
    p.estado
FROM prestamos p
INNER JOIN libros l ON p.libro_id = l.id
INNER JOIN lectores le ON p.lector_id = le.id
WHERE p.estado = 'Activo'
ORDER BY p.id;


-- ============================================================
-- 3. CONSULTAR PRESTAMOS DEVUELTOS
-- ============================================================

SELECT
    p.id,
    l.titulo AS libro,
    le.nombre AS lector,
    p.fecha_prestamo,
    p.fecha_devolucion_real,
    p.estado
FROM prestamos p
INNER JOIN libros l ON p.libro_id = l.id
INNER JOIN lectores le ON p.lector_id = le.id
WHERE p.estado = 'Devuelto'
ORDER BY p.id;


-- ============================================================
-- 4. CONSULTAR LIBROS DISPONIBLES
-- ============================================================

SELECT
    id,
    titulo,
    autor,
    estado
FROM libros
WHERE estado = 'Disponible'
ORDER BY titulo;


-- ============================================================
-- 5. CONSULTAR LIBROS PRESTADOS
-- ============================================================

SELECT
    l.id,
    l.titulo,
    l.autor,
    l.estado
FROM libros l
WHERE l.estado = 'Prestado'
ORDER BY l.titulo;


-- ============================================================
-- 6. COMPROBAR ESTADO DE LIBROS Y PRESTAMOS ACTIVOS
-- ============================================================

SELECT
    l.id,
    l.titulo,
    l.estado AS estado_libro,
    p.estado AS estado_prestamo
FROM libros l
LEFT JOIN prestamos p
    ON l.id = p.libro_id
    AND p.estado = 'Activo'
ORDER BY l.id;


-- ============================================================
-- 7. CONTAR REGISTROS DE CADA TABLA
-- ============================================================

SELECT
    (SELECT COUNT(*) FROM libros) AS total_libros,
    (SELECT COUNT(*) FROM lectores) AS total_lectores,
    (SELECT COUNT(*) FROM prestamos) AS total_prestamos;


-- ============================================================
-- 8. PRUEBA DE INTEGRIDAD: LIBRO INEXISTENTE
-- Debe mostrar un NOTICE de rechazo.
-- No deja registros en la base de datos.
-- ============================================================

DO $$
BEGIN
    BEGIN
        INSERT INTO prestamos (
            libro_id, lector_id,
            fecha_prestamo, fecha_limite, estado
        )
        VALUES (
            999999, 4,
            CURRENT_DATE, CURRENT_DATE + 7, 'Activo'
        );

        RAISE NOTICE 'ERROR: Se permitió un libro inexistente';

    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'CORRECTO: PostgreSQL rechazó el libro inexistente';
    END;
END;
$$;


-- ============================================================
-- 9. PRUEBA DE INTEGRIDAD: LECTOR INEXISTENTE
-- ============================================================

DO $$
BEGIN
    BEGIN
        INSERT INTO prestamos (
            libro_id, lector_id,
            fecha_prestamo, fecha_limite, estado
        )
        VALUES (
            5, 999999,
            CURRENT_DATE, CURRENT_DATE + 7, 'Activo'
        );

        RAISE NOTICE 'ERROR: Se permitió un lector inexistente';

    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'CORRECTO: PostgreSQL rechazó el lector inexistente';
    END;
END;
$$;


-- ============================================================
-- 10. PRUEBA: UN LIBRO NO PUEDE TENER DOS PRESTAMOS ACTIVOS
-- ============================================================

DO $$
BEGIN
    BEGIN
        INSERT INTO prestamos (
            libro_id, lector_id,
            fecha_prestamo, fecha_limite, estado
        )
        VALUES (
            1, 4,
            CURRENT_DATE, CURRENT_DATE + 7, 'Activo'
        );

        RAISE NOTICE 'ERROR: Se permitió un préstamo duplicado';

    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'CORRECTO: PostgreSQL rechazó el préstamo duplicado';
    END;
END;
$$;


-- ============================================================
-- 11. PRUEBA: UN LECTOR NO PUEDE TENER DOS PRESTAMOS ACTIVOS
-- ============================================================

DO $$
BEGIN
    BEGIN
        INSERT INTO prestamos (
            libro_id, lector_id,
            fecha_prestamo, fecha_limite, estado
        )
        VALUES (
            5, 1,
            CURRENT_DATE, CURRENT_DATE + 7, 'Activo'
        );

        RAISE NOTICE 'ERROR: Se permitió un segundo préstamo activo';

    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'CORRECTO: PostgreSQL rechazó el segundo préstamo activo';
    END;
END;
$$;


-- ============================================================
-- 12. PRUEBA: FECHAS INVALIDAS
-- ============================================================

DO $$
BEGIN
    BEGIN
        INSERT INTO prestamos (
            libro_id, lector_id,
            fecha_prestamo, fecha_limite, estado
        )
        VALUES (
            5, 4,
            CURRENT_DATE, CURRENT_DATE - 1, 'Activo'
        );

        RAISE NOTICE 'ERROR: Se permitió una fecha límite inválida';

    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'CORRECTO: PostgreSQL rechazó las fechas inválidas';
    END;
END;
$$;


-- ============================================================
-- 13. PRUEBA: DOCUMENTO DUPLICADO
-- ============================================================

DO $$
BEGIN
    BEGIN
        INSERT INTO lectores (nombre, documento, correo)
        VALUES (
            'Lector de prueba',
            '1234567890',
            'prueba@bibgest.com'
        );

        RAISE NOTICE 'ERROR: Se permitió un documento duplicado';

    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'CORRECTO: PostgreSQL rechazó el documento duplicado';
    END;
END;
$$;


