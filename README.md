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

## 4. Herramientas del Hito 2

| Herramienta | Uso y motivo de elección |
|---|---|
| Fedora 44 | Entorno de ejecución y verificación de la PoC. Permitió ejecutar Python, Node.js y un clúster PostgreSQL local en la misma máquina de la demostración. |
| React, JavaScript y CSS | React mantiene el estado del formulario y permite editar ingredientes y pasos sin recargar la página. JavaScript maneja las interacciones y las solicitudes a la API. CSS adapta el formulario y el listado al ancho disponible. |
| Node.js, npm y Vite | Node.js ejecuta las herramientas del frontend. npm instala las versiones fijadas en `package-lock.json`. Vite sirve la interfaz durante el desarrollo, reenvía las peticiones al backend y compila los archivos estáticos. |
| Python, `venv` y pip | Python implementa las reglas del registro. `venv` aísla las dependencias y pip las instala desde `backend/requirements.txt`. |
| FastAPI, Pydantic y Uvicorn | FastAPI define la API REST y genera OpenAPI y Swagger UI. Pydantic valida la estructura y los tipos de las fichas. Uvicorn sirve la API por HTTP en el puerto 8000. |
| Psycopg 3 y PostgreSQL | Psycopg ejecuta consultas SQL parametrizadas y gestiona la transacción que guarda la ficha y sus relaciones. PostgreSQL aplica las restricciones del modelo del Hito 1 y calcula los indicadores mediante la vista `resumen_ficha`. |
| `initdb`, `pg_ctl`, `createdb` y `psql` | Las utilidades de PostgreSQL preparan e inician el clúster aislado, crean la base exclusiva de la PoC, cargan los dos scripts originales y permiten verificar los datos con SQL. |
| `curl`, `backend.demo` y Playwright con Brave | `curl` comprobó la disponibilidad de los servicios. `backend.demo` ejercitó la API con una ficha ficticia. Playwright con Brave verificó las interacciones del formulario y la vista móvil durante la implementación. |
| Git, GitHub y Mermaid | Git aisló los cambios en la rama del Hito 2. GitHub aloja el repositorio del equipo. Mermaid permite editar y revisar los diagramas desde el mismo repositorio. |
| Codex | Apoyó la implementación, el diagnóstico y las pruebas. Las intervenciones y correcciones se registran en la [bitácora](BITACORA_IA.md). |

## 5. Arquitectura de componentes

Se seleccionó una arquitectura cliente-servidor con un backend monolítico modular y separación lógica entre la presentación, la lógica de negocio y la persistencia de datos.

El diseño parte del análisis de la ficha Excel original, la normalización de sus datos y la construcción de un modelo relacional en PostgreSQL. La API REST desarrollada con Python y FastAPI gestiona la información. La interfaz web de React presenta los formularios y el resumen.

### Cómo se conectan las herramientas

```mermaid
flowchart LR
    U["Navegador"]
    subgraph L["Fedora · entorno de la PoC"]
        F["React + JavaScript + CSS<br/>Formularios y resumen"]
        V["Vite · Node.js + npm<br/>Desarrollo y compilación"]
        A["Uvicorn + FastAPI + Pydantic<br/>API y validación"]
        P["Psycopg 3<br/>Consultas y transacciones"]
        D[("PostgreSQL<br/>Fichas, catálogos y resumen_ficha")]
        V -->|"Sirve la interfaz en 5173"| F
        V <-->|"Reenvía /api en desarrollo"| A
        A --> P
        P <-->|"SQL parametrizado"| D
    end
    U <-->|"Muestra la interfaz y recibe acciones"| F
    F <-->|"HTTP y JSON"| V
    H["Hito 1 · dos scripts SQL"] -->|"Cargan esquema y catálogos"| D
```

Al guardar una ficha, React envía sus datos en JSON. Vite reenvía la solicitud a FastAPI, que valida los datos y guarda la ficha y sus relaciones en una transacción mediante Psycopg 3. Cuando se consulta el resumen, la API lee los indicadores de la vista de PostgreSQL y los devuelve a la interfaz.

### 5.1. Instrumento original Excel

El archivo Excel constituye la fuente principal para el análisis de requisitos, la identificación de los campos de registro, las reglas de validación, los catálogos y las relaciones entre los datos.

Su estructura se analiza y normaliza hasta la tercera forma normal (3FN), permitiendo trasladar la información a un modelo relacional sin pérdida de los datos originales.

El Excel se utiliza como instrumento de referencia para el diseño, no como mecanismo de importación de datos durante el funcionamiento de la aplicación.

### 5.2. Frontend

El frontend utiliza React, JavaScript, CSS y Vite. Sus responsabilidades son las siguientes.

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

El backend utiliza Python y FastAPI. Sus responsabilidades son las siguientes.

- Recibir y procesar las solicitudes HTTP del frontend.
- Implementar las reglas de negocio.
- Validar la información recibida.
- Gestionar las operaciones de creación, consulta y actualización.
- Administrar las transacciones de base de datos.
- Consultar los catálogos almacenados en PostgreSQL.
- Proporcionar los datos necesarios para la visualización del resumen.
- Gestionar los errores y las respuestas de la API.

