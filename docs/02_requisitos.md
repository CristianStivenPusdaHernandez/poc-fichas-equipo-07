
# Actividad 2. Levantamiento de requisitos funcionales

**Equipo:** 07  
**Asignatura:** Desarrollo de Software Empresarial  
**Universidad:** Universidad Técnica del Norte  
**Proyecto:** EMPOWER2LIV@UTN  
**Subproyecto 6:** Saberes Ancestrales  
**Etapa:** Hito 1 - Análisis y diseño

## 1. Objetivo

Identificar, analizar y especificar los requisitos funcionales de la prueba de concepto para el registro digital de fichas de campo sobre ingredientes, saberes y territorio de platos tradicionales andinos.

Los requisitos se establecen a partir del análisis de las seis hojas del instrumento original en Excel, las indicaciones del docente y las necesidades funcionales de la prueba de concepto.

Se definieron 19 requisitos funcionales, clasificados según su prioridad, origen, criterios de aceptación y decisiones de diseño.

## 2. Metodología de levantamiento de requisitos

Para la identificación de los requisitos funcionales se consideraron las siguientes actividades:

- Análisis de la estructura del instrumento original.
- Identificación de los campos de registro.
- Revisión de las listas desplegables y reglas de validación.
- Identificación de relaciones entre datos.
- Análisis de las fórmulas utilizadas en el resumen.
- Generación de requisitos mediante inteligencia artificial.
- Ajuste de los requisitos según el alcance del proyecto.
- Definición de criterios de aceptación verificables.
- Correspondencia entre los requisitos y el modelo de datos.

## 3. Prompt utilizado

Para apoyar el levantamiento de requisitos funcionales se utilizó la siguiente instrucción en ChatGPT:

> Analiza las seis hojas de la ficha original y la última guía. Conserva toda la información, referencia las celdas y fórmulas reales, distingue borradores de fichas completas, registra las ambigüedades sin inventar interpretaciones culturales y propone 12 a 20 requisitos verificables con prioridad, origen, criterio Dado/Cuando/Entonces y justificación. No incluyas usuarios, auditoría, importación de Excel, carga de fotos ni despliegue en servidores.

Las respuestas generadas se contrastaron con la estructura del instrumento original y las especificaciones del proyecto, incorporando modificaciones para conservar la información y mantener la coherencia del diseño.

## 4. Clasificación de prioridades

| Prioridad | Descripción |
|---|---|
| Debe | Requisito indispensable para cumplir los objetivos de la prueba de concepto. |
| Debería | Requisito importante que mejora la funcionalidad y organización del sistema. |
| Podría | Requisito complementario cuya implementación no condiciona el funcionamiento principal de la PoC. |

## 5. Especificación de requisitos funcionales

