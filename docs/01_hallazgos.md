
# Actividad 1. Análisis y revisión de la ficha Excel

**Equipo:** 07  
**Asignatura:** Desarrollo de Software Empresarial  
**Universidad:** Universidad Técnica del Norte  
**Proyecto:** EMPOWER2LIV@UTN  
**Subproyecto 6:** Saberes Ancestrales  
**Etapa:** Hito 1 - Análisis y diseño

## 1. Objetivo

Analizar la estructura del instrumento original de recolección de datos sobre ingredientes, saberes y territorio de platos tradicionales andinos, identificando sus campos, relaciones, listas desplegables, fórmulas, restricciones y oportunidades de mejora para su transformación en una aplicación web.

El análisis constituye la base para el levantamiento de requisitos funcionales y la normalización del modelo de datos en PostgreSQL.

## 2. Instrumento analizado

**Archivo:** Ficha_campo_ingredientes_saberes_territorio_versión 1.xlsx

Se analizaron las seis hojas que conforman el instrumento original, considerando su estructura, contenido, validaciones, fórmulas y relaciones entre los datos.

| Hoja | Descripción | Características |
|---|---|---|
| Instrucciones | Indicaciones generales para el registro de información. | Reglas de llenado y consideraciones éticas. |
| 1_Datos_generales | Información del registro, informante, plato tradicional y significado cultural. | 28 campos de registro. |
| 2_Ingredientes | Información detallada de los ingredientes utilizados. | 13 campos de captura por ingrediente y capacidad para 40 registros. |
| 3_Preparacion | Descripción de los pasos y técnicas de preparación. | 10 campos de captura por paso y capacidad para 25 registros. |
| 4_Resumen | Indicadores calculados a partir de la información registrada. | Fórmulas de conteo, clasificación y cálculo de tiempos. |
| Listas | Opciones utilizadas en los controles desplegables. | 33 catálogos y 371 opciones. |

## 3. Metodología de análisis

Para analizar el instrumento original se consideraron las siguientes actividades:

- Identificación de las hojas y sus respectivas funciones.
- Revisión de los campos de captura de información.
- Identificación de listas desplegables y rangos de validación.
- Análisis de las relaciones entre ingredientes y pasos de preparación.
- Identificación de campos con múltiples valores.
- Revisión de las fórmulas utilizadas en el resumen.
- Identificación de inconsistencias y ambigüedades.
- Definición de decisiones de diseño para la transformación del instrumento en un modelo relacional.

## 4. Hallazgos identificados

