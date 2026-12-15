# Modelo de datos — Hito 1

**Equipo:** 07  
**Asignatura:** Desarrollo de Software Empresarial  
**Universidad:** Universidad Técnica del Norte  
**Proyecto:** EMPOWER2LIV@UTN  
**Subproyecto 6:** Saberes Ancestrales  
**Etapa:** Hito 1 - Análisis y diseño

## Objetivo

Definir un modelo relacional para PostgreSQL que preserve la información del instrumento original, reduzca la redundancia y establezca las restricciones necesarias para el registro digital de fichas de campo. El diagrama entidad-relación en Mermaid sirve de base para los scripts de creación del esquema y carga inicial de catálogos.

## Fuente y unidad de registro
Ficha Excel versión 1, hojas Instrucciones, 1_Datos_generales, 2_Ingredientes, 3_Preparacion, 4_Resumen y Listas; guía actualizada, actividad 3. Una ficha corresponde a un plato y un informante; no se supone que nombres iguales identifiquen personas o platos iguales.

## Normalización hasta la tercera forma normal (3FN)

**Sin normalizar:** ficha con atributos generales, tres significados, hasta 40 filas de ingredientes, hasta 25 pasos, listas de meses y números de ingredientes en una celda. Dependencias de trabajo: ficha → datos generales; (ficha, número) → atributos de ingrediente o paso; (ficha, posición) → significado.

**1FN:** separar ingredientes y pasos en filas individuales; descomponer significados por posición, períodos por selección y participantes del paso en una tabla puente. GPS se separa en latitud y longitud. Relatos y cantidades expresadas en lenguaje natural son valores escalares, no listas.

**2FN:** los atributos de ingrediente y paso dependen de la clave compuesta completa (ficha, número). En las relaciones de participación solo se guardan las claves; no se repiten nombres. Los datos generales dependen de ficha.id, no de parte de una clave compuesta.

**3FN:** separar catálogos y opciones; el texto de una opción depende de su id, no de la ficha. Los datos de la lista y su columna dependen de catalogo.codigo. La compatibilidad categoría/parte se representa en una relación propia. No se guardan totales ni descripciones de catálogos duplicadas. Se conserva el tiempo declarado como observación distinta del cálculo. No se separa informante/plato en maestros por falta de identificadores globales y porque sus atributos se registran en el contexto de la entrevista.

