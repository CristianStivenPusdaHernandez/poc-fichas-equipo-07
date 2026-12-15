# PoC de fichas de campo: ingredientes, saberes y territorio

**Equipo 07**  
**Asignatura:** Desarrollo de Software Empresarial  
**Universidad Técnica del Norte**  
**Proyecto:** EMPOWER2LIV@UTN  
**Subproyecto 6:** Saberes Ancestrales

## 1. Integrantes

| Integrante | Cuenta de GitHub |
|---|---|
| Cristian Pusdá | CristianStivenPusdaHernandez |
| Kevin Potosí | kevinpotosi |
| Pablo Ramírez | piramr |

**Repositorio:** [poc-fichas-equipo-07](https://github.com/CristianStivenPusdaHernandez/poc-fichas-equipo-07)

## 2. Objetivo

Diseñar y desarrollar una prueba de concepto (PoC) web para el registro digital de fichas de campo sobre ingredientes, saberes y territorio de platos tradicionales andinos, mediante una base de datos PostgreSQL normalizada que permita conservar la información del instrumento original y facilitar su registro.

## 3. Alcance

La solución contempla las siguientes funcionalidades:

- Creación, listado, consulta y edición de fichas.
- Registro de datos generales del informante y del plato tradicional.
- Registro de ingredientes y sus características.
- Registro de los pasos de preparación.
- Almacenamiento y recuperación de fichas incompletas.
- Carga dinámica de catálogos desde PostgreSQL.
- Registro de respuestas personalizadas mediante la opción «Otro».
- Selección de partes utilizadas según la categoría del ingrediente.
- Asociación de múltiples ingredientes a los pasos de preparación.
- Generación automática del resumen de la ficha.
- Registro opcional de coordenadas GPS.

De acuerdo con las indicaciones del proyecto, quedan fuera del alcance la autenticación de usuarios, los roles, la auditoría de cambios, la importación de archivos Excel, la carga de fotografías, el funcionamiento sin conexión y el despliegue en servidores de producción.

## 4. Tecnologías seleccionadas

| Componente | Tecnología | Justificación |
|---|---|---|
| Sistema operativo | Linux Fedora (entorno de ejecución previsto) | Proporciona un entorno compatible con las herramientas seleccionadas y facilita la administración de servicios y dependencias. |
| Base de datos | PostgreSQL | Permite implementar un modelo relacional normalizado, restricciones de integridad, claves foráneas, transacciones y vistas. |
| Lenguaje backend | Python | Facilita el desarrollo de la lógica de negocio mediante una sintaxis clara, legible y mantenible. |
| Framework backend | FastAPI | Facilita el desarrollo de servicios REST, la validación de datos y la generación automática de documentación mediante OpenAPI. |
| Acceso a datos | Psycopg 3 | Permite establecer conexiones con PostgreSQL, ejecutar consultas parametrizadas y gestionar transacciones. |
| Frontend | React | Permite construir interfaces dinámicas mediante componentes reutilizables, facilitando la gestión de formularios y estados de la aplicación. |
| Herramienta de desarrollo frontend | Vite | Facilita la configuración, ejecución y compilación del proyecto React. |
| Lenguaje frontend | JavaScript | Permite implementar la lógica de interacción, gestionar los formularios y realizar solicitudes al backend. |
| Estilos | CSS | Permite definir la presentación visual y adaptar la interfaz a diferentes tamaños de pantalla. |
| Comunicación | API REST mediante HTTP y JSON | Facilita el intercambio de información entre el frontend y el backend, manteniendo la separación de responsabilidades. |
| Modelado de datos | Mermaid | Facilita la representación del modelo entidad-relación mediante código, permitiendo su documentación y control de versiones. |
| Control de versiones | Git y GitHub | Permite gestionar el trabajo colaborativo mediante ramas, issues, milestones, commits y Pull Requests. |

La selección tecnológica considera la facilidad de desarrollo, mantenibilidad, portabilidad y compatibilidad con sistemas operativos Linux, particularmente Fedora y AlmaLinux.

## 5. Arquitectura de componentes

Se seleccionó una arquitectura cliente-servidor con un backend monolítico modular y separación lógica entre la presentación, la lógica de negocio y la persistencia de datos.

El diseño parte del análisis de la ficha Excel original, la normalización de sus datos y la construcción de un modelo relacional en PostgreSQL. La información será gestionada mediante una API REST desarrollada con Python y FastAPI, y presentada al usuario mediante una interfaz web construida con React.

### Diagrama de arquitectura

```mermaid
flowchart LR
    E[Instrumento original Excel]
    N[Análisis y normalización hasta 3FN]

    E --> N

    subgraph L[Entorno Linux]
        D[(PostgreSQL)]
        B[Backend - Python y FastAPI]
        D <-->|Psycopg 3 / SQL| B
    end

    N -->|Diseño del modelo relacional| D
    B <-->|API REST - HTTP / JSON| F[Frontend - React y Vite]
    F <--> U[Usuario - Navegador web]
```

### 5.1. Instrumento original Excel

El archivo Excel constituye la fuente principal para el análisis de requisitos, la identificación de los campos de registro, las reglas de validación, los catálogos y las relaciones entre los datos.

Su estructura se analiza y normaliza hasta la tercera forma normal (3FN), permitiendo trasladar la información a un modelo relacional sin pérdida de los datos originales.

El Excel se utiliza como instrumento de referencia para el diseño, no como mecanismo de importación de datos durante el funcionamiento de la aplicación.

### 5.2. Frontend

El frontend se construirá utilizando React, JavaScript, CSS y Vite.

Será responsable de:

- Presentar los formularios de registro de fichas.
- Gestionar la navegación entre las secciones.
- Mostrar las opciones de los catálogos.
- Administrar los estados de los formularios.
- Permitir la incorporación dinámica de ingredientes y pasos.
- Mostrar mensajes de validación y confirmación.
- Presentar el resumen calculado de cada ficha.
- Enviar y recibir información mediante la API REST.

React permitirá organizar la interfaz mediante componentes reutilizables, facilitando su mantenimiento y evolución.

### 5.3. Backend

El backend se construirá utilizando Python y FastAPI.

Será responsable de:

- Recibir y procesar las solicitudes HTTP del frontend.
- Implementar las reglas de negocio.
- Validar la información recibida.
- Gestionar las operaciones de creación, consulta y actualización.
- Administrar las transacciones de base de datos.
- Consultar los catálogos almacenados en PostgreSQL.
- Proporcionar los datos necesarios para la visualización del resumen.
- Gestionar los errores y las respuestas de la API.

La comunicación con PostgreSQL se realizará mediante Psycopg 3, utilizando consultas parametrizadas y mecanismos de control transaccional.

### 5.4. Base de datos

PostgreSQL constituye el componente de persistencia de la aplicación.

Su diseño se encuentra normalizado hasta la tercera forma normal (3FN) y contempla el almacenamiento de:

- Datos generales de las fichas.
- Información de los ingredientes.
- Pasos de preparación.
- Significados culturales.
- Períodos de disponibilidad.
- Relaciones entre ingredientes y pasos.
- Catálogos y opciones de selección.

La base de datos incorpora restricciones de integridad referencial y una vista que permite obtener el resumen calculado de cada ficha.

### 5.5. Entorno Linux

Se seleccionó Linux Fedora como entorno de ejecución previsto del backend y la base de datos. El desarrollo puede realizarse en otros sistemas operativos compatibles con las tecnologías seleccionadas.

Las tecnologías seleccionadas permiten mantener la compatibilidad con distribuciones Linux como AlmaLinux, facilitando la futura instalación de la solución en otros entornos.

### 5.6. Comunicación entre componentes

El frontend y el backend se comunican mediante una API REST, utilizando solicitudes HTTP y datos en formato JSON.

El frontend no accede directamente a PostgreSQL. Todas las operaciones de consulta y modificación de datos se realizan a través del backend, permitiendo centralizar las validaciones, las reglas de negocio y el control de acceso a la base de datos.

## 6. Hito 1: análisis y diseño

El Hito 1 comprende la organización del proyecto, el análisis del instrumento original, el levantamiento de requisitos funcionales, la normalización de la base de datos y la selección de tecnologías.

### Entregables

| Archivo | Descripción |
|---|---|
| [01_hallazgos.md](docs/01_hallazgos.md) | Análisis de la ficha Excel y documentación de hallazgos. |
| [02_requisitos.md](docs/02_requisitos.md) | Especificación de los requisitos funcionales. |
| [03_modelo_datos.md](docs/03_modelo_datos.md) | Proceso de normalización, modelo entidad-relación y diccionario de datos. |
| [modelo_er.mmd](docs/modelo_er.mmd) | Diseño entidad-relación elaborado en Mermaid. |
| [04_ux.md](docs/04_ux.md) | Prototipo de baja fidelidad y consideraciones de usabilidad. |
| [01_esquema.sql](db/01_esquema.sql) | Script de creación de la estructura de la base de datos. |
| [02_catalogos.sql](db/02_catalogos.sql) | Script de carga inicial de los catálogos. |
| [BITACORA_IA.md](BITACORA_IA.md) | Registro del uso de inteligencia artificial durante el proyecto. |

## 7. Modelo de datos

El modelo de datos fue elaborado a partir del análisis de las seis hojas del instrumento original y su normalización hasta la tercera forma normal (3FN).

El diseño entidad-relación se realizó mediante Mermaid y constituye la base para la elaboración de los scripts SQL.

El modelo contempla:

- 9 tablas relacionales.
- 33 catálogos.
- 371 opciones extraídas del instrumento original.
- 632 combinaciones de categorías y partes utilizadas.
- Una vista para la generación dinámica del resumen de cada ficha.
- Restricciones de integridad referencial.
- Almacenamiento de respuestas múltiples.
- Registro y recuperación de fichas incompletas.

El diseño completo se encuentra en [03_modelo_datos.md](docs/03_modelo_datos.md).

## 8. Configuración de la base de datos

### Requisitos

- PostgreSQL instalado y en funcionamiento.
- Entorno compatible con PostgreSQL (los comandos siguientes utilizan una terminal de Linux).
- Cliente de línea de comandos psql.
- Git.

### Creación de la base de datos

Desde el directorio raíz del repositorio, configurar la codificación del cliente antes de ejecutar los scripts y crear una base de datos nueva con codificación UTF-8:

```bash
export PGCLIENTENCODING=UTF8
createdb -h localhost -U postgres -E UTF8 -T template0 poc_fichas_hito1
```

### Creación del esquema

```bash
psql -h localhost -U postgres -d poc_fichas_hito1 -v ON_ERROR_STOP=1 -f db/01_esquema.sql
```

### Carga inicial de catálogos

```bash
psql -h localhost -U postgres -d poc_fichas_hito1 -v ON_ERROR_STOP=1 -f db/02_catalogos.sql
```

### Comprobación de la carga inicial

Después de ejecutar los dos scripts, comprobar las tablas, la vista y los conteos mediante consultas de solo lectura:

```bash
psql -h localhost -U postgres -d poc_fichas_hito1 -v ON_ERROR_STOP=1
```

Dentro de `psql`, ejecutar:

```sql
SELECT
    (SELECT COUNT(*) FROM catalogo) AS catalogos,
    (SELECT COUNT(*) FROM opcion_catalogo) AS opciones,
    (SELECT COUNT(*) FROM categoria_parte) AS combinaciones;
```

Resultados esperados: 33 catálogos, 371 opciones y 632 combinaciones.

Para listar las nueve tablas y la vista `resumen_ficha`, ejecutar los comandos `\dt` y `\dv` en `psql`.

Durante el Hito 1 se realizaron comprobaciones auxiliares de integridad, almacenamiento de borradores, relaciones entre ingredientes y pasos y cálculo del resumen. Los resultados se documentan en [03_modelo_datos.md](docs/03_modelo_datos.md).

Los scripts deben ejecutarse en una base de datos nueva, siguiendo el orden establecido.

El archivo `.env.example` contiene los parámetros de referencia para la configuración de la conexión con PostgreSQL. Ajustar `DB_NAME` al nombre de la base de datos creada (`poc_fichas_hito1` en este ejemplo) y los parámetros de usuario y conexión a los del entorno utilizado. Las credenciales reales se gestionarán mediante variables de entorno y no se almacenarán en el repositorio.

## 9. Gestión del repositorio

El proyecto utiliza Git y GitHub como herramientas de control de versiones y desarrollo colaborativo.

### Estrategia de ramas

| Rama | Propósito |
|---|---|
| main | Mantener la versión estable del proyecto. |
| develop | Integrar las contribuciones del equipo. |
| feature/... | Desarrollar actividades específicas asociadas a los issues. |

Las actividades se organizan mediante issues y milestones, asignando responsables y utilizando Pull Requests para la revisión e integración de los cambios.

Cada Pull Request debe ser revisado por otro integrante del equipo antes de su integración.

### Milestones

- Hito 1 - Análisis y diseño.
- Hito 2 - Construcción.
- Hito 3 - Instalación, validación y defensa.

## 10. Estructura del proyecto

```text
poc-fichas-equipo-07/
├── README.md
├── BITACORA_IA.md
├── .gitignore
├── .env.example
├── docs/
│   ├── 01_hallazgos.md
│   ├── 02_requisitos.md
│   ├── 03_modelo_datos.md
│   ├── 04_ux.md
│   └── modelo_er.mmd
└── db/
    ├── 01_esquema.sql
    └── 02_catalogos.sql
```

## 11. Uso de inteligencia artificial

Se emplearon herramientas de inteligencia artificial como apoyo para el análisis del instrumento original, el levantamiento de requisitos funcionales, la normalización de la base de datos y la elaboración de los scripts SQL.

Las interacciones, observaciones y correcciones se documentan en el archivo [BITACORA_IA.md](BITACORA_IA.md).

## 12. Ética y protección de datos

La prueba de concepto utiliza exclusivamente datos ficticios para representar informantes, relatos y coordenadas geográficas.

No se incorporan credenciales ni información personal real en el repositorio. Se reconoce que los saberes ancestrales registrados pertenecen a las comunidades y deben manejarse respetando su identidad cultural.

## 13. Resultados del Hito 1

Como resultado de la etapa de análisis y diseño, se elaboraron los siguientes componentes:

- Análisis de las seis hojas del instrumento original.
- Documentación de 12 hallazgos relacionados con la estructura y el registro de información.
- Especificación de 19 requisitos funcionales.
- Normalización del modelo de datos hasta la tercera forma normal (3FN).
- Diseño del diagrama entidad-relación mediante Mermaid.
- Elaboración del diccionario de datos.
- Elaboración de los scripts SQL de creación y carga inicial de catálogos.
- Selección y justificación de React, Python, FastAPI y PostgreSQL.
- Definición de la arquitectura de componentes en un entorno Linux.
- Diseño de la interfaz y consideraciones de usabilidad.
- Documentación del uso de inteligencia artificial.

Estos resultados constituyen la base técnica y documental para la construcción de la prueba de concepto en el Hito 2.