| Código | Descripción | Prioridad | Origen | Criterio de aceptación | Decisión de diseño |
|---|---|---|---|---|---|
| RF-01 | Crear una ficha con identificador único. | Debe | Necesidad del usuario, §3.1.1 | Dado el listado de fichas, cuando el usuario crea y guarda una ficha, entonces esta queda identificada de manera única y disponible para su consulta. | Aceptar: constituye una operación fundamental del sistema. |
| RF-02 | Listar las fichas registradas. | Debe | Necesidad del usuario, §3.1.1 | Dadas dos fichas almacenadas, cuando el usuario accede al listado, entonces ambas se muestran en la interfaz. | Aceptar: permite localizar los registros existentes. |
| RF-03 | Consultar una ficha y sus tres secciones de captura. | Debe | Necesidad del usuario, §3.1.1-2 | Dada una ficha almacenada, cuando el usuario la consulta, entonces puede visualizar sus datos generales, ingredientes y pasos de preparación. | Aceptar: permite recuperar integralmente la información. |
| RF-04 | Editar una ficha existente. | Debe | Necesidad del usuario, §3.1.1 | Dada una ficha registrada, cuando el usuario modifica un dato y guarda los cambios, entonces la información se actualiza sin crear una ficha duplicada. | Aceptar: permite mantener y corregir la información registrada. |
| RF-05 | Registrar los datos generales definidos en la ficha. | Debe | 1_Datos_generales!B5:B9, B12:B19, B22:B29, B32:B34, B37:B40; §3.1.2 | Dada una ficha, cuando el usuario registra los datos generales, guarda y vuelve a abrirla, entonces recupera los valores ingresados. | Modificar: conservar los 28 campos originales, diferenciando los significados culturales y los tiempos declarados. |
| RF-06 | Agregar, editar y eliminar ingredientes de una ficha. | Debe | 2_Ingredientes!A7:N46; §3.1.2, actividad 6 | Dada una ficha con dos ingredientes, cuando el usuario modifica uno y elimina el otro, entonces únicamente permanece el ingrediente actualizado. | Aceptar: permite gestionar los ingredientes como registros independientes. |
| RF-07 | Agregar, editar y eliminar pasos de preparación. | Debe | 3_Preparacion!A6:K30; §3.1.2, actividad 6 | Dada una ficha con dos pasos, cuando el usuario modifica uno y elimina el otro, entonces únicamente permanece el paso actualizado. | Aceptar: permite gestionar individualmente los pasos de preparación. |
| RF-08 | Asociar varios ingredientes de la misma ficha a un paso de preparación. | Debe | 3_Preparacion!C6:C30; §7, escenario 4 | Dada una ficha con dos ingredientes, cuando ambos se asocian a un paso, entonces los dos ingredientes aparecen al consultar dicho paso. | Aceptar: representa una relación de muchos a muchos sin almacenar listas de identificadores en una sola columna. |
| RF-09 | Guardar una ficha incompleta como borrador. | Debe | Necesidad del usuario, §3.1.3 | Dada una ficha con campos sin completar, cuando el usuario selecciona Guardar borrador, entonces los datos ingresados se almacenan correctamente. | Aceptar: permite realizar el registro de información de manera incremental. |
| RF-10 | Retomar el registro de una ficha incompleta. | Debe | Necesidad del usuario, §3.1.3 | Dado un borrador con tres ingredientes, cuando el usuario cierra y vuelve a abrir la aplicación, entonces recupera los tres ingredientes registrados. | Aceptar: garantiza la persistencia de la información entre sesiones. |
| RF-11 | Consultar dinámicamente las opciones desplegables desde PostgreSQL. | Debe | Listas!A1:AG39; §3.1.4 | Dado un catálogo almacenado en PostgreSQL, cuando el usuario abre el selector correspondiente, entonces aparecen las opciones proporcionadas por la API REST. | Aceptar: centraliza los catálogos en la base de datos y evita codificar sus opciones directamente en React. |
| RF-12 | Registrar texto adicional al seleccionar la opción Otro en los catálogos que la contemplen. | Debe | Listas!E10, F5, J21, AB20, AE17, AF19; §3.1.5 | Dada una lista que contiene la opción Otro, cuando el usuario la selecciona e ingresa una descripción, entonces ambos valores se conservan al consultar nuevamente la ficha. | Aceptar: conserva la información personalizada sin alterar los catálogos originales. |
| RF-13 | Filtrar las partes utilizadas según la categoría del ingrediente. | Debe | 2_Ingredientes!E7:G46; Listas!M2:M24, N2:N13, Y2:Y17, AC2:AC39; §3.1.6 | Dados un ingrediente vegetal y uno animal, cuando el usuario selecciona sus categorías, entonces se muestran las partes correspondientes y el backend rechaza combinaciones incompatibles. | Aceptar: mantiene la integridad y consistencia de los datos. |
| RF-14 | Mostrar el resumen calculado de una ficha. | Debe | 4_Resumen!B5:B8, B11:B12, B15:B19, B22:B23; §3.1.7 | Dada una ficha registrada, cuando el usuario agrega un ingrediente y consulta el resumen, entonces los indicadores correspondientes se recalculan según las reglas del instrumento original. | Aceptar: utiliza una vista de PostgreSQL para evitar almacenar valores derivados de manera redundante. |
| RF-15 | Validar los datos ingresados y mostrar mensajes comprensibles. | Debe | Necesidad del usuario, actividades 5 y 6 | Dado un valor incompatible con una regla de validación, cuando el usuario intenta guardarlo, entonces el backend rechaza el valor y la interfaz muestra un mensaje junto al campo correspondiente. | Modificar: diferenciar las validaciones de guardado de borradores de las validaciones de finalización. |
| RF-16 | Duplicar ingredientes o pasos de preparación. | Debe | Necesidad del usuario, actividad 6 | Dado un ingrediente o paso existente, cuando el usuario selecciona Duplicar, entonces se genera una copia editable con identidad independiente. | Aceptar: facilita la captura de información con características similares. |
| RF-17 | Marcar una ficha como completa después de verificar las reglas de completitud. | Debería | Decisión de diseño basada en §3.1.3 y RF-15 | Dado un borrador con datos obligatorios sin completar, cuando el usuario intenta finalizarlo, entonces se muestran los campos requeridos y se conserva el estado de borrador. | Incorporar: permite diferenciar explícitamente los registros en elaboración de los registros completos. |
| RF-18 | Registrar uno o varios períodos de disponibilidad de cada ingrediente. | Debe | 2_Ingredientes!A2, M7:M46; Listas!P2:P22 | Dado un ingrediente, cuando el usuario selecciona Octubre y Noviembre y guarda la información, entonces ambos períodos se recuperan como selecciones independientes. | Incorporar: representa los valores múltiples del instrumento mediante una entidad relacionada. |
| RF-19 | Registrar coordenadas GPS de manera opcional. | Podría | 1_Datos_generales!B8; guía §3.2 | Dada una ficha sin coordenadas GPS, cuando el usuario guarda la información, entonces la ficha se almacena correctamente. Si se introduce una coordenada fuera del rango permitido, el sistema la rechaza. | Modificar: separar la latitud y longitud en campos numéricos y permitir su captura manual. |