## Diagrama entidad-relación (Mermaid)
Fuente editable: [modelo_er.mmd](modelo_er.mmd). Las relaciones de opciones se agrupan visualmente por entidad; el diccionario y SQL precisan cada FK.
```mermaid
erDiagram
    catalogo {
        text codigo PK
        text columna_excel UK
    }
    opcion_catalogo {
        bigint id PK
        text catalogo_codigo FK
        text valor
        integer orden
    }
    categoria_parte {
        bigint categoria_id PK, FK
        bigint parte_id PK, FK
    }
    ficha {
        bigint id PK
        text estado
        text codigo UK
        date fecha_registro
        bigint comunidad_id FK
        text comunidad_otro
        numeric latitud
        numeric longitud
        numeric altitud_m
        text informante
        bigint edad_id FK
        text edad_otro
        bigint sexo_id FK
        text sexo_otro
        bigint rol_id FK
        text rol_otro
        bigint idioma_id FK
        text idioma_otro
        integer anios_preparando
        bigint aprendio_id FK
        text aprendio_otro
        text relato_aprendizaje
        text plato
        text plato_local
        bigint tipo_plato_id FK
        text tipo_plato_otro
        bigint ocasion_id FK
        text ocasion_otro
        bigint frecuencia_id FK
        text frecuencia_otro
        text motivo_desuso
        numeric tiempo_declarado_h
        bigint quien_prepara_id FK
        text quien_prepara_otro
        bigint como_come_id FK
        text como_come_otro
        bigint como_sirve_id FK
        text como_sirve_otro
        bigint orden_servicio_id FK
        text orden_servicio_otro
        bigint comida_dia_id FK
        text comida_dia_otro
        boolean consentimiento
    }
    ficha_significado {
        bigint ficha_id PK, FK
        smallint posicion PK
        bigint significado_id FK
        text significado_otro
    }
    ingrediente {
        bigint ficha_id PK, FK
        smallint numero PK
        text nombre
        text nombre_local
        text nombre_cientifico
        bigint categoria_id FK
        text categoria_otro
        bigint valor_energetico_id FK
        text valor_energetico_otro
        bigint parte_id FK
        text parte_otro
        bigint unidad_id FK
        text unidad_otro
        text cantidad
        bigint procesamiento_id FK
        text procesamiento_otro
        bigint indispensable_id FK
        text indispensable_otro
        bigint obtencion_id FK
        text obtencion_otro
        bigint disponibilidad_id FK
        text disponibilidad_otro
    }
    ingrediente_periodo {
        bigint id PK
        bigint ficha_id FK
        smallint ingrediente_numero FK
        bigint periodo_id FK
        text periodo_otro
    }
    paso {
        bigint ficha_id PK, FK
        smallint numero PK
        text descripcion
        bigint tecnica_id FK
        text tecnica_otro
        bigint tecnica_local_id FK
        text tecnica_local_otro
        bigint utensilio_id FK
        text utensilio_otro
        bigint equipo_id FK
        text equipo_otro
        numeric tiempo_min
        bigint responsable_id FK
        text responsable_otro
        text gesto_ritual
        text evidencia
    }
    paso_ingrediente {
        bigint ficha_id PK, FK
        smallint paso_numero PK, FK
        smallint ingrediente_numero PK, FK
    }
    catalogo ||--o{ opcion_catalogo : contiene
    opcion_catalogo ||--o{ categoria_parte : categoria
    opcion_catalogo ||--o{ categoria_parte : parte
    ficha ||--o{ ficha_significado : expresa
    ficha ||--o{ ingrediente : registra
    ficha ||--o{ paso : ordena
    ingrediente ||--o{ ingrediente_periodo : disponible
    paso ||--o{ paso_ingrediente : incluye
    ingrediente ||--o{ paso_ingrediente : participa
    opcion_catalogo o|--o{ ficha : opciones
    opcion_catalogo o|--o{ ficha_significado : significado
    opcion_catalogo o|--o{ ingrediente : opciones
    opcion_catalogo o|--o{ ingrediente_periodo : periodo
    opcion_catalogo o|--o{ paso : opciones
    categoria_parte o|--o{ ingrediente : restringe
```

## Entidades y responsabilidades

| Entidad | Responsabilidad |
|---|---|
| `catalogo` | Identificar las listas de referencia del instrumento. |
| `opcion_catalogo` | Almacenar los valores y el orden de cada lista. |
| `categoria_parte` | Definir las combinaciones compatibles de categoría y parte utilizada. |
| `ficha` | Almacenar los datos generales y el estado de registro. |
| `ficha_significado` | Conservar los tres significados según su posición. |
| `ingrediente` | Registrar los ingredientes y sus características. |
| `ingrediente_periodo` | Representar los períodos de disponibilidad de cada ingrediente. |
| `paso` | Registrar los pasos de preparación. |
| `paso_ingrediente` | Asociar los pasos con los ingredientes de la misma ficha. |

La vista `resumen_ficha` calcula los indicadores derivados sin duplicar los datos almacenados.

## Diccionario de datos
Los campos sin NOT NULL admiten NULL para borradores. PK implica NOT NULL. Los campos *_otro conservan texto libre; no se añade una opción inventada a los catálogos.

### catalogo
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `codigo` | `text` | `PRIMARY KEY` | Listas!A1:AG1 | Nombre exacto de la lista |
| `columna_excel` | `text` | `NOT NULL UNIQUE` | Listas!A1:AG1 | Columna de origen |

### opcion_catalogo
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `id` | `bigint` | `GENERATED ALWAYS AS IDENTITY PRIMARY KEY` | Diseño | Identificador |
| `catalogo_codigo` | `text` | `NOT NULL` | Listas | Lista propietaria |
| `valor` | `text` | `NOT NULL` | Listas | Texto literal |
| `orden` | `integer` | `NOT NULL CHECK (orden > 0)` | Listas | Orden original |

