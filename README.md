# Pipeline Colegio-ETL

Pipeline ETL sobre datos académicos de un colegio: se extraen tres fuentes en formatos distintos (CSV, JSON y XML), se perfilan y limpian, se integran en un único dataset y se cargan en SQLite y MongoDB.

## Autor
Alexander Ortega Muñoz

## Contenido del repositorio
| Archivo | Descripción |
|---|---|
| `notebooks/ETL_colegio.ipynb` | Notebook de Colab con todo el proceso ETL |
| `resultados/dataset_final.csv` | Dataset integrado y limpio (una fila por alumno, asignatura y periodo) |
| `resultados/SQL_colegio_etl.sql` | Script SQL exportado desde SQLite (tablas `alumnos`, `calificaciones` y `matriculas`) |

## Fuentes de datos
- `alumnos.csv`: datos generales de los estudiantes (id, nombre, apellido, grado, correo, fecha de nacimiento).
- `calificaciones.json`: notas por alumno, asignatura y periodo.
- `matriculas.xml`: año, estado y jornada de matrícula.

Los archivos originales se leen desde Google Drive (`Colab Notebooks/Laboratorio/`) y no están incluidos en este repositorio.

## Etapas del proceso
1. **Extracción:** lectura de los tres archivos con `pandas` y `xml.etree.ElementTree`.
2. **Perfilado:** nulos, duplicados, rangos de valores, categorías y cobertura de cada fuente.
3. **Transformación y limpieza:** normalización de tipos, tratamiento de duplicados y nulos, completado de correos, corrección de notas fuera del rango 1–5, estandarización de categorías y validación de integridad referencial.
4. **Integración:** unión de las tres fuentes por `id_alumno`.
5. **Carga:** tablas en SQLite (exportadas a `SQL_colegio_etl.sql`), documentos por estudiante en MongoDB y exportación de `dataset_final.csv`.

## Diagrama del pipeline

```mermaid
flowchart TD
    subgraph E["Extracción"]
        A["alumnos.csv"]
        B["calificaciones.json"]
        C["matriculas.xml"]
    end
    subgraph T["Transformación"]
        D["Perfilado"] --> F["Limpieza"] --> G["Validación"] --> H["Integración"]
    end
    subgraph L["Carga"]
        I["SQLite<br/>SQL_colegio_etl.sql"]
        J["MongoDB"]
        K["dataset_final.csv"]
    end
    A --> D
    B --> D
    C --> D
    H --> I
    H --> J
    H --> K
```

## Resultados del pipeline
Se integraron 8 estudiantes con sus calificaciones del periodo 1 y su matrícula 2024 en un dataset final de 13 registros, listo para consulta en SQLite y MongoDB.