La comunicación con PostgreSQL se realiza mediante Psycopg 3, utilizando consultas parametrizadas y mecanismos de control transaccional.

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

## 8. Instalación y ejecución del Hito 2

La PoC se ejecuta en Fedora con Python, Node.js, npm y PostgreSQL. Se comprobó con Python 3.14, Node.js 24 y PostgreSQL 18. Ejecuta los comandos desde la raíz del repositorio.

### Dependencias

```bash
python3 -m venv .venv
.venv/bin/python -m pip install -r backend/requirements.txt
npm --prefix frontend ci
```

### PostgreSQL local para la PoC

Esta configuración crea un clúster independiente, con autenticación local por el usuario de Linux y un socket privado. Usa `.pg-local` como directorio de datos. Si ya dispones de una instancia autorizada, crea una base exclusiva, configura la conexión con ayuda de `.env.example` y aplica los dos scripts únicamente si confirmas que la base está vacía.

```bash
(
  set -e
  pgdir="$PWD/.pg-local"
  mkdir -p -m 700 "$pgdir"
  if [ ! -f "$pgdir/data/PG_VERSION" ]; then
    initdb -D "$pgdir/data" --encoding=UTF8 --locale=C.UTF-8 \
      --auth-local=peer --auth-host=scram-sha-256
  fi

  export PGHOST="$pgdir" PGPORT=55407 PGCLIENTENCODING=UTF8
  if ! pg_isready -q; then
    pg_ctl -D "$pgdir/data" -l "$pgdir/postgres.log" \
      -o "-c listen_addresses='' -k $pgdir -p $PGPORT" -w start
  fi

  export PGDATABASE=poc_fichas_equipo_07
  existe=$(psql -XAt -d postgres -c "SELECT 1 FROM pg_database WHERE datname = 'poc_fichas_equipo_07'")
  if [ -z "$existe" ]; then
    createdb "$PGDATABASE"
  fi

  objetos=$(psql -XAt -c "SELECT count(*) FROM pg_class WHERE relnamespace = 'public'::regnamespace")
  if [ "$objetos" = 0 ]; then
    psql -X -v ON_ERROR_STOP=1 -f db/01_esquema.sql -f db/02_catalogos.sql
  fi

  if [ ! -e .env ]; then
    umask 077
    cat > .env <<EOF
DB_HOST="$PGHOST"
DB_PORT=$PGPORT
DB_NAME=$PGDATABASE
DB_USER=$(id -un)
DB_PASSWORD=
EOF
  fi

  psql -X -v ON_ERROR_STOP=1 -c "SELECT
    (SELECT count(*) FROM catalogo) AS catalogos,
    (SELECT count(*) FROM opcion_catalogo) AS opciones,
    (SELECT count(*) FROM categoria_parte) AS combinaciones"
)
```

Los conteos esperados son 33 catálogos, 371 opciones y 632 combinaciones. Si ya existe un archivo `.env`, verifica que apunte a la base de la PoC. Git ignora el archivo de configuración local y los datos de PostgreSQL.

### Servicios

En la primera terminal:

```bash
set -a
. ./.env
set +a
.venv/bin/python -m uvicorn backend.main:app --host 127.0.0.1 --port 8000
```

En la segunda terminal:

```bash
npm --prefix frontend run dev -- --host 127.0.0.1
```

- [Aplicación web](http://127.0.0.1:5173/)
- [Swagger UI](http://127.0.0.1:8000/docs)
- [Salud de la API y conexión con PostgreSQL](http://127.0.0.1:8000/api/salud)

Vite reenvía las rutas `/api` a `http://127.0.0.1:8000`. Se puede cambiar el destino con la variable de entorno `API_PROXY_TARGET`. Ejecuta `npm --prefix frontend run build` para compilar la interfaz.

### Demostración con datos ficticios

Consulta las [capturas de funcionamiento](capturas/README.md) para ver los flujos de registro, validación y persistencia.

Con el backend activo, ejecuta `.venv/bin/python -m backend.demo` una vez para crear y verificar `PRUEBA-07-001`. El comando conserva una ficha preexistente con ese código. Busca el código en el listado, abre **Locro de papa** y revisa las etapas de ingredientes, preparación y resumen. El segundo paso vincula papa y queso fresco. La vista SQL presenta dos ingredientes, un indispensable, dos pasos, 40 minutos calculados y 0,75 horas declaradas.

El borrador admite campos incompletos. Para finalizar se requieren código, fecha, comunidad, plato, informante, consentimiento afirmativo, al menos un ingrediente con nombre y un paso con descripción. Selecciona una opción original «Otro» para registrar una respuesta personalizada. Al finalizar, completa el detalle de cada opción «Otro» seleccionada. Si registras coordenadas, introduce latitud y longitud juntas. El resumen refleja el último guardado realizado en PostgreSQL.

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
├── backend/
│   ├── requirements.txt
│   ├── main.py
│   ├── models.py
│   ├── db.py
│   ├── fichas.py
│   └── demo.py
├── frontend/
│   ├── package.json
│   ├── package-lock.json
│   ├── vite.config.js
│   ├── index.html
│   └── src/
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