Restricciones de tabla: `UNIQUE (catalogo_codigo, valor)`; `UNIQUE (catalogo_codigo, orden)`; `FOREIGN KEY (catalogo_codigo) REFERENCES catalogo (codigo)`.

### categoria_parte
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `categoria_id` | `bigint` | `NOT NULL` | Listas!M,N | Categoría |
| `parte_id` | `bigint` | `NOT NULL` | Listas!Y,AC | Parte permitida |

Restricciones de tabla: `PRIMARY KEY (categoria_id, parte_id)`; `FOREIGN KEY (categoria_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (parte_id) REFERENCES opcion_catalogo (id)`.

### ficha
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `id` | `bigint` | `GENERATED ALWAYS AS IDENTITY PRIMARY KEY` | Diseño | Identificador interno |
| `estado` | `text` | `NOT NULL DEFAULT 'BORRADOR' CHECK (estado IN ('BORRADOR','COMPLETA'))` | Guía 3.1 | Estado de captura |
| `codigo` | `text` | `UNIQUE` | 1_Datos_generales!B5 | Código de ficha |
| `fecha_registro` | `date` | `NULL permitido` | 1_Datos_generales!B6 | Fecha de registro |
| `comunidad_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B7 | Comunidad (opción) |
| `comunidad_otro` | `text` | `NULL permitido` | 1_Datos_generales!B7 | Comunidad (respuesta libre) |
| `latitud` | `numeric` | `CHECK (latitud BETWEEN -90 AND 90)` | 1_Datos_generales!B8 | Latitud opcional |
| `longitud` | `numeric` | `CHECK (longitud BETWEEN -180 AND 180)` | 1_Datos_generales!B8 | Longitud opcional |
| `altitud_m` | `numeric` | `NULL permitido` | 1_Datos_generales!B9 | Altitud en metros |
| `informante` | `text` | `NULL permitido` | 1_Datos_generales!B12 | Nombre o código ficticio |
| `edad_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B13 | Rango de edad (opción) |
| `edad_otro` | `text` | `NULL permitido` | 1_Datos_generales!B13 | Rango de edad (respuesta libre) |
| `sexo_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B14 | Sexo (opción) |
| `sexo_otro` | `text` | `NULL permitido` | 1_Datos_generales!B14 | Sexo (respuesta libre) |
| `rol_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B15 | Rol comunitario (opción) |
| `rol_otro` | `text` | `NULL permitido` | 1_Datos_generales!B15 | Rol comunitario (respuesta libre) |
| `idioma_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B16 | Idioma (opción) |
| `idioma_otro` | `text` | `NULL permitido` | 1_Datos_generales!B16 | Idioma (respuesta libre) |
| `anios_preparando` | `integer` | `CHECK (anios_preparando >= 0)` | 1_Datos_generales!B17 | Años preparando el plato |
| `aprendio_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B18 | De quién aprendió (opción) |
| `aprendio_otro` | `text` | `NULL permitido` | 1_Datos_generales!B18 | De quién aprendió (respuesta libre) |
| `relato_aprendizaje` | `text` | `NULL permitido` | 1_Datos_generales!B19 | Relato de aprendizaje |
| `plato` | `text` | `NULL permitido` | 1_Datos_generales!B22 | Nombre común del plato |
| `plato_local` | `text` | `NULL permitido` | 1_Datos_generales!B23 | Nombre en lengua local |
| `tipo_plato_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B24 | Tipo de plato (opción) |
| `tipo_plato_otro` | `text` | `NULL permitido` | 1_Datos_generales!B24 | Tipo de plato (respuesta libre) |
| `ocasion_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B25 | Ocasión principal (opción) |
| `ocasion_otro` | `text` | `NULL permitido` | 1_Datos_generales!B25 | Ocasión principal (respuesta libre) |
| `frecuencia_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B26 | Frecuencia (opción) |
| `frecuencia_otro` | `text` | `NULL permitido` | 1_Datos_generales!B26 | Frecuencia (respuesta libre) |
| `motivo_desuso` | `text` | `NULL permitido` | 1_Datos_generales!B27 | Motivo si ya casi no se prepara |
| `tiempo_declarado_h` | `numeric` | `CHECK (tiempo_declarado_h >= 0)` | 1_Datos_generales!B28 | Horas declaradas por informante |
| `quien_prepara_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B29 | Quién lo prepara actualmente (opción) |
| `quien_prepara_otro` | `text` | `NULL permitido` | 1_Datos_generales!B29 | Quién lo prepara actualmente (respuesta libre) |
| `como_come_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B37 | Cómo se come (opción) |
| `como_come_otro` | `text` | `NULL permitido` | 1_Datos_generales!B37 | Cómo se come (respuesta libre) |
| `como_sirve_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B38 | Cómo se sirve (opción) |
| `como_sirve_otro` | `text` | `NULL permitido` | 1_Datos_generales!B38 | Cómo se sirve (respuesta libre) |
| `orden_servicio_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B39 | Orden de servicio (opción) |
| `orden_servicio_otro` | `text` | `NULL permitido` | 1_Datos_generales!B39 | Orden de servicio (respuesta libre) |
| `comida_dia_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B40 | Comida del día (opción) |
| `comida_dia_otro` | `text` | `NULL permitido` | 1_Datos_generales!B40 | Comida del día (respuesta libre) |
| `consentimiento` | `boolean` | `NULL permitido` | Instrucciones!B9 | Registro de consentimiento para los casos de prueba ficticios (campo adicional de diseño) |

