
# Álgebra relacional — PoliMercado

## 1. Objetivo

Aplicar las operaciones del álgebra relacional sobre la base de datos de PoliMercado y establecer su equivalencia con consultas SQL.

Las consultas se basan en el modelo relacional actualizado propuesto.

## 2. Selección (σ)

Obtener los productos con un precio de venta inferior a $500.

Álgebra relacional:

σ precio_venta < 500 (PRODUCTO)

SQL:

```sql
SELECT *
FROM PRODUCTO
WHERE precio_venta < 500;
```

## 3. Proyección (π)

Obtener los nombres, categorías y precios de los productos.

Álgebra relacional:

π nombre, categoria, precio_venta (PRODUCTO)

SQL:

```sql
SELECT DISTINCT nombre, categoria, precio_venta
FROM PRODUCTO;
```

## 4. Unión (∪)

Obtener los identificadores de los clientes que son estudiantes o docentes administrativos.

Álgebra relacional:

π id_cliente (ESTUDIANTE)
∪
π id_cliente (DOCENTE_ADMINISTRATIVO)

SQL:

```sql
SELECT id_cliente FROM ESTUDIANTE
UNION
SELECT id_cliente FROM DOCENTE_ADMINISTRATIVO;
```

## 5. Intersección (∩)

Identificar a los estudiantes que han realizado alguna compra.

Álgebra relacional:

π id_cliente (ESTUDIANTE)
∩
π id_cliente (COMPRA)

SQL:

```sql
SELECT id_cliente FROM ESTUDIANTE
INTERSECT
SELECT id_cliente FROM COMPRA;
```

## 6. Diferencia (−)

Identificar a los clientes que no han realizado compras.

Álgebra relacional:

π id_cliente (CLIENTE)
−
π id_cliente (COMPRA)

SQL:

```sql
SELECT id_cliente FROM CLIENTE
EXCEPT
SELECT id_cliente FROM COMPRA;
```

## 7. Producto cartesiano (×)

Obtener todas las combinaciones posibles entre escuelas y productos.

Álgebra relacional:

ESCUELA × PRODUCTO

SQL:

```sql
SELECT *
FROM ESCUELA
CROSS JOIN PRODUCTO;
```

## 8. Reunión theta (⋈)

Obtener el nombre de cada cliente y el nombre de la escuela a la que pertenece.

Álgebra relacional:

π CLIENTE.nombre, ESCUELA.nombre
(CLIENTE ⋈ CLIENTE.id_escuela = ESCUELA.id_escuela ESCUELA)

SQL:

```sql
SELECT DISTINCT
    C.nombre AS cliente,
    E.nombre AS escuela
FROM CLIENTE C
INNER JOIN ESCUELA E
ON C.id_escuela = E.id_escuela;
```

## 9. Reunión natural (⋈)

Obtener la información de los clientes que son estudiantes.

Álgebra relacional:

CLIENTE ⋈ ESTUDIANTE

SQL:

```sql
SELECT *
FROM CLIENTE
NATURAL JOIN ESTUDIANTE;
```

El atributo común utilizado es id_cliente.

## 10. Agrupación (γ)

Obtener la cantidad de productos publicados por categoría.

Álgebra relacional extendida:

γ categoria; COUNT(id_producto) → total_productos
(PRODUCTO)

SQL:

```sql
SELECT categoria,
       COUNT(id_producto) AS total_productos
FROM PRODUCTO
GROUP BY categoria;
```

## 11. División (÷)

Identificar a los clientes que han comprado todos los productos de la categoría Papelería.

Relación R:

R = π id_cliente, id_producto
(COMPRA ⋈ DETALLE_COMPRA)

Relación S:

S = π id_producto
(σ categoria = 'Papelería' (PRODUCTO))

Álgebra relacional:

R ÷ S

SQL:

```sql
SELECT DISTINCT C.id_cliente
FROM COMPRA C
WHERE NOT EXISTS (
    SELECT 1
    FROM PRODUCTO P
    WHERE P.categoria = 'Papelería'
    AND NOT EXISTS (
        SELECT 1
        FROM COMPRA C2
        INNER JOIN DETALLE_COMPRA D
        ON C2.id_compra = D.id_compra
        WHERE C2.id_cliente = C.id_cliente
        AND D.id_producto = P.id_producto
    )
);
```
