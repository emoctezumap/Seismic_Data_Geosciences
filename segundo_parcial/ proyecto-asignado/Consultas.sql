-- ============================================================================
-- PROYECTO ASIGNADO: SEISMIC DATA GEOSCIENCES
-- Consultas SQL equivalentes a Álgebra Relacional
-- ============================================================================

-- Consulta 1: Sismos en México desde 2020 con magnitud >= 6.0
SELECT record_key, time, mag, depth_km, place
FROM records
WHERE country_id = 'MEX'
  AND year >= 2020
  AND mag >= 6.0;

-- Consulta 2: Grandes sismos (mag >= 7.5) con nombre completo del catálogo
SELECT c.label, r.year, r.mag, r.place
FROM records AS r
INNER JOIN catalogs AS c
  ON r.catalogue_id = c.catalogue_id
WHERE r.mag >= 7.5;

-- Consulta 3: Comparación entre catálogos de sismos grandes en México (2022, mag >= 7.0)
SELECT r1.catalogue_id AS catalogo_1,
       r1.mag AS mag_1,
       r1.place AS lugar_1,
       r2.catalogue_id AS catalogo_2,
       r2.mag AS mag_2,
       r2.place AS lugar_2
FROM records AS r1
INNER JOIN records AS r2
  ON r1.year = r2.year
 AND r1.catalogue_id < r2.catalogue_id
WHERE r1.country_id = 'MEX' AND r1.year = 2022 AND r1.mag >= 7.0
  AND r2.country_id = 'MEX' AND r2.year = 2022 AND r2.mag >= 7.0;