Restricciones de tabla: `FOREIGN KEY (comunidad_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (edad_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (sexo_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (rol_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (idioma_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (aprendio_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (tipo_plato_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (ocasion_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (frecuencia_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (quien_prepara_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (como_come_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (como_sirve_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (orden_servicio_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (comida_dia_id) REFERENCES opcion_catalogo (id)`; `CHECK ((latitud IS NULL) = (longitud IS NULL))`.

### ficha_significado
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `ficha_id` | `bigint` | `NOT NULL` | 1_Datos_generales!B32:B34 | Ficha |
| `posicion` | `smallint` | `NOT NULL CHECK (posicion BETWEEN 1 AND 3)` | 1_Datos_generales!B32:B34 | Principal, segundo, tercero |
| `significado_id` | `bigint` | `NULL permitido` | 1_Datos_generales!B32:B34 | Significado según posición (opción) |
| `significado_otro` | `text` | `NULL permitido` | 1_Datos_generales!B32:B34 | Significado según posición (respuesta libre) |

Restricciones de tabla: `FOREIGN KEY (significado_id) REFERENCES opcion_catalogo (id)`; `PRIMARY KEY (ficha_id, posicion)`; `FOREIGN KEY (ficha_id) REFERENCES ficha (id) ON DELETE CASCADE`.

