
# Propuestas de mejora

## Propuesta 1. Validación y conciliación de registros sísmicos

### Limitación observada

Existen diferencias entre los registros de las instituciones y no se ha verificado independientemente la identidad de todos los pares de eventos asociados.

### Qué cambiaríamos

Implementar un sistema de validación que permita relacionar registros de diferentes instituciones, asignarles niveles de confianza y conservar tanto los datos originales como el historial de modificaciones.

### Cómo comprobaríamos su funcionamiento

Comparar las asociaciones generadas por el sistema actual y el propuesto con una muestra de eventos previamente verificados, midiendo la precisión y la cantidad de asociaciones incorrectas.

## Propuesta 2. Indicadores de estabilidad en la clasificación sísmica

### Limitación observada

Las clasificaciones pueden variar significativamente al modificar los parámetros del algoritmo. Por ejemplo, al cambiar el peso de magnitud de 1.2 a 1.3 y reajustar los umbrales, la coincidencia durante la evaluación temporal disminuye del 86.13 % al 34.03 %.

### Qué cambiaríamos

Incorporar un módulo que almacene los resultados obtenidos con diferentes configuraciones del algoritmo y genere un indicador de estabilidad para cada evento, permitiendo identificar clasificaciones sensibles a los parámetros utilizados.

### Cómo comprobaríamos su funcionamiento

Utilizar catálogos sísmicos simulados con relaciones conocidas para evaluar si las clasificaciones más estables también presentan mayor exactitud, además de verificar la reproducibilidad de los resultados.