## 6. Resumen de requisitos por prioridad

| Prioridad | Cantidad |
|---|---:|
| Debe | 17 |
| Debería | 1 |
| Podría | 1 |
| Total | 19 |

## 7. Análisis de las decisiones de diseño

Las propuestas generadas mediante inteligencia artificial se clasificaron de acuerdo con su correspondencia con las necesidades del proyecto.

| Decisión | Cantidad | Descripción |
|---|---:|---|
| Aceptar | 14 | Requisitos que corresponden directamente a las necesidades funcionales del sistema. |
| Modificar | 3 | Requisitos ajustados para conservar la información y mejorar las validaciones. |
| Incorporar | 2 | Requisitos añadidos o concretados para representar adecuadamente el instrumento original. |
| Total | 19 | Requisitos funcionales establecidos para la PoC. |

Se descartaron las funcionalidades relacionadas con autenticación, roles, auditoría, importación de Excel, carga de fotografías, funcionamiento sin conexión y despliegue en servidores, debido a que se encuentran fuera del alcance establecido en la guía.

## 8. Reglas generales de diseño

Para mantener la correspondencia con el instrumento original se establecieron las siguientes reglas:

- Conservar los campos y opciones definidos en las hojas de captura del Excel.
- Mantener las denominaciones originales de los catálogos.
- Conservar los conceptos culturales de Significado3 y ValorEnerg sin asignarles interpretaciones diferentes a las del instrumento.
- Permitir el almacenamiento de fichas incompletas.
- Diferenciar las validaciones de consistencia de las validaciones de completitud.
- Representar los períodos de disponibilidad mediante registros independientes.
- Representar las asociaciones entre pasos e ingredientes mediante una entidad relacional.
- Conservar la capacidad original de 40 ingredientes y 25 pasos de preparación por ficha.
- Separar las coordenadas GPS en latitud y longitud.
- Conservar el tiempo declarado por el informante de manera independiente del tiempo calculado.
- Generar los indicadores del resumen mediante consultas a la base de datos.
- Utilizar exclusivamente información ficticia durante las pruebas de la PoC.