### ingrediente
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `ficha_id` | `bigint` | `NOT NULL` | 2_Ingredientes!A7:A46 | Ficha |
| `numero` | `smallint` | `NOT NULL CHECK (numero BETWEEN 1 AND 40)` | 2_Ingredientes!A7:A46 | Número dentro de ficha |
| `nombre` | `text` | `NULL permitido` | 2_Ingredientes!B7:B46 | Nombre común |
| `nombre_local` | `text` | `NULL permitido` | 2_Ingredientes!C7:C46 | Nombre local |
| `nombre_cientifico` | `text` | `NULL permitido` | 2_Ingredientes!D7:D46 | Nombre científico |
| `categoria_id` | `bigint` | `NULL permitido` | 2_Ingredientes!E7:E46 | Categoría (opción) |
| `categoria_otro` | `text` | `NULL permitido` | 2_Ingredientes!E7:E46 | Categoría (respuesta libre) |
| `valor_energetico_id` | `bigint` | `NULL permitido` | 2_Ingredientes!F7:F46 | Valor energético cultural (opción) |
| `valor_energetico_otro` | `text` | `NULL permitido` | 2_Ingredientes!F7:F46 | Valor energético cultural (respuesta libre) |
| `parte_id` | `bigint` | `NULL permitido` | 2_Ingredientes!G7:G46 | Parte utilizada (opción) |
| `parte_otro` | `text` | `NULL permitido` | 2_Ingredientes!G7:G46 | Parte utilizada (respuesta libre) |
| `unidad_id` | `bigint` | `NULL permitido` | 2_Ingredientes!H7:H46 | Unidad (opción) |
| `unidad_otro` | `text` | `NULL permitido` | 2_Ingredientes!H7:H46 | Unidad (respuesta libre) |
| `cantidad` | `text` | `NULL permitido` | 2_Ingredientes!I7:I46 | Cantidad literal (incluye al gusto o fracciones; sin pérdida) |
| `procesamiento_id` | `bigint` | `NULL permitido` | 2_Ingredientes!J7:J46 | Procesamiento previo (opción) |
| `procesamiento_otro` | `text` | `NULL permitido` | 2_Ingredientes!J7:J46 | Procesamiento previo (respuesta libre) |
| `indispensable_id` | `bigint` | `NULL permitido` | 2_Ingredientes!K7:K46 | Indispensable (opción) |
| `indispensable_otro` | `text` | `NULL permitido` | 2_Ingredientes!K7:K46 | Indispensable (respuesta libre) |
| `obtencion_id` | `bigint` | `NULL permitido` | 2_Ingredientes!L7:L46 | Forma de obtención (opción) |
| `obtencion_otro` | `text` | `NULL permitido` | 2_Ingredientes!L7:L46 | Forma de obtención (respuesta libre) |
| `disponibilidad_id` | `bigint` | `NULL permitido` | 2_Ingredientes!N7:N46 | Disponibilidad actual (opción) |
| `disponibilidad_otro` | `text` | `NULL permitido` | 2_Ingredientes!N7:N46 | Disponibilidad actual (respuesta libre) |

Restricciones de tabla: `PRIMARY KEY (ficha_id, numero)`; `FOREIGN KEY (ficha_id) REFERENCES ficha (id) ON DELETE CASCADE`; `FOREIGN KEY (categoria_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (valor_energetico_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (parte_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (unidad_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (procesamiento_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (indispensable_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (obtencion_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (disponibilidad_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (categoria_id, parte_id) REFERENCES categoria_parte (categoria_id, parte_id)`; `CHECK (parte_id IS NULL OR categoria_id IS NOT NULL)`.

### ingrediente_periodo
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `id` | `bigint` | `GENERATED ALWAYS AS IDENTITY PRIMARY KEY` | 2_Ingredientes!M7:M46 | Identificador de selección |
| `ficha_id` | `bigint` | `NOT NULL` | 2_Ingredientes!M7:M46 | Ficha |
| `ingrediente_numero` | `smallint` | `NOT NULL` | 2_Ingredientes!M7:M46 | Ingrediente |
| `periodo_id` | `bigint` | `NULL permitido` | 2_Ingredientes!M7:M46 | Mes o período (opción) |
| `periodo_otro` | `text` | `NULL permitido` | 2_Ingredientes!M7:M46 | Mes o período (respuesta libre) |

Restricciones de tabla: `FOREIGN KEY (periodo_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (ficha_id, ingrediente_numero) REFERENCES ingrediente (ficha_id, numero) ON DELETE CASCADE`; `CHECK (periodo_id IS NOT NULL OR periodo_otro IS NOT NULL)`.

