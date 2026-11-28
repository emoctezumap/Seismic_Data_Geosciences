
-- =====================================================
-- PROYECTO: PoliMercado
-- Escuela Superior de Computo - IPN
-- Gestor: PostgreSQL
-- Archivo: DML.sql
-- =====================================================

BEGIN;

-- 1. ESCUELA

INSERT INTO ESCUELA (id_escuela, nombre)
VALUES
    (1, 'ESCOM'),
    (2, 'ESIME'),
    (3, 'UPIICSA'),
    (4, 'ESIA');

-- 2. CLIENTE

INSERT INTO CLIENTE
(id_cliente, nombre, telefono_whatsapp, id_escuela)
VALUES
    (1, 'Carlos', '5500000001', 1),
    (2, 'Misael', '5500000002', 2),
    (3, 'Ana',    '5500000003', 1),
    (4, 'Laura',  '5500000004', 3),
    (5, 'Miguel', '5500000005', 4),
    (6, 'Sofia',  '5500000006', 2);

-- 3. ESTUDIANTE

INSERT INTO ESTUDIANTE
(id_cliente, boleta, carrera)
VALUES
    (1, '2026000001', 'Sistemas Computacionales'),
    (2, '2026000002', 'Ingenieria Electronica'),
    (3, '2026000003', 'Sistemas Computacionales'),
    (5, '2026000005', 'Ingenieria Civil');

-- 4. DOCENTE_ADMINISTRATIVO

INSERT INTO DOCENTE_ADMINISTRATIVO
(id_cliente, num_empleado, departamento)
VALUES
    (4, 'EMP001', 'Administracion'),
    (6, 'EMP002', 'Electronica');

-- 5. PRODUCTO

INSERT INTO PRODUCTO
(id_producto, nombre, categoria, precio_costo,
 precio_venta, stock_disponible, es_global,
 imagen_url, id_escuela, id_vendedor, creado_en)
VALUES
    (1, 'Cuaderno', 'Papelería',
     35, 50, 20, TRUE, NULL, 1, 1, '2026-11-01'),

    (2, 'Boligrafo', 'Papelería',
     10, 20, 40, TRUE, NULL, 1, 3, '2026-11-01'),

    (3, 'Calculadora', 'Electronica',
     300, 450, 10, FALSE, NULL, 2, 2, '2026-11-02'),

    (4, 'Audifonos', 'Electronica',
     400, 650, 8, TRUE, NULL, 3, 4, '2026-11-02'),

    (5, 'Mochila', 'Accesorios',
     250, 400, 15, FALSE, NULL, 4, 5, '2026-11-03'),

    (6, 'Memoria USB', 'Electronica',
     100, 180, 25, TRUE, NULL, 2, 6, '2026-11-03');

-- 6. COMPRA

INSERT INTO COMPRA
(id_compra, fecha_hora, monto_total,
 estado_pago, metodo_pago, id_cliente)
VALUES
    (1, '2026-11-10 10:00:00', 70,
     'Pagado', 'Efectivo', 2),

    (2, '2026-11-11 12:30:00', 450,
     'Pagado', 'Transferencia', 1),

    (3, '2026-11-12 13:00:00', 100,
     'Pagado', 'Efectivo', 3),

    (4, '2026-11-13 15:00:00', 650,
     'Pendiente', 'Transferencia', 5);

-- 7. DETALLE_COMPRA

INSERT INTO DETALLE_COMPRA
(id_compra, num_renglon, cantidad,
 precio_unitario, id_producto)
VALUES
    (1, 1, 1, 50, 1),
    (1, 2, 1, 20, 2),
    (2, 1, 1, 450, 3),
    (3, 1, 2, 50, 1),
    (4, 1, 1, 650, 4);

-- 8. FACTURA

INSERT INTO FACTURA
(folio_fiscal, rfc, id_compra)
VALUES
    ('FAC001', 'XAXX010101000', 1),
    ('FAC002', 'XAXX010101000', 2),
    ('FAC003', 'XAXX010101000', 3);

COMMIT;

-- =====================================================
-- FIN DEL DML
-- =====================================================
