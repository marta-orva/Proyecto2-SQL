# Análisis y explotación de datos de una base de datos de videoclub (PostgreSQL)

Proyecto de exploración, consulta relacional, agregación estadística y modelado de vistas sobre una base de datos de gestión de alquiler de películas en PostgreSQL. El trabajo resuelve 63 requerimientos de negocio mediante consultas SQL comentadas que abarcan desde el filtrado básico hasta subconsultas anidadas, combinaciones multitable y estructuras temporales.

## Estructura del repositorio

* `proyectoSQL.sql`: Script completo con las 63 consultas numeradas y comentadas.
* `README.md`: Documentación técnica del proyecto.

## Flujo de trabajo en SQL

El script `proyectoSQL.sql` está organizado de forma progresiva en cinco bloques funcionales para garantizar la legibilidad, el uso correcto de relaciones y la trazabilidad de cada consulta:

1. **Bloque 1 — Exploración básica, filtrado y ordenación (Consultas 1–15):** Selección de registros, aplicación de operadores lógicos (`AND`, `OR`, `NOT IN`), búsqueda de patrones, ordenación (`ORDER BY`), paginación (`LIMIT`, `OFFSET`) y primeras métricas globales (`MIN`, `MAX`, `SUM`, `AVG`, `VARIANCE`).
2. **Bloque 2 — Cruces relacionales y agregación segmentada (Consultas 16–32):** Unión de tablas mediante `INNER JOIN`, `LEFT JOIN` y `FULL OUTER JOIN` (conectando `film`, `actor`, `category`, `inventory`, `rental` y `payment`), agrupación de resultados (`GROUP BY`, `HAVING`), manejo de fechas (`DATE`, `TO_CHAR`) y concatenación de cadenas (`CONCAT`, `STRING_AGG`).
3. **Bloque 3 — Análisis de clientes, catálogo y combinaciones (Consultas 33–45):** Identificación de clientes principales, frecuencias de nombres, exclusión de registros sin coincidencia (`NOT IN`), validación de productos cartesianos (`CROSS JOIN`) y filtrado por categorías específicas.
4. **Bloque 4 — Persistencia lógica: Vistas y Tablas Temporales (Consultas 46–51):** Encapsulamiento de consultas recurrentes mediante la creación de vistas (`CREATE VIEW`) y almacenamiento intermedio en sesión mediante tablas temporales (`CREATE TEMP TABLE`) con filtros de volumen (`HAVING`).
5. **Bloque 5 — Subconsultas avanzadas y lógica de negocio (Consultas 52–63):** Detección de alquileres pendientes de devolución (`IS NULL`), subconsultas escalares y de lista (`MIN`, `NOT IN`), cálculo de intervalos de duración en días, conteo de títulos distintos (`COUNT(DISTINCT ...)`) y matriz de combinaciones entre personal y tiendas.

## Resumen técnico de operaciones aplicadas

| Área de análisis | Objetivo técnico | Recursos SQL implementados |
| :--- | :--- | :--- |
| **1. Integridad relacional** | Conectar entidades evitando pérdida de registros sin actividad (clientes sin alquileres o películas sin inventario) | `INNER JOIN`, `LEFT JOIN`, `FULL OUTER JOIN`, `CROSS JOIN` |
| **2. Métricas y estadística** | Calcular ingresos totales, dispersión de costes de reemplazo, promedios de duración y volumen por categoría/mes | `SUM`, `AVG`, `COUNT`, `MIN`, `MAX`, `STDDEV`, `VARIANCE`, `GROUP BY`, `HAVING` |
| **3. Filtrado dinámico** | Comparar registros frente a umbrales calculados en tiempo de ejecución (precio medio, duración media o primer alquiler) | Subconsultas en `WHERE`, `IN`, `NOT IN`, `IS NULL` |
| **4. Reutilización y sesión** | Estructurar resultados intermedios para consultas posteriores sobre actividad de actores, clientes y películas populares | `CREATE VIEW`, `CREATE TEMP TABLE` |

## Herramientas utilizadas

* **PostgreSQL:** Motor de base de datos relacional para la ejecución de consultas, funciones de agregación, manejo de fechas, vistas y tablas temporales.
* **DBeaver Community Edition:** Cliente SQL utilizado para la inspección del diagrama entidad-relación (ER), desarrollo, depuración y documentación del script.

**Autora:** Marta Ortiz