| Código | Hoja y celda/rango | Problema o ambigüedad constatada | Decisión de diseño |
|---|---|---|---|
| H-01 | 1_Datos_generales!B32:B34; Listas!L2:L9 y U2:U3 | El significado principal y el segundo utilizan opciones relacionadas con identidad, memoria y otros significados culturales, mientras que el tercero utiliza Caliente y Fresco. | Conservar los dos catálogos originales y la posición de cada respuesta mediante la entidad ficha_significado, respetando las denominaciones culturales del instrumento. |
| H-02 | 2_Ingredientes!F5, F7:F46; Listas!V2:V5 | El campo Valor energético contiene las opciones Hembra, Macho, Caliente y Fresco, que no corresponden a una medición nutricional expresada en calorías. | Conservar las opciones originales como una clasificación cultural, sin realizar conversiones a unidades energéticas convencionales. |
| H-03 | Listas!H1:H6 | El catálogo Piso contiene cinco opciones, pero no se encuentra asociado a las validaciones de las hojas de captura. | Incorporar el catálogo dentro de la estructura de referencia de PostgreSQL, sin crear un campo obligatorio adicional. Conservar el registro de altitud existente en B9. |
| H-04 | 2_Ingredientes!M7:M46; A2; Listas!P2:P22 | Los períodos de disponibilidad pueden contener múltiples meses o períodos agrícolas dentro de una misma celda, dificultando su almacenamiento y consulta independiente. | Implementar la entidad ingrediente_periodo para almacenar cada selección de manera independiente, conservando las denominaciones originales y permitiendo respuestas personalizadas. |
| H-05 | 3_Preparacion!C6:C30; 2_Ingredientes!A7:A46 | Los ingredientes utilizados en un paso pueden registrarse como una lista de números dentro de una celda, sin mecanismos de integridad referencial. | Implementar la entidad paso_ingrediente para representar la relación de muchos a muchos entre pasos e ingredientes, garantizando que pertenezcan a la misma ficha. |
| H-06 | 2_Ingredientes!G7:G46; Listas!M2:M24, N2:N13, Y2:Y17, AC2:AC39 | La fórmula IF(COUNTIF(CatAnimal,$E7)>0,PartesAnimal,PartesVegetal) asigna las partes vegetales a todas las categorías que no pertenecen al grupo animal, incluyendo categorías como Agua/líquido. | Reproducir la lógica del instrumento mediante una matriz de compatibilidad categoría/parte, conservando la opción No aplica y evitando modificar arbitrariamente la clasificación original. |
| H-07 | 1_Datos_generales!B28; 3_Preparacion!H32; 4_Resumen!B23 | El instrumento contiene un tiempo declarado por el informante y un tiempo calculado a partir de los minutos registrados en los pasos de preparación. Ambos valores pueden ser diferentes. | Almacenar el tiempo declarado como un dato independiente y calcular el tiempo total de preparación mediante la vista resumen_ficha. |
| H-08 | 1_Datos_generales!B8 | Las coordenadas geográficas se registran dentro de una sola celda, sin validaciones independientes para latitud y longitud. | Separar las coordenadas en dos campos numéricos opcionales, aplicando rangos de -90 a 90 para latitud y de -180 a 180 para longitud. |
| H-09 | Instrucciones!B6; 3_Preparacion!A2; Listas!AB20, AE17, AF19 | El instrumento permite registrar respuestas correspondientes a la opción Otro dentro de la misma celda, sin diferenciar la selección del texto personalizado. | Incorporar claves foráneas hacia los catálogos y campos adicionales de texto libre, permitiendo conservar la opción seleccionada y su descripción sin modificar los catálogos originales. |
| H-10 | 2_Ingredientes!A6:N6; 3_Preparacion!A5:K5; 4_Resumen!B11:B12, B15:B19, B22:B23 | Las hojas contienen filas de ejemplo y numeraciones preestablecidas que no representan información registrada por los informantes. | Excluir las filas de ejemplo y las filas vacías del almacenamiento. Calcular los indicadores del resumen a partir de los registros efectivos de cada ficha. |
| H-11 | 2_Ingredientes!H7:I46; Listas!AD16:AD18 | Las unidades incluyen expresiones como medida local, al gusto y Otro. Una cantidad exclusivamente numérica podría ocasionar la pérdida de expresiones tradicionales. | Almacenar las cantidades como texto, permitiendo conservar fracciones, medidas locales y expresiones tradicionales sin establecer conversiones arbitrarias. |
| H-12 | 3_Preparacion!K6:K30; K5 | El campo Evidencia contempla referencias a archivos, mientras que el alcance de la prueba de concepto excluye la carga y almacenamiento de fotografías. | Conservar la referencia de evidencia como un campo de texto, sin implementar funcionalidades de carga de archivos o imágenes. |

## 5. Análisis de los catálogos

La hoja Listas contiene 33 catálogos y 371 opciones utilizadas para representar las diferentes características de los datos generales, ingredientes y pasos de preparación.

Para mantener la integridad y facilitar la administración de estas opciones, se definieron las siguientes entidades:

| Entidad | Función |
|---|---|
| catalogo | Identificar y organizar las listas originales del instrumento. |
| opcion_catalogo | Almacenar las opciones correspondientes a cada catálogo, conservando sus denominaciones y orden original. |
| categoria_parte | Representar las combinaciones permitidas entre categorías de ingredientes y partes utilizadas. |

La matriz de compatibilidad categoría/parte se establece a partir de la lógica original del Excel:

- 12 categorías animales relacionadas con 38 opciones de partes animales.
- 11 categorías restantes relacionadas con 16 opciones del catálogo de partes vegetales.

