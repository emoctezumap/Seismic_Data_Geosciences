-- =====================================================
-- PROYECTO: PoliMercado
-- Escuela Superior de Computo - IPN
-- Gestor de base de datos: PostgreSQL (Supabase)
-- Archivo: DDL.sql (Esquema, Restricciones y Seguridad)
-- =====================================================

BEGIN;

-- 1. Eliminar tablas en orden de dependencia referencial
DROP TABLE IF EXISTS FACTURA CASCADE;
DROP TABLE IF EXISTS DETALLE_COMPRA CASCADE;
DROP TABLE IF EXISTS COMPRA CASCADE;
DROP TABLE IF EXISTS PRODUCTO CASCADE;
DROP TABLE IF EXISTS DOCENTE_ADMINISTRATIVO CASCADE;
DROP TABLE IF EXISTS ESTUDIANTE CASCADE;
DROP TABLE IF EXISTS CLIENTE CASCADE;
DROP TABLE IF EXISTS ESCUELA CASCADE;

-- 2. Entidad ESCUELA (Catalogo de 26 planteles de Nivel Superior IPN)
CREATE TABLE ESCUELA (
    id_escuela SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL UNIQUE
);

-- 3. Entidad CLIENTE (Superclase de usuarios de la comunidad IPN)
CREATE TABLE CLIENTE (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono_whatsapp VARCHAR(20) NOT NULL UNIQUE,
    id_escuela INTEGER REFERENCES ESCUELA(id_escuela) ON DELETE SET NULL
);

-- 4. Subtipos de CLIENTE (Identificacion institucional: Boleta / No. Empleado)
CREATE TABLE ESTUDIANTE (
    id_cliente INTEGER PRIMARY KEY REFERENCES CLIENTE(id_cliente) ON DELETE CASCADE,
    boleta VARCHAR(20) NOT NULL UNIQUE,
    carrera VARCHAR(100) NOT NULL,

    CONSTRAINT chk_boleta_no_vacia CHECK (char_length(trim(boleta)) > 0)
);

CREATE TABLE DOCENTE_ADMINISTRATIVO (
    id_cliente INTEGER PRIMARY KEY REFERENCES CLIENTE(id_cliente) ON DELETE CASCADE,
    num_empleado VARCHAR(20) NOT NULL UNIQUE,
    departamento VARCHAR(100) NOT NULL,

    CONSTRAINT chk_empleado_no_vacio CHECK (char_length(trim(num_empleado)) > 0)
);

-- 5. Entidad PRODUCTO (Catalogo publicado por vendedores)
CREATE TABLE PRODUCTO (
    id_producto SERIAL PRIMARY KEY,
    id_vendedor INTEGER NOT NULL REFERENCES CLIENTE(id_cliente) ON DELETE CASCADE,
    id_escuela INTEGER NOT NULL REFERENCES ESCUELA(id_escuela) ON DELETE CASCADE,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    precio_costo NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    precio_venta NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_disponible INTEGER NOT NULL DEFAULT 1,
    es_global BOOLEAN NOT NULL DEFAULT FALSE,
    imagen_url TEXT,
    creado_en TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_precio_costo CHECK (precio_costo >= 0),
    CONSTRAINT chk_precio_venta CHECK (precio_venta >= 0),
    CONSTRAINT chk_stock_disponible CHECK (stock_disponible >= 0)
);

-- 6. Entidades Transaccionales (COMPRA, DETALLE_COMPRA, FACTURA)
CREATE TABLE COMPRA (
    id_compra SERIAL PRIMARY KEY,
    fecha_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    monto_total NUMERIC(12,2) NOT NULL,
    estado_pago VARCHAR(50) NOT NULL DEFAULT 'Pendiente',
    metodo_pago VARCHAR(50) NOT NULL DEFAULT 'Acuerdo con vendedor',
    id_cliente INTEGER NOT NULL REFERENCES CLIENTE(id_cliente),

    CONSTRAINT chk_monto_total CHECK (monto_total >= 0)
);

CREATE TABLE DETALLE_COMPRA (
    id_compra INTEGER NOT NULL REFERENCES COMPRA(id_compra) ON DELETE CASCADE,
    num_renglon INTEGER NOT NULL,
    id_producto INTEGER NOT NULL REFERENCES PRODUCTO(id_producto),
    cantidad INTEGER NOT NULL,
    precio_unitario NUMERIC(10,2) NOT NULL,

    PRIMARY KEY (id_compra, num_renglon),

    CONSTRAINT chk_num_renglon CHECK (num_renglon > 0),
    CONSTRAINT chk_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_precio_unitario CHECK (precio_unitario >= 0)
);

CREATE TABLE FACTURA (
    folio_fiscal VARCHAR(50) PRIMARY KEY,
    rfc VARCHAR(15) NOT NULL,
    id_compra INTEGER NOT NULL UNIQUE REFERENCES COMPRA(id_compra)
);

-- 7. Seguridad a nivel de fila (RLS) para acceso desde frontend web (Supabase)
ALTER TABLE ESCUELA ENABLE ROW LEVEL SECURITY;
ALTER TABLE CLIENTE ENABLE ROW LEVEL SECURITY;
ALTER TABLE ESTUDIANTE ENABLE ROW LEVEL SECURITY;
ALTER TABLE DOCENTE_ADMINISTRATIVO ENABLE ROW LEVEL SECURITY;
ALTER TABLE PRODUCTO ENABLE ROW LEVEL SECURITY;
ALTER TABLE COMPRA ENABLE ROW LEVEL SECURITY;
ALTER TABLE DETALLE_COMPRA ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Lectura publica escuela" ON ESCUELA FOR SELECT USING (true);

CREATE POLICY "Lectura publica cliente" ON CLIENTE FOR SELECT USING (true);
CREATE POLICY "Insercion publica cliente" ON CLIENTE FOR INSERT WITH CHECK (true);

CREATE POLICY "Lectura publica estudiante" ON ESTUDIANTE FOR SELECT USING (true);
CREATE POLICY "Insercion publica estudiante" ON ESTUDIANTE FOR INSERT WITH CHECK (true);
CREATE POLICY "Actualizacion publica estudiante" ON ESTUDIANTE FOR UPDATE USING (true) WITH CHECK (true);

CREATE POLICY "Lectura publica docente" ON DOCENTE_ADMINISTRATIVO FOR SELECT USING (true);
CREATE POLICY "Insercion publica docente" ON DOCENTE_ADMINISTRATIVO FOR INSERT WITH CHECK (true);
CREATE POLICY "Actualizacion publica docente" ON DOCENTE_ADMINISTRATIVO FOR UPDATE USING (true) WITH CHECK (true);

CREATE POLICY "Lectura publica producto" ON PRODUCTO FOR SELECT USING (true);
CREATE POLICY "Insercion publica producto" ON PRODUCTO FOR INSERT WITH CHECK (true);

CREATE POLICY "Lectura publica compra" ON COMPRA FOR SELECT USING (true);
CREATE POLICY "Insercion publica compra" ON COMPRA FOR INSERT WITH CHECK (true);

CREATE POLICY "Lectura publica detalle_compra" ON DETALLE_COMPRA FOR SELECT USING (true);
CREATE POLICY "Insercion publica detalle_compra" ON DETALLE_COMPRA FOR INSERT WITH CHECK (true);

COMMIT;

-- =====================================================
-- FIN DEL DDL
-- =====================================================