### paso
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `ficha_id` | `bigint` | `NOT NULL` | 3_Preparacion!A6:A30 | Ficha |
| `numero` | `smallint` | `NOT NULL CHECK (numero BETWEEN 1 AND 25)` | 3_Preparacion!A6:A30 | Orden |
| `descripcion` | `text` | `NULL permitido` | 3_Preparacion!B6:B30 | Descripción del paso |
| `tecnica_id` | `bigint` | `NULL permitido` | 3_Preparacion!D6:D30 | Técnica culinaria (opción) |
| `tecnica_otro` | `text` | `NULL permitido` | 3_Preparacion!D6:D30 | Técnica culinaria (respuesta libre) |
| `tecnica_local_id` | `bigint` | `NULL permitido` | 3_Preparacion!E6:E30 | Técnica local (opción) |
| `tecnica_local_otro` | `text` | `NULL permitido` | 3_Preparacion!E6:E30 | Técnica local (respuesta libre) |
| `utensilio_id` | `bigint` | `NULL permitido` | 3_Preparacion!F6:F30 | Utensilio (opción) |
| `utensilio_otro` | `text` | `NULL permitido` | 3_Preparacion!F6:F30 | Utensilio (respuesta libre) |
| `equipo_id` | `bigint` | `NULL permitido` | 3_Preparacion!G6:G30 | Equipo (opción) |
| `equipo_otro` | `text` | `NULL permitido` | 3_Preparacion!G6:G30 | Equipo (respuesta libre) |
| `tiempo_min` | `numeric` | `CHECK (tiempo_min >= 0)` | 3_Preparacion!H6:H30 | Duración en minutos |
| `responsable_id` | `bigint` | `NULL permitido` | 3_Preparacion!I6:I30 | Quién lo hace (opción) |
| `responsable_otro` | `text` | `NULL permitido` | 3_Preparacion!I6:I30 | Quién lo hace (respuesta libre) |
| `gesto_ritual` | `text` | `NULL permitido` | 3_Preparacion!J6:J30 | Gesto, rezo o regla |
| `evidencia` | `text` | `NULL permitido` | 3_Preparacion!K6:K30 | Referencia textual de evidencia; no se suben fotos |

Restricciones de tabla: `PRIMARY KEY (ficha_id, numero)`; `FOREIGN KEY (ficha_id) REFERENCES ficha (id) ON DELETE CASCADE`; `FOREIGN KEY (tecnica_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (tecnica_local_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (utensilio_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (equipo_id) REFERENCES opcion_catalogo (id)`; `FOREIGN KEY (responsable_id) REFERENCES opcion_catalogo (id)`.

### paso_ingrediente
| Campo | Tipo | Restricción de columna | Origen | Descripción |
|---|---|---|---|---|
| `ficha_id` | `bigint` | `NOT NULL` | 3_Preparacion!C6:C30 | Ficha común |
| `paso_numero` | `smallint` | `NOT NULL` | 3_Preparacion!C6:C30 | Paso |
| `ingrediente_numero` | `smallint` | `NOT NULL` | 3_Preparacion!C6:C30 | Ingrediente participante |

Restricciones de tabla: `PRIMARY KEY (ficha_id, paso_numero, ingrediente_numero)`; `FOREIGN KEY (ficha_id, paso_numero) REFERENCES paso (ficha_id, numero) ON DELETE CASCADE`; `FOREIGN KEY (ficha_id, ingrediente_numero) REFERENCES ingrediente (ficha_id, numero) ON DELETE CASCADE`.

## Resolución de casos especiales

1. **Otro y texto libre:** los pares opción/otro conservan la selección original y su detalle. Si se selecciona una opción explícita Otro se permite el detalle; la API deberá exigirlo al finalizar, no al guardar borrador. «Otro / prefiere no decir» es una opción literal, no obliga a revelar información. Si no existe opción Otro o se transcribe una respuesta no catalogada, se admite texto libre sin id (coherente con Instrucciones!B6 y validaciones sin alerta); no se modifica la lista oficial. El frontend priorizará selección de catálogo. Los textos libres se validarán como una respuesta individual, no como una lista.
2. **Multivalores:** ingrediente_periodo contiene una selección por fila, incluida una respuesta libre por período. paso_ingrediente vincula pasos con ingredientes de la misma ficha, con PK compuesta que impide duplicados. No se almacena «1,2,3» en una columna. Los tres significados mantienen su orden.
3. **Categoría/parte:** se carga una matriz de compatibilidad usando las 12 categorías de CatAnimal y las 38 partes animales; las restantes 11 categorías utilizan las 16 partes vegetales, exactamente como la fórmula del Excel. Se reconoce que agua o minerales no son plantas; se ofrecerá la opción original «No aplica» y se conserva la clasificación original del instrumento. La FK compuesta impide combinar una categoría catalogada con una parte incompatible. Una categoría libre sin id no permite una parte catalogada hasta clasificarla; se permite una descripción libre de parte. Cambiar categoría exige limpiar o seleccionar una parte compatible, sin borrar automáticamente información sin aviso.
4. **Borradores:** solo son obligatorias claves técnicas, estado y número de las filas relacionadas. El estado COMPLETA se gestionará mediante las validaciones de completitud del backend. Las restricciones SQL controlan la integridad estructural; la lógica de negocio controla la finalización de la ficha. Se guardará ficha y cambios dependientes en transacción. Los límites 40/25 conservan la capacidad de la ficha original, no son una regla científica.
5. **Resumen:** vista resumen_ficha, no una tabla materializada. No se cargan filas de ejemplo ni filas vacías preenumeradas. El conteo de ingredientes y pasos usa nombre/descripción no vacíos (COUNTA en Excel); indispensables y disponibilidad cuentan las selecciones, incluso en borradores, como COUNTIF. Tiempo total es suma de minutos / 60. Los valores ausentes se presentan con los textos de marcador en la interfaz, no se guardan como datos. Se conserva aparte el tiempo declarado.

