# Consultas en Álgebra Relacional y SQL

---

## Consulta 1: Sismos fuertes recientes en México ($\text{mag} \ge 6.0$ desde 2020)

* **Pregunta:** ¿Cuáles son la clave de registro, fecha/hora UTC, magnitud, profundidad en kilómetros y ubicación de los sismos ocurridos en México (`MEX`) a partir del año 2020 con magnitud mayor o igual a $6.0$?

* **Expresión en Álgebra Relacional:**
  $$\pi_{\text{record\_key, time, mag, depth\_km, place}}\Big(\sigma_{\text{country\_id} = \text{'MEX'} \land \text{year} \ge 2020 \land \text{mag} \ge 6.0}(\text{records})\Big)$$

* **Árbol de operadores:**
  ```text
       π record_key, time, mag, depth_km, place
                         │
       σ country_id = 'MEX' ∧ year ≥ 2020 ∧ mag ≥ 6.0
                         │
                      records
  ```

* **Operador principal:** **Proyección ($\pi$)**, ubicada en la raíz del árbol de ejecución, encargada de construir la relación final entregando únicamente los 5 atributos solicitados tras filtrar las tuplas.

* **Consulta SQL equivalente:**
  ```sql
  SELECT record_key, time, mag, depth_km, place
  FROM records
  WHERE country_id = 'MEX'
    AND year >= 2020
    AND mag >= 6.0;
  ```

* **Evidencia de ejecución:**
  ![Resultado Consulta 1](./evidencias/03-consulta1-sql.png)

---

## Consulta 2: Grandes sismos históricos con el nombre completo de su catálogo

* **Pregunta:** ¿Cuál es el nombre descriptivo del catálogo (`label`), el año, la magnitud y la ubicación de los sismos de gran magnitud ($\text{mag} \ge 7.5$) registrados en la base de datos?

* **Expresión en Álgebra Relacional:**
  $$\pi_{\text{label, year, mag, place}}\Big(\sigma_{\text{mag} \ge 7.5}(\text{records}) \bowtie \pi_{\text{catalogue\_id, label}}(\text{catalogs})\Big)$$

* **Árbol de operadores:**
  ```text
                 π label, year, mag, place
                             │
                             ⋈  (catalogue_id)
                    ┌────────┴────────┐
               σ mag ≥ 7.5     π catalogue_id, label
                    │                 │
                 records           catalogs
  ```

* **Operador principal:** **Proyección ($\pi$)**, situada en la raíz del árbol para extraer los cuatro atributos de salida una vez combinadas las tuplas de `records` con sus metadatos en `catalogs` mediante la reunión natural ($\bowtie$).

* **Consulta SQL equivalente:**
  ```sql
  SELECT c.label, r.year, r.mag, r.place
  FROM records AS r
  INNER JOIN catalogs AS c
    ON r.catalogue_id = c.catalogue_id
  WHERE r.mag >= 7.5;
  ```

* **Evidencia de ejecución:**
  ![Resultado Consulta 2](./evidencias/04-consulta2-sql.png)

---

## Consulta 3: Comparación entre catálogos de sismos grandes en México ($\text{mag} \ge 7.0$ en 2022)

* **Pregunta:** ¿Qué pares de registros de distintos catálogos (`catalogue_id`), junto con sus respectivas magnitudes y ubicaciones (`place`), documentaron sismos con magnitud mayor o igual a $7.0$ en México (`MEX`) durante el año `2022`?

* **Expresión en Álgebra Relacional:**
  $$\pi_{r_1.\text{catalogue\_id},\; r_1.\text{mag},\; r_1.\text{place},\; r_2.\text{catalogue\_id},\; r_2.\text{mag},\; r_2.\text{place}}\Big(\sigma_{\text{cond}}(\rho_{r_1}(\text{records})) \bowtie_{r_1.\text{year} = r_2.\text{year} \land r_1.\text{catalogue\_id} < r_2.\text{catalogue\_id}} \sigma_{\text{cond}}(\rho_{r_2}(\text{records}))\Big)$$
  *(donde $\text{cond} \equiv \text{country\_id} = \text{'MEX'} \land \text{year} = 2022 \land \text{mag} \ge 7.0$).*

* **Árbol de operadores:**
  ```text
       π r1.catalogue_id, r1.mag, r1.place, r2.catalogue_id, r2.mag, r2.place
                                         │
                  ⋈ r1.year = r2.year ∧ r1.catalogue_id < r2.catalogue_id
                     ┌───────────────────┴───────────────────┐
       σ country_id='MEX' ∧ year=2022 ∧ mag≥7.0   σ country_id='MEX' ∧ year=2022 ∧ mag≥7.0
                     │                                       │
              ρ r1 (records)                          ρ r2 (records)
  ```

