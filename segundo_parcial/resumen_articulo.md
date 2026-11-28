
# Análisis del artículo: Datos sísmicos

## Problema

La información sísmica proporcionada por diferentes instituciones puede presentar discrepancias en magnitudes, coordenadas y tiempos de registro, lo que dificulta la identificación y comparación de secuencias sísmicas. Asimismo, el procesamiento de grandes volúmenes de información mediante búsquedas exhaustivas requiere un elevado tiempo de ejecución.

## Datos y metodología

La investigación utiliza información del Servicio Sismológico Nacional (SSN), el Servicio Geológico de Estados Unidos (USGS) y Natural Resources Canada (NRCan).

Se desarrolló un observatorio web que emplea SQLite y sql.js para consultar información desde el navegador, así como los algoritmos Nearest Neighbour, KD-tree y Octree para identificar relaciones entre eventos sísmicos y optimizar su procesamiento.

## Resultado principal

Al analizar 170,880 registros sísmicos, el algoritmo KD-tree redujo el tiempo mediano de procesamiento de 524.04 a 5.92 segundos, logrando una aceleración de 88.46 veces sin alterar los resultados de la búsqueda exhaustiva en las pruebas realizadas.

También se obtuvo una coincidencia del 86.84 % en la clasificación de 889 pares candidatos de eventos sísmicos entre el SSN y ComCat, bajo la configuración de referencia.

## Avance respecto al primer parcial

El proyecto anterior se enfocaba en el almacenamiento y análisis de información sísmica de México mediante Python, PostgreSQL y un Data Warehouse.

El nuevo artículo amplía la cobertura geográfica, incorpora fuentes internacionales, permite realizar consultas directamente desde el navegador e introduce algoritmos especializados para identificar y comparar secuencias sísmicas.

La comparación se realizó a partir del resumen del primer parcial y del manuscrito R3.
