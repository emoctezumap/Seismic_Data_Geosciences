-- =====================================================
-- PROYECTO: PoliMercado
-- Escuela Superior de Computo - IPN
-- Gestor: PostgreSQL (Supabase)
-- Archivo: DML.sql (Carga inicial y datos de prueba)
-- =====================================================

BEGIN;

-- 1. ESCUELA (26 escuelas de Nivel Superior alineadas con app.js)
INSERT INTO ESCUELA (id_escuela, nombre)
VALUES
    (1,  'ESCOM'),
    (2,  'ESIME Zacatenco'),
    (3,  'UPIICSA'),
    (4,  'ESIA Zacatenco'),
    (5,  'ESIME Ticomán'),
    (6,  'ESIME Azcapotzalco'),
    (7,  'ESIME Culhuacán'),
    (8,  'ESIA Ticomán'),
    (9,  'ESIA Tecamachalco'),
    (10, 'ESFM'),
    (11, 'ESIQUIE'),
    (12, 'ESIT'),
    (13, 'UPIITA'),
    (14, 'ENCB Santo Tomás'),
    (15, 'ENCB Zacatenco'),
    (16, 'ESM'),
    (17, 'ENMH'),
    (18, 'ENBA'),
    (19, 'ESEO'),
    (20, 'CICS Santo Tomás'),
    (21, 'CICS Milpa Alta'),
    (22, 'UPIBI'),
    (23, 'ESCA Santo Tomás'),
    (24, 'ESCA Tepepan'),
    (25, 'ESE'),
    (26, 'EST');

-- 2. CLIENTE
INSERT INTO CLIENTE (id_cliente, nombre, telefono_whatsapp, id_escuela)
VALUES
    (1, 'Carlos', '5500000001', 1),
    (2, 'Misael', '5500000002', 2),
    (3, 'Ana',    '5500000003', 1),
    (4, 'Laura',  '5500000004', 3),
    (5, 'Miguel', '5500000005', 4),
    (6, 'Sofia',  '5500000006', 2);

-- 3. ESTUDIANTE
INSERT INTO ESTUDIANTE (id_cliente, boleta, carrera)
VALUES
    (1, '2026000001', 'Sistemas Computacionales'),
    (2, '2026000002', 'Ingenieria Electronica'),
    (3, '2026000003', 'Sistemas Computacionales'),
    (5, '2026000005', 'Ingenieria Civil');

-- 4. DOCENTE_ADMINISTRATIVO
INSERT INTO DOCENTE_ADMINISTRATIVO (id_cliente, num_empleado, departamento)
VALUES
    (4, 'EMP001', 'Administracion'),
    (6, 'EMP002', 'Electronica');

-- 5. PRODUCTO
INSERT INTO PRODUCTO (
    id_producto, nombre, categoria, precio_costo,
    precio_venta, stock_disponible, es_global,
    imagen_url, id_escuela, id_vendedor, creado_en
)
VALUES
    (1, 'Cuaderno', 'Materiales',
     35.00, 50.00, 20, TRUE, 'https://via.placeholder.com/180?text=Cuaderno', 1, 1, '2026-11-01 10:00:00+00'),

    (2, 'Boligrafo', 'Materiales',
     10.00, 20.00, 40, TRUE, 'https://via.placeholder.com/180?text=Boligrafo', 1, 3, '2026-11-01 10:05:00+00'),

    (3, 'Calculadora', 'Tecnología',
     300.00, 450.00, 10, FALSE, 'https://via.placeholder.com/180?text=Calculadora', 2, 2, '2026-11-02 11:00:00+00'),

    (4, 'Audifonos', 'Tecnología',
     400.00, 650.00, 8, TRUE, 'https://via.placeholder.com/180?text=Audifonos', 3, 4, '2026-11-02 11:30:00+00'),

    (5, 'Mochila', 'Otros',
     250.00, 400.00, 15, FALSE, 'https://via.placeholder.com/180?text=Mochila', 4, 5, '2026-11-03 09:00:00+00'),

    (6, 'Memoria USB', 'Tecnología',
     100.00, 180.00, 25, TRUE, 'https://via.placeholder.com/180?text=USB', 2, 6, '2026-11-03 09:30:00+00');

-- 6. COMPRA
INSERT INTO COMPRA (
    id_compra, fecha_hora, monto_total,
    estado_pago, metodo_pago, id_cliente
)
VALUES
    (1, '2026-11-10 10:00:00', 70.00,  'Pagado',    'Efectivo',      2),
    (2, '2026-11-11 12:30:00', 450.00, 'Pagado',    'Transferencia', 1),
    (3, '2026-11-12 13:00:00', 100.00, 'Pagado',    'Efectivo',      3),
    (4, '2026-11-13 15:00:00', 650.00, 'Pendiente', 'Transferencia', 5);

-- 7. DETALLE_COMPRA
INSERT INTO DETALLE_COMPRA (
    id_compra, num_renglon, cantidad,
    precio_unitario, id_producto
)
VALUES
    (1, 1, 1, 50.00,  1),
    (1, 2, 1, 20.00,  2),
    (2, 1, 1, 450.00, 3),
    (3, 1, 2, 50.00,  1),
    (4, 1, 1, 650.00, 4);

-- 8. FACTURA
INSERT INTO FACTURA (folio_fiscal, rfc, id_compra)
VALUES
    ('FAC001', 'XAXX010101000', 1),
    ('FAC002', 'XAXX010101000', 2),
    ('FAC003', 'XAXX010101000', 3);

-- 9. Sincronizacion de secuencias SERIAL (evita colisiones de ID con nuevos registros web)
SELECT setval(pg_get_serial_sequence('escuela', 'id_escuela'), COALESCE((SELECT MAX(id_escuela) FROM ESCUELA), 1));
SELECT setval(pg_get_serial_sequence('cliente', 'id_cliente'), COALESCE((SELECT MAX(id_cliente) FROM CLIENTE), 1));
SELECT setval(pg_get_serial_sequence('producto', 'id_producto'), COALESCE((SELECT MAX(id_producto) FROM PRODUCTO), 1));
SELECT setval(pg_get_serial_sequence('compra', 'id_compra'), COALESCE((SELECT MAX(id_compra) FROM COMPRA), 1));

COMMIT;

-- =====================================================
-- FIN DEL DML
-- =====================================================
