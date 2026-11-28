
# Proyecto asignado — Seismic Data Geosciences

## Instituto Politécnico Nacional
### Escuela Superior de Cómputo

- Unidad de aprendizaje: Bases de Datos
- Integrantes: Moctezuma Perez, Tereso Ramirez, Garcia Carrasco
- Evaluación: Segundo parcial
- Proyecto asignado: Sismos

## 1. Descripción del proyecto

Seismic Data Geosciences es un proyecto orientado
al almacenamiento, consulta y análisis de datos
sísmicos mediante herramientas informáticas y
bases de datos.

El sistema permite estudiar información relacionada
con eventos sísmicos y realizar consultas para
facilitar su interpretación.

## 2. Objetivo

Comprender el funcionamiento del sistema asignado,
documentar su montaje y aplicar los conceptos de
álgebra relacional y SQL para consultar información
sísmica.

## 3. Repositorios

- [Repositorio original](https://github.com/gabrielhuav/Seismic_Data_Geosciences)

- [Fork del equipo](https://github.com/emoctezumap/Seismic_Data_Geosciences)

## 4. Aplicación web

La dirección de la versión publicada se incorporará
una vez verificado su funcionamiento.

## 5. Consultas

Se desarrollarán tres consultas que permitan
demostrar los siguientes operadores:

- Selección.
- Proyección.
- Reunión.

Cada consulta incluirá:

1. Pregunta que se desea responder.
2. Expresión en álgebra relacional.
3. Árbol de operadores.
4. Operador principal.
5. Sentencia SQL equivalente.
6. Resultados y evidencias.

## 6. Estado del proyecto

La documentación y las consultas corresponden
a la segunda evaluación parcial de Bases de Datos.

La ejecución y validación de los resultados
se documentarán mediante evidencias.


# Proyecto Asignado: Seismic Data Geosciences

* **Repositorio original:** https://github.com/gabrielhuav/Seismic_Data_Geosciences
* **Fork del equipo:** https://github.com/emoctezumap/Seismic_Data_Geosciences
* **Aplicación publicada (GitHub Pages):** https://emoctezumap.github.io/Seismic_Data_Geosciences/system/dist/
* **Documentación de consultas y evidencias:** [Ver consultas en Álgebra Relacional y SQL](./consultas.md)

---

## 1. Instrucciones de montaje local

1. **Clonar el repositorio:**
   Abrir PowerShell en la carpeta de trabajo y descargar el fork:
   ```powershell
   git clone [https://github.com/emoctezumap/Seismic_Data_Geosciences.git](https://github.com/emoctezumap/Seismic_Data_Geosciences.git)
   cd Seismic_Data_Geosciences
   ```
2. **Levantar un servidor HTTP local desde la raíz del repositorio:**
   Utilizar el módulo `http.server` de Python para servir tanto la aplicación compilada como los paquetes de datos:
   ```powershell
   py -m http.server 8000
   ```
3. **Abrir la aplicación en el navegador:**
   Ingresar a la ruta donde se encuentra el archivo `index.html` compilado:
   ```text
   http://localhost:8000/system/dist/
   ```

![Página en funcionamiento local](./evidencias/01-funcionamiento-local.png)

---

## 2. Funcionamiento y arquitectura de la base de datos

* **Arquitectura sin servidor backend (Static Web App):** El sistema corre íntegramente en el navegador mediante **JavaScript y WebAssembly (Wasm)** utilizando una compilación embebida de **SQLite** (`SQL explorer`), lo que permite su despliegue estático en GitHub Pages sin requerir un servidor de bases de datos externo.
* **Volumen de datos cargados:** Al activar los cuatro catálogos disponibles (*Overlay all four catalogues*), el sistema carga **287,936 registros sísmicos** ($M \ge 3.5$, periodo 1900–2026) distribuidos en:
  * `SSN-MX`: 242,288 registros
  * `USGS-MX`: 24,994 registros
  * `USGS-NA`: 14,041 registros
  * `NRCan-CA`: 6,613 registros
* **Esquema relacional:**
  * `records`: Eventos sísmicos individuales (`record_key`, `catalogue_id`, `time`, `year`, `latitude`, `longitude`, `mag`, `depth_km`, `country_id`, `place`, entre otros).
  * `catalogs`: Metadatos y procedencia de cada catálogo (`catalogue_id`, `label`, `provider`, `snapshot`, `source_hash`).
  * `exact_membership`: Agrupación de registros que presentan copias exactas entre distintos catálogos (`group_key`, `representative_key`, `member_key`, `catalogue_id`).

---

## 3. Incidencias encontradas y soluciones aplicadas

| Incidencia | Causa | Solución aplicada |
| :--- | :--- | :--- |
| **Comando `python` no reconocido en PowerShell** | Al instalar Python mediante el nuevo *Python Install Manager* de Windows, el ejecutable se registra bajo el lanzador `py` y no como `python`. | Se verificó la instalación con `py --version` y se levantó el servidor local utilizando `py -m http.server 8000`. |
| **Listado de archivos `.md` al levantar el servidor en `/docs`** | La carpeta `/docs` contiene únicamente documentación en Markdown; la aplicación compilada se encuentra en `/system/dist/`. | Se retrocedió a la carpeta raíz del repositorio para ejecutar el servidor y se accedió a `http://localhost:8000/system/dist/`. |
| **Error 404 / visualización de `README.md` en GitHub Pages** | Al configurar GitHub Pages desde rama (`Deploy from a branch`), GitHub solo permite seleccionar `/ (root)` o `/docs`, apuntando el enlace base a la raíz en lugar de la carpeta compilada. | Se accedió directamente mediante la ruta completa `https://emoctezumap.github.io/Seismic_Data_Geosciences/system/dist/` (o habilitando el workflow correspondiente en *GitHub Actions*). |
| **Tabla `exact_membership` vacía (0 filas) en la Consulta 3** | Los catálogos principales calculan parámetros ligeramente distintos por agencia, por lo que ningún evento se registra como copia idéntica en `exact_membership`. | Se replanteó la Consulta 3 mediante una **autorreunión ($\bowtie_\theta$) con renombramiento ($\rho$)** sobre `records` para emparejar sismos reportados por distintos catálogos en un mismo año y país. |

![Incidencia en GitHub Pages](./evidencias/02-incidencia-github-pages.png)