## Trazabilidad de catálogos
| Lista | Rango original no vacío | Opciones |
|---|---|---:|
| SiNo | Listas!A2:A3 | 2 |
| Comunidad | Listas!B2:B7 | 6 |
| Sexo | Listas!C2:C4 | 3 |
| Edad | Listas!D2:D4 | 3 |
| Rol | Listas!E2:E10 | 9 |
| Idioma | Listas!F2:F5 | 4 |
| Aprendio | Listas!G2:G11 | 10 |
| Piso | Listas!H2:H6 | 5 |
| TipoPlato | Listas!I2:I9 | 8 |
| Ocasion | Listas!J2:J21 | 20 |
| Frecuencia | Listas!K2:K7 | 6 |
| Significado | Listas!L2:L9 | 8 |
| Categoria | Listas!M2:M24 | 23 |
| CatAnimal | Listas!N2:N13 | 12 |
| Obtencion | Listas!O2:O8 | 7 |
| Meses | Listas!P2:P22 | 21 |
| ComoCome | Listas!Q2:Q13 | 12 |
| ComoSirve | Listas!R2:R9 | 8 |
| OrdenServicio | Listas!S2:S9 | 8 |
| ComidaDia | Listas!T2:T10 | 9 |
| Significado3 | Listas!U2:U3 | 2 |
| ValorEnerg | Listas!V2:V5 | 4 |
| Disponib | Listas!W2:W6 | 5 |
| PrevProc | Listas!X2:X13 | 12 |
| Parte | Listas!Y2:Y17 | 16 |
| QuienPrepara | Listas!Z2:Z14 | 13 |
| Tecnica | Listas!AA2:AA21 | 20 |
| TecnicaLocal | Listas!AB2:AB20 | 19 |
| ParteAnimal | Listas!AC2:AC39 | 38 |
| Unidad | Listas!AD2:AD18 | 17 |
| Utensilio | Listas!AE2:AE17 | 16 |
| Equipo | Listas!AF2:AF19 | 18 |
| Responsable | Listas!AG2:AG8 | 7 |

Total: **33 listas, 371 opciones**. Piso se conserva aunque no se usa en la captura; CatAnimal sirve para generar la matriz. Significado3 se conserva sin reinterpretar Caliente/Fresco. Los catálogos se tratan como referencias estáticas de la PoC, sin edición por la API.

## Implementación del modelo en PostgreSQL

El diseño entidad-relación documentado en Mermaid constituye la referencia para los dos scripts SQL solicitados en el Hito 1.

| Archivo | Responsabilidad |
|---|---|
| [`01_esquema.sql`](../db/01_esquema.sql) | Creación de las nueve tablas, claves, restricciones, funciones, disparadores, índices y vista de resumen. |
| [`02_catalogos.sql`](../db/02_catalogos.sql) | Carga inicial de las 33 listas, 371 opciones y matriz de 632 combinaciones de categoría y parte utilizada. |

### Orden de ejecución