* **Operador principal:** **Proyección ($\pi$)**, ubicada en la cima del árbol para conformar las 6 columnas comparativas después de emparejar los registros de ambas agencias mediante la reunión theta ($\bowtie_\theta$).

* **Consulta SQL equivalente:**
  ```sql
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
  ```

* **Evidencia de ejecución:**
  ![Resultado Consulta 3](./evidencias/05-consulta3-sql.png)

---

## Correspondencia entre Álgebra Relacional y SQL

| Operador en Álgebra Relacional | Cláusula / Construcción en SQL | Función en las consultas |
| :--- | :--- | :--- |
| **Proyección ($\pi_{A_1, \dots, A_n}$)** | `SELECT col1, col2, ...` | Selecciona exclusivamente las columnas de salida requeridas. |
| **Selección ($\sigma_{\text{condición}}$)** | `WHERE condición` | Filtra horizontalmente las filas que cumplen los criterios de país, año y magnitud. |
| **Reunión natural ($\bowtie$)** | `INNER JOIN catalogs AS c ON r.catalogue_id = c.catalogue_id` | Une las tablas `records` y `catalogs` por su identificador común. |
| **Reunión theta ($\bowtie_\theta$)** | `INNER JOIN records AS r2 ON r1.year = r2.year AND r1.catalogue_id < r2.catalogue_id` | Empareja registros del mismo año provenientes de agencias distintas sin duplicar pares inversos. |
| **Renombramiento ($\rho_{r_1}, \rho_{r_2}$)** | `FROM records AS r1 ... JOIN records AS r2` | Asigna alias distintos a la misma relación para poder realizar la autorreunión. |

---

## Validación en RelaX (Muestra representativa)

Debido a que el conjunto completo supera los 287,000 registros, se definió en **RelaX** un grupo con registros reales extraídos de las consultas anteriores para validar las expresiones algebraicas:

```text
group: Seismic_Data_Geosciences

records = {
  record_key:string, catalogue_id:string, time:string, year:number, mag:number, depth_km:number, country_id:string, place:string
  'ssn-mx-historical:202006231529', 'ssn-mx-historical', '2020-06-23T15:29:04Z', 2020, 7.4, 22.0, 'MEX', '23 km al SUR de CRUCECITA, OAX'
  'ssn-mx-historical:202109080147', 'ssn-mx-historical', '2021-09-08T01:47:47Z', 2021, 7.1, 10.0, 'MEX', '11 km al SUROESTE de ACAPULCO, GRO'
  'ssn-mx-historical:202209191805', 'ssn-mx-historical', '2022-09-19T18:05:09Z', 2022, 7.7, 15.0, 'MEX', '63 km al SUR de COALCOMAN, MICH'
  'usgs-mx:us7000aa9r', 'usgs-mx', '2020-06-23T15:29:04Z', 2020, 7.4, 20.0, 'MEX', '12 km SSW of Santa Maria Zapotitlan, Mexico'
  'usgs-mx:us7000i9bw', 'usgs-mx', '2022-09-19T18:05:08Z', 2022, 7.6, 26.9, 'MEX', '35 km SSW of Aguililla, Mexico'
  'ssn-mx-historical:201709080449', 'ssn-mx-historical', '2017-09-08T04:49:17Z', 2017, 8.2, 45.9, 'MEX', '133 km al SUROESTE de PIJIJIAPAN, CHIS'
}

catalogs = {
  catalogue_id:string, label:string, provider:string
  'ssn-mx-historical', 'SSN / UNAM · Mexico', 'SSN'
  'usgs-mx', 'USGS · Mexico', 'USGS'
}
```

### Expresiones ejecutadas en RelaX

```text
-- Consulta 1
pi record_key, time, mag, depth_km, place (sigma country_id = 'MEX' and year >= 2020 and mag >= 6.0 (records))

-- Consulta 2
pi label, year, mag, place (sigma mag >= 7.5 (records) join pi catalogue_id, label (catalogs))

-- Consulta 3
pi r1.catalogue_id, r1.mag, r1.place, r2.catalogue_id, r2.mag, r2.place (
  (sigma country_id = 'MEX' and year = 2022 and mag >= 7.0 (rho r1 (records)))
  join r1.year = r2.year and r1.catalogue_id < r2.catalogue_id
  (sigma country_id = 'MEX' and year = 2022 and mag >= 7.0 (rho r2 (records)))
)
```

![Validación en RelaX](./evidencias/06-resultados-relax.png)
