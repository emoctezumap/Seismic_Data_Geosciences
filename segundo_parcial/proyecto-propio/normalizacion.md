
# Normalización de la base de datos — PoliMercado

## 1. Introducción

La normalización de la base de datos de PoliMercado tiene como objetivo reducir la redundancia de información, evitar anomalías de inserción, actualización y eliminación, y garantizar la integridad de los datos.

El análisis se realiza sobre el modelo relacional actualizado del proyecto, considerando ocho relaciones.

Este análisis corresponde al modelo propuesto y está sujeto a la comprobación de las restricciones implementadas en Supabase.

## 2. Dependencias funcionales y claves candidatas

### 2.1 ESCUELA

Clave primaria:
- id_escuela

Clave candidata:
- id_escuela

Dependencias funcionales:

id_escuela → nombre

El identificador de la escuela determina su nombre.

### 2.2 CLIENTE

Clave primaria:
- id_cliente

Clave candidata:
- id_cliente

Dependencias funcionales:

id_cliente → nombre, telefono_whatsapp, id_escuela

Los datos personales y la escuela del cliente dependen de su identificador.

### 2.3 ESTUDIANTE

Clave primaria:
- id_cliente

Claves candidatas:
- id_cliente
- boleta

Dependencias funcionales:

id_cliente → boleta, carrera

boleta → id_cliente, carrera

La boleta debe ser única y obligatoria para funcionar como clave candidata.

### 2.4 DOCENTE_ADMINISTRATIVO

Clave primaria:
- id_cliente

Claves candidatas:
- id_cliente
- num_empleado

Dependencias funcionales:

id_cliente → num_empleado, departamento

num_empleado → id_cliente, departamento

El número de empleado debe ser único y obligatorio.

### 2.5 PRODUCTO

Clave primaria:
- id_producto

Clave candidata:
- id_producto

Dependencias funcionales:

id_producto → nombre, categoria, precio_costo,
precio_venta, stock_disponible, es_global,
imagen_url, id_escuela, id_vendedor, creado_en

Los atributos describen las características de cada producto.

Se considera que la escuela de publicación del producto puede ser independiente de la escuela del vendedor.

### 2.6 COMPRA

Clave primaria:
- id_compra

Clave candidata:
- id_compra

Dependencias funcionales:

id_compra → fecha_hora, monto_total, estado_pago,
metodo_pago, id_cliente

Cada compra tiene un identificador que determina sus características y el cliente que la realiza.

### 2.7 DETALLE_COMPRA

Clave primaria compuesta:
- id_compra
- num_renglon

Clave candidata:
- (id_compra, num_renglon)

Dependencias funcionales:

(id_compra, num_renglon) → cantidad,
precio_unitario, id_producto

Los atributos dependen de la combinación completa de la clave primaria.

El precio unitario representa el precio aplicado al momento de la compra, por lo que no necesariamente coincide con el precio de venta actual del producto.

### 2.8 FACTURA

Clave primaria:
- folio_fiscal

Claves candidatas:
- folio_fiscal
- id_compra

Dependencias funcionales:

folio_fiscal → rfc, id_compra

id_compra → folio_fiscal, rfc

Se considera que una compra puede tener como máximo una factura. Para ello, id_compra debe ser único y obligatorio dentro de FACTURA.

## 3. Primera forma normal (1FN)

Las ocho relaciones cumplen con la primera forma normal bajo el modelo propuesto, debido a que:

- Cada atributo almacena un valor individual.
- No existen grupos repetitivos.
- Cada registro puede identificarse mediante una clave primaria.
- Los productos de una compra se almacenan individualmente en DETALLE_COMPRA.

La separación de COMPRA y DETALLE_COMPRA evita almacenar múltiples productos en un mismo atributo.

## 4. Segunda forma normal (2FN)

Las relaciones cumplen con la primera forma normal y no presentan dependencias parciales de atributos no primos respecto de sus claves candidatas.

Las relaciones con claves candidatas simples cumplen automáticamente esta condición.