En una base de datos nueva, desde una sesión de `psql` iniciada en la raíz del repositorio y conectada a dicha base, ejecutar:

```sql
\encoding UTF8
\set ON_ERROR_STOP on
\i db/01_esquema.sql
\i db/02_catalogos.sql
```

Los archivos deben conservarse en UTF-8. La codificación del cliente debe establecerse antes de ejecutar ambos scripts para preservar las tildes y los caracteres especiales presentes tanto en las definiciones del esquema como en los valores de los catálogos.

### Verificación de la instalación

Las tablas y la vista se pueden comprobar mediante `\dt` y `\dv` en `psql`. Para verificar la carga inicial, ejecutar la siguiente consulta:

```sql
SELECT
    (SELECT COUNT(*) FROM catalogo) AS catalogos,
    (SELECT COUNT(*) FROM opcion_catalogo) AS opciones,
    (SELECT COUNT(*) FROM categoria_parte) AS combinaciones;
```

Los conteos esperados son 33 catálogos, 371 opciones y 632 combinaciones (12 × 38 + 11 × 16).

Las pruebas de integridad con datos ficticios se realizaron durante el proceso de validación como comprobación auxiliar. Los registros de prueba se revirtieron mediante `ROLLBACK`. La entrega definitiva conserva únicamente los dos scripts SQL exigidos por la guía.

## Integración con la arquitectura de componentes

PostgreSQL constituye la capa de persistencia. El backend se desarrollará con Python y FastAPI, utilizando Psycopg 3 para ejecutar consultas parametrizadas y gestionar transacciones. El frontend React consultará los datos y catálogos a través de la API REST, sin conectarse directamente a la base de datos. El entorno de ejecución del backend y PostgreSQL será Linux Fedora, con compatibilidad prevista con AlmaLinux.

## Resultado del diseño

El modelo relacional documenta las nueve entidades, sus atributos, claves, relaciones y restricciones, así como la trazabilidad de los campos y catálogos respecto al instrumento original. La normalización hasta 3FN, el diagrama Mermaid y los scripts SQL constituyen la base de persistencia para la construcción de la prueba de concepto.


## Validación del modelo de datos

### Validación en Linux Fedora

El 15 de diciembre de 2026 se ejecutaron los scripts SQL en PostgreSQL 18.6, utilizando DBeaver 26.2.3 sobre Linux Fedora.

Los resultados registrados fueron:

- Creación satisfactoria de las nueve tablas.
- Carga de 33 catálogos y 371 opciones.
- Generación de 632 combinaciones categoría/parte.
- Ejecución satisfactoria de las comprobaciones auxiliares de integridad del modelo.

### Resultados de las comprobaciones

| Comprobación | Resultado |
|---|---|
| Ejecución del esquema | Satisfactoria |
| Creación de las nueve tablas | Satisfactoria |
| Creación de la vista `resumen_ficha` | Satisfactoria |
| Carga inicial de catálogos y compatibilidades | Satisfactoria |
| Almacenamiento de fichas en borrador | Aprobada |
| Respuestas con la opción «Otro» | Aprobada |
| Períodos múltiples | Aprobada |
| Compatibilidad categoría/parte | Aprobada |
| Integridad entre fichas, ingredientes y pasos | Aprobada |
| Validación de coordenadas | Aprobada |
| Cálculo del resumen | Aprobada |

La comprobación auxiliar finalizó con un aviso `NOTICE: OK`, seguido de `DO` y `ROLLBACK`, sin errores. La reversión de la transacción eliminó los registros ficticios utilizados durante la prueba.

### Conclusión de la validación

La validación confirmó el funcionamiento del esquema, la carga inicial de catálogos y las reglas de integridad contempladas en las comprobaciones. Se establece UTF-8 como codificación del procedimiento de ejecución para preservar los caracteres del instrumento original.

Se mantienen como entregables del Hito 1 los scripts `01_esquema.sql` y `02_catalogos.sql`, junto con el modelo Mermaid y su diccionario de datos. Las comprobaciones auxiliares se documentan como evidencia del trabajo realizado y no constituyen un tercer script de entrega.