El resultado corresponde a 632 combinaciones de categorías y partes utilizadas.

Los catálogos se incorporan al modelo relacional mediante el archivo `db/02_catalogos.sql`.

## 6. Análisis de las relaciones entre datos

Durante el análisis se identificaron relaciones que requieren estructuras independientes dentro de la base de datos.

| Relación identificada | Cardinalidad | Solución |
|---|---|---|
| Ficha e ingredientes | Uno a muchos | Entidad ingrediente. |
| Ficha y pasos de preparación | Uno a muchos | Entidad paso. |
| Ficha y significados culturales | Uno a muchos | Entidad ficha_significado. |
| Ingrediente y períodos de disponibilidad | Uno a muchos | Entidad ingrediente_periodo. |
| Pasos e ingredientes | Muchos a muchos | Entidad paso_ingrediente. |
| Categorías y partes utilizadas | Muchos a muchos | Entidad categoria_parte. |
| Catálogos y opciones | Uno a muchos | Entidades catalogo y opcion_catalogo. |

Estas relaciones constituyen la base para el proceso de normalización hasta la tercera forma normal (3FN).

## 7. Análisis del resumen de la ficha

La hoja 4_Resumen presenta indicadores obtenidos a partir de la información registrada en las demás hojas del instrumento.

Los principales indicadores identificados son:

- Código de la ficha.
- Nombre del plato tradicional.
- Comunidad.
- Significado cultural principal.
- Total de ingredientes.
- Total de ingredientes indispensables.
- Cantidad de ingredientes con disponibilidad abundante.
- Cantidad de ingredientes con disponibilidad suficiente.
- Cantidad de ingredientes con disponibilidad escasa.
- Cantidad de ingredientes con disponibilidad muy escasa o en riesgo.
- Cantidad de ingredientes que ya no se encuentran.
- Total de pasos de preparación.
- Tiempo total calculado de preparación.

Para evitar redundancias, se definió la vista `resumen_ficha` en PostgreSQL.

Esta vista permite calcular los indicadores a partir de las entidades relacionadas, sin almacenar permanentemente valores que pueden obtenerse mediante consultas.

El tiempo declarado por el informante se conserva como información independiente y complementaria al tiempo calculado.

## 8. Caso de prueba de llenado del instrumento

Para establecer una referencia de comparación entre el instrumento original y la aplicación web, se definió un caso de prueba con información completamente ficticia.

### 8.1. Datos generales del caso de prueba

| Campo | Valor |
|---|---|
| Código de ficha | PRUEBA-07-001 |
| Informante | INF-07 |
| Plato | Sopa de papa con pollo |
| Comunidad | Comunidad ficticia de prueba |
| Tipo de plato | Sopa / locro |
| Número de ingredientes | 10 |
| Número de pasos | 6 |
| Tipo de información | Datos ficticios |

### 8.2. Ingredientes del caso de prueba

| N.º | Ingrediente |
|---:|---|
| 1 | Papa |
| 2 | Pollo |
| 3 | Agua |
| 4 | Sal |
| 5 | Cebolla |
| 6 | Ajo |
| 7 | Zanahoria |
| 8 | Cilantro |
| 9 | Comino |
| 10 | Aceite |

### 8.3. Pasos de preparación

| N.º | Descripción |
|---:|---|
| 1 | Lavar los ingredientes. |
| 2 | Cortar los ingredientes que requieren preparación previa. |
| 3 | Sofreír los ingredientes correspondientes. |
| 4 | Incorporar el agua y el pollo. |
| 5 | Cocinar con los vegetales y condimentos. |
| 6 | Servir el plato. |

El caso de prueba contempla ingredientes de diferentes categorías, respuestas personalizadas mediante la opción Otro y múltiples períodos de disponibilidad.

La información utilizada tiene fines exclusivamente académicos y no representa testimonios, prácticas ni conocimientos atribuidos a informantes reales.

### 8.4. Registro de medición

La medición del tiempo de llenado del instrumento original constituye la línea base para evaluar posteriormente la facilidad de uso de la prueba de concepto. El procedimiento consiste en medir el tiempo desde el inicio de la captura del caso ficticio hasta la obtención del resumen.