Los límites de ingredientes y pasos corresponden a la capacidad del instrumento original y no representan restricciones científicas sobre los platos tradicionales.

La definición detallada de los campos obligatorios para finalizar una ficha se establecerá como parte de las reglas de validación del backend. El almacenamiento de borradores no estará condicionado por dichas reglas de completitud.

## 9. Correspondencia con el modelo de datos

| Requisitos funcionales | Entidades o componentes relacionados |
|---|---|
| RF-01, RF-02, RF-03, RF-04 | ficha |
| RF-05 | ficha, ficha_significado |
| RF-06 | ingrediente |
| RF-07 | paso |
| RF-08 | paso_ingrediente |
| RF-09, RF-10 | ficha y entidades relacionadas |
| RF-11 | catalogo, opcion_catalogo |
| RF-12 | Campos de respuesta libre de las entidades correspondientes |
| RF-13 | categoria_parte, ingrediente |
| RF-14 | Vista resumen_ficha |
| RF-15 | Restricciones de PostgreSQL, backend FastAPI y frontend React |
| RF-16 | ingrediente, paso y lógica de negocio |
| RF-17 | Estado de ficha y validaciones de FastAPI |
| RF-18 | ingrediente_periodo |
| RF-19 | Campos latitud y longitud de ficha |

La correspondencia entre los requisitos funcionales y el modelo relacional permite mantener la trazabilidad entre las necesidades identificadas y las estructuras de almacenamiento.

## 10. Correspondencia con la arquitectura tecnológica

La implementación de los requisitos funcionales se distribuye entre los componentes de la arquitectura seleccionada.

| Componente | Responsabilidad |
|---|---|
| React + Vite | Presentación de formularios, navegación, selección de catálogos, operaciones dinámicas y visualización de mensajes. |
| Python + FastAPI | Procesamiento de solicitudes, reglas de negocio, validación de datos y servicios REST. |
| Psycopg 3 | Comunicación con PostgreSQL, consultas parametrizadas y gestión de transacciones. |
| PostgreSQL | Almacenamiento persistente, integridad referencial, catálogos, relaciones y cálculo del resumen. |
| Linux Fedora | Entorno de desarrollo y ejecución del backend y la base de datos. |

El frontend se comunicará con el backend mediante HTTP y JSON, mientras que el backend será responsable de gestionar las operaciones sobre PostgreSQL.

## 11. Funcionalidades fuera del alcance

De acuerdo con la sección 3.3 de la guía del proyecto, se excluyen las siguientes funcionalidades:

- Autenticación de usuarios.
- Administración de usuarios y roles.
- Auditoría de modificaciones.
- Importación automática de archivos Excel.
- Carga y almacenamiento de fotografías.
- Funcionamiento sin conexión a la red.
- Despliegue en servidores de producción.

Estas exclusiones permiten mantener el enfoque de la prueba de concepto en el registro digital de fichas de campo y la evaluación de su facilidad de uso.

## 12. Resultado del levantamiento de requisitos

Como resultado de la actividad de levantamiento de requisitos funcionales se establecieron 19 requisitos, cada uno con su código de identificación, descripción, prioridad, origen, criterio de aceptación y decisión de diseño.

La especificación mantiene correspondencia con las seis hojas del instrumento original, el modelo entidad-relación elaborado mediante Mermaid, los scripts SQL de PostgreSQL y la arquitectura tecnológica seleccionada.

Los requisitos funcionales constituyen la base para la construcción del backend y frontend de la prueba de concepto durante el Hito 2.
