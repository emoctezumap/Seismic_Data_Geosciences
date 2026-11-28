
-- =====================================================
-- PROYECTO: PoliMercado
-- Escuela Superior de Computo - IPN
-- Gestor de base de datos: PostgreSQL
-- Archivo: DDL.sql
-- =====================================================

BEGIN;

-- Eliminar tablas en orden de dependencia

DROP TABLE IF EXISTS FACTURA;
DROP TABLE IF EXISTS DETALLE_COMPRA;
DROP TABLE IF EXISTS COMPRA;
DROP TABLE IF EXISTS PRODUCTO;
DROP TABLE IF EXISTS DOCENTE_ADMINISTRATIVO;
DROP TABLE IF EXISTS ESTUDIANTE;
DROP TABLE IF EXISTS CLIENTE;
DROP TABLE IF EXISTS ESCUELA;

-- 1. ESCUELA

CREATE TABLE ESCUELA (
    id_escuela INTEGER PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

-- 2. CLIENTE

CREATE TABLE CLIENTE (
    id_cliente INTEGER PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono_whatsapp VARCHAR(20),
    id_escuela INTEGER NOT NULL,

    FOREIGN KEY (id_escuela)
        REFERENCES ESCUELA(id_escuela)
);

-- 3. ESTUDIANTE

CREATE TABLE ESTUDIANTE (
    id_cliente INTEGER PRIMARY KEY,
    boleta VARCHAR(10) NOT NULL UNIQUE,
    carrera VARCHAR(100) NOT NULL,

    FOREIGN KEY (id_cliente)
        REFERENCES CLIENTE(id_cliente)
);

-- 4. DOCENTE_ADMINISTRATIVO

CREATE TABLE DOCENTE_ADMINISTRATIVO (
    id_cliente INTEGER PRIMARY KEY,
    num_empleado VARCHAR(20) NOT NULL UNIQUE,
    departamento VARCHAR(100) NOT NULL,

    FOREIGN KEY (id_cliente)
        REFERENCES CLIENTE(id_cliente)
);

-- 5. PRODUCTO

CREATE TABLE PRODUCTO (
    id_producto INTEGER PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio_costo NUMERIC(10,2) NOT NULL,
    precio_venta NUMERIC(10,2) NOT NULL,
    stock_disponible INTEGER NOT NULL DEFAULT 0,
    es_global BOOLEAN NOT NULL DEFAULT FALSE,
    imagen_url TEXT,
    id_escuela INTEGER NOT NULL,
    id_vendedor INTEGER NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CHECK (precio_costo >= 0),
    CHECK (precio_venta > 0),
    CHECK (stock_disponible >= 0),

    FOREIGN KEY (id_escuela)
        REFERENCES ESCUELA(id_escuela),

    FOREIGN KEY (id_vendedor)
        REFERENCES CLIENTE(id_cliente)
);

-- 6. COMPRA

CREATE TABLE COMPRA (
    id_compra INTEGER PRIMARY KEY,
    fecha_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    monto_total NUMERIC(12,2) NOT NULL,
    estado_pago VARCHAR(30) NOT NULL,
    metodo_pago VARCHAR(30) NOT NULL,
    id_cliente INTEGER NOT NULL,

    CHECK (monto_total >= 0),

    FOREIGN KEY (id_cliente)
        REFERENCES CLIENTE(id_cliente)
);

-- 7. DETALLE_COMPRA

CREATE TABLE DETALLE_COMPRA (
    id_compra INTEGER NOT NULL,
    num_renglon INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    precio_unitario NUMERIC(10,2) NOT NULL,
    id_producto INTEGER NOT NULL,

    PRIMARY KEY (id_compra, num_renglon),

    CHECK (num_renglon > 0),
    CHECK (cantidad > 0),
    CHECK (precio_unitario > 0),

    FOREIGN KEY (id_compra)
        REFERENCES COMPRA(id_compra),

    FOREIGN KEY (id_producto)
        REFERENCES PRODUCTO(id_producto)
);

-- 8. FACTURA

CREATE TABLE FACTURA (
    folio_fiscal VARCHAR(36) PRIMARY KEY,
    rfc VARCHAR(13) NOT NULL,
    id_compra INTEGER NOT NULL UNIQUE,

    FOREIGN KEY (id_compra)
        REFERENCES COMPRA(id_compra)
);

COMMIT;

-- =====================================================
-- FIN DEL DDL
-- =====================================================