| Indicador | Resultado |
|---|---|
| Responsable | Equipo 07; responsable de la medición por confirmar. |
| Fecha y horas de inicio y finalización | No registradas. |
| Tiempo estimado de llenado | Aproximadamente 30 minutos (estimación preliminar, no cronometrada). |
| Errores durante el llenado | No registrados. |
| Dificultades potenciales identificadas en el análisis | Selección de períodos múltiples, asociación manual de ingredientes a pasos y registro de respuestas personalizadas. |
| Evidencia del registro | [Ficha_PRUEBA-07-001.xlsx](Evidencias/Ficha_PRUEBA-07-001.xlsx) |

La ficha de prueba se encuentra registrada en el repositorio. La duración indicada es una estimación de referencia y no constituye una medición experimental; deberá confirmarse mediante un llenado cronometrado antes de utilizarla como línea base de comparación.

## 9. Correspondencia entre hallazgos y soluciones técnicas

| Hallazgo | Solución técnica |
|---|---|
| H-01 | Entidad ficha_significado y catálogos Significado y Significado3. |
| H-02 | Catálogo ValorEnerg. |
| H-03 | Conservación del catálogo Piso. |
| H-04 | Entidad ingrediente_periodo y selección múltiple en React. |
| H-05 | Entidad paso_ingrediente y restricciones de integridad referencial. |
| H-06 | Entidad categoria_parte y selección condicional de opciones. |
| H-07 | Campo tiempo_declarado_h y vista resumen_ficha. |
| H-08 | Campos latitud y longitud con restricciones de rango. |
| H-09 | Claves foráneas y campos de texto adicionales para respuestas personalizadas. |
| H-10 | Almacenamiento de registros efectivos y cálculo dinámico del resumen. |
| H-11 | Campo cantidad de tipo text. |
| H-12 | Campo evidencia de tipo text. |

Las soluciones establecidas mantienen correspondencia con los requisitos funcionales, el modelo entidad-relación y los scripts SQL desarrollados para PostgreSQL.

## 10. Oportunidades de mejora mediante la aplicación web

A partir del análisis del instrumento original se identificaron oportunidades de mejora que orientan el diseño de la prueba de concepto.

| Característica del Excel | Solución definida para la aplicación web |
|---|---|
| Formularios extensos distribuidos en hojas. | Formularios organizados por secciones mediante React. |
| Dependencia de listas y rangos de validación. | Catálogos centralizados en PostgreSQL y consultados mediante FastAPI. |
| Registro de múltiples valores en una celda. | Controles de selección múltiple y almacenamiento relacional. |
| Referencias manuales entre ingredientes y pasos. | Selección de ingredientes registrados en la misma ficha. |
| Respuestas personalizadas dentro de una celda. | Campos dinámicos de texto para la opción Otro. |
| Dependencia de fórmulas del archivo. | Indicadores calculados mediante consultas y vistas de PostgreSQL. |
| Posibilidad de registrar combinaciones inconsistentes. | Validaciones en React, FastAPI y PostgreSQL. |
| Navegación entre diferentes hojas. | Flujo de navegación por etapas con guardado de borradores. |

## 11. Resultados del análisis

Como resultado de la revisión del instrumento original se obtuvieron los siguientes elementos:

- Análisis de las seis hojas que conforman la ficha Excel.
- Identificación y documentación de 12 hallazgos.
- Definición de decisiones de diseño para cada hallazgo identificado.
- Identificación de 33 catálogos y 371 opciones.
- Identificación de relaciones entre los datos de captura.
- Definición de 632 combinaciones de categorías y partes utilizadas.
- Identificación de los indicadores calculados del resumen.
- Definición de un caso de prueba con información ficticia.
- Identificación de oportunidades de mejora para la interfaz web.
- Correspondencia entre los hallazgos y las soluciones del modelo relacional.

El análisis realizado constituye la base para la especificación de los requisitos funcionales, la normalización de la base de datos y la elaboración del modelo entidad-relación mediante Mermaid.