En DETALLE_COMPRA se tiene una clave primaria compuesta:

(id_compra, num_renglon)

La cantidad, el precio unitario y el identificador del producto dependen de ambos atributos.

Por lo tanto, bajo las dependencias funcionales establecidas, las ocho relaciones cumplen con la segunda forma normal.

## 5. Tercera forma normal (3FN)

El modelo evita dependencias transitivas problemáticas mediante la separación de entidades.

Por ejemplo:

- Los datos de la escuela se almacenan en ESCUELA y no se repiten en CLIENTE.
- Los datos personales se almacenan en CLIENTE y no se duplican en ESTUDIANTE ni en DOCENTE_ADMINISTRATIVO.
- Los datos del producto se almacenan en PRODUCTO y no se duplican en DETALLE_COMPRA.
- Los datos fiscales se almacenan en FACTURA.
- Los datos generales de una compra se almacenan en COMPRA.

Bajo las dependencias funcionales propuestas, los atributos no primos dependen directamente de las claves candidatas, por lo que las relaciones cumplen con la tercera forma normal.

## 6. Forma normal de Boyce-Codd (FNBC)

Una relación cumple con FNBC cuando, para toda dependencia funcional no trivial X → Y, X es una superclave.

En las relaciones ESCUELA, CLIENTE, PRODUCTO y COMPRA, los determinantes identificados corresponden a sus claves primarias.

En ESTUDIANTE y DOCENTE_ADMINISTRATIVO existen claves candidatas alternativas que también son superclaves.

En DETALLE_COMPRA, el determinante es la combinación de id_compra y num_renglon.

En FACTURA, tanto folio_fiscal como id_compra son superclaves, siempre que se mantengan las restricciones de unicidad y obligatoriedad.

Por lo tanto, las ocho relaciones cumplen con FNBC respecto de las dependencias funcionales establecidas en este análisis.

## 7. Resultados de la normalización

| Relación | 1FN | 2FN | 3FN | FNBC |
|---|---|---|---|---|
| ESCUELA | Sí | Sí | Sí | Sí |
| CLIENTE | Sí | Sí | Sí | Sí |
| ESTUDIANTE | Sí | Sí | Sí | Sí |
| DOCENTE_ADMINISTRATIVO | Sí | Sí | Sí | Sí |
| PRODUCTO | Sí | Sí | Sí | Sí |
| COMPRA | Sí | Sí | Sí | Sí |
| DETALLE_COMPRA | Sí | Sí | Sí | Sí |
| FACTURA | Sí | Sí | Sí | Sí |

Los resultados corresponden a las dependencias funcionales y restricciones propuestas.

## 8. Observaciones de integridad

Para conservar la consistencia de la base de datos se propone:

- Establecer claves primarias y foráneas.
- Garantizar la unicidad de las boletas.
- Garantizar la unicidad de los números de empleado.
- Evitar facturas duplicadas para una misma compra.
- Impedir cantidades y precios negativos.
- Validar las existencias de los productos.
- Mantener actualizado el monto total de cada compra.

El atributo monto_total puede calcularse mediante la suma de cantidad por precio_unitario de los registros de DETALLE_COMPRA.

Si se almacena este atributo, debe garantizarse su consistencia mediante una operación transaccional o un mecanismo equivalente.

Esta redundancia calculada entre relaciones no implica por sí sola una violación de FNBC.

También deberá verificarse si la escuela del producto es independiente de la escuela del vendedor. Si el vendedor determina obligatoriamente la escuela del producto, será necesario revisar esa dependencia funcional.

## 9. Conclusión

La normalización del modelo relacional de PoliMercado permite organizar la información de clientes, escuelas, productos, compras y facturas, reduciendo la redundancia y facilitando el mantenimiento de la base de datos.

De acuerdo con las dependencias funcionales identificadas, el modelo propuesto cumple con la primera, segunda y tercera forma normal, así como con la forma normal de Boyce-Codd.

La comprobación definitiva requiere contrastar el modelo con las restricciones y reglas de negocio de la base de datos implementada en Supabase.
