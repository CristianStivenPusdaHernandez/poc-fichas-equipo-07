# Bitácora de inteligencia artificial

**Equipo:** 07  
**Asignatura:** Desarrollo de Software Empresarial  
**Universidad:** Universidad Técnica del Norte  
**Proyecto:** EMPOWER2LIV@UTN  
**Subproyecto 6:** Saberes Ancestrales  
**Etapa:** Hito 1 - Análisis y diseño

## 1. Objetivo

Documentar el uso de herramientas de inteligencia artificial como apoyo durante el análisis, levantamiento de requisitos, diseño de la base de datos, selección de tecnologías y organización del proyecto, registrando las consultas realizadas, las respuestas obtenidas y las correcciones aplicadas.

La inteligencia artificial se utilizó como herramienta de apoyo técnico, considerando el criterio de los integrantes del equipo y las especificaciones establecidas en la guía del proyecto y las indicaciones del docente.

## 2. Registro de interacciones

| N.º | Fase | Herramienta | Qué se pidió | Qué entregó | Qué se corrigió o rechazó y por qué | Responsable |
|---|---|---|---|---|---|---|
| 1 | Planificación | ChatGPT | Analizar el contexto y las instrucciones del proyecto. | Identificación del alcance, objetivos, actividades y entregables. | Se delimitó el trabajo al Hito 1, evitando incorporar actividades de implementación correspondientes a otros hitos. | Pablo Ramírez |
| 2 | Análisis | ChatGPT | Revisar la guía del proyecto, la ficha Excel y el esquema presentado en clase. | Identificación de componentes, flujo de información y actividades de análisis. | Se estableció que el Excel constituye la fuente del diseño y no un mecanismo de importación de datos de la aplicación. | Pablo Ramírez |
| 3 | Planificación | ChatGPT | Comparar la guía actualizada del profesor con la versión anterior. | Identificación de cambios en actividades, tecnologías, revisiones de Pull Requests y pruebas. | Se mantuvo el uso de pruebas automatizadas debido a su presencia en los criterios de evaluación. | Pablo Ramírez |
| 4 | Gestión del proyecto | ChatGPT | Definir la configuración inicial del repositorio en GitHub. | Propuesta de nombre, descripción, colaboradores y configuración del repositorio. | Se adaptó la configuración al equipo 07 y se seleccionó GitHub como plataforma de trabajo colaborativo. | Pablo Ramírez |
| 5 | Control de versiones | ChatGPT | Organizar las ramas y los milestones del proyecto. | Estrategia de ramas main, develop y feature, junto con tres milestones. | Se estableció develop como rama de integración y origen de las ramas de trabajo. | Pablo Ramírez |
| 6 | Gestión de actividades | ChatGPT | Organizar los issues y distribuir las responsabilidades del Hito 1. | Propuesta de actividades, responsables, criterios de aceptación y ramas asociadas. | Se priorizaron los entregables del Hito 1 frente a actividades administrativas adicionales. | Pablo Ramírez |
| 7 | Análisis y diseño | ChatGPT | Elaborar una primera versión de los requisitos, modelo de datos y scripts SQL. | Documentación inicial, modelo Mermaid y scripts de ejemplo. | Se identificó que el diseño inicial no representaba todos los campos ni los catálogos originales del Excel. | Cristian Pusdá |
| 8 | Revisión técnica | ChatGPT | Analizar el paquete inicial de entregables del Hito 1. | Diagnóstico de la cobertura de campos, requisitos y catálogos. | Se rechazó el uso de catálogos de ejemplo y se solicitó incorporar la información del instrumento original. | Pablo Ramírez |
| 9 | Modelado de datos | ChatGPT | Corregir el modelo entidad-relación utilizando Mermaid y generar los scripts SQL correspondientes. | Modelo de nueve entidades, diccionario de datos, esquema SQL, catálogos y script de comprobación. | Se incorporaron relaciones para períodos múltiples, asociaciones entre pasos e ingredientes y compatibilidad entre categorías y partes utilizadas. | Pablo Ramírez |
| 10 | Revisión de entregables | ChatGPT | Verificar los archivos correspondientes al Hito 1. | Revisión de la estructura documental y correspondencia entre el modelo Mermaid y el esquema SQL. | Se identificaron nombres de archivos duplicados por descargas y se estableció una estructura uniforme para el repositorio. | Pablo Ramírez |
| 11 | Documentación | ChatGPT | Mejorar la redacción y organización del README.md. | Documentación estructurada del objetivo, alcance, tecnologías, arquitectura, modelo de datos y entregables. | Se eliminaron anotaciones innecesarias del proceso de elaboración y se organizó el contenido con un enfoque académico y técnico. | Pablo Ramírez |
| 12 | Documentación | ChatGPT | Revisar y ampliar la bitácora de inteligencia artificial. | Registro organizado de las interacciones realizadas durante el Hito 1. | Se incorporaron consultas realizadas durante la organización, análisis y revisión del proyecto, evitando registrar interacciones o resultados ficticios. | Pablo Ramírez |
| 13 | Diseño de interfaz | ChatGPT | Mejorar la documentación del diseño de interfaz y experiencia de usuario. | Prototipos de baja fidelidad, flujo de navegación en Mermaid y criterios de usabilidad. | Se estableció una correspondencia entre los componentes de la interfaz, los requisitos funcionales y las entidades del modelo de datos. | Pablo Ramírez |
| 14 | Selección tecnológica | ChatGPT | Adaptar la arquitectura a las indicaciones del docente sobre React, PostgreSQL y Linux, y evaluar alternativas para el backend. | Comparación entre Python con FastAPI, Java con Jakarta EE y Node.js con Express. | Se sustituyó la propuesta de frontend basada exclusivamente en HTML, CSS y JavaScript por React. Se seleccionó Python con FastAPI para el backend y se incorporó Vite como herramienta de desarrollo. | Pablo Ramírez |
| 15 | Diseño de arquitectura | ChatGPT | Actualizar el README.md con la selección tecnológica definitiva. | Arquitectura cliente-servidor documentada en Mermaid, con React, Python, FastAPI, Psycopg 3 y PostgreSQL. | Se incorporó Linux Fedora como entorno de ejecución del backend y la base de datos, considerando la compatibilidad con AlmaLinux. Se diferenció el análisis del Excel del funcionamiento de la aplicación. | Pablo Ramírez |
| 16 | Gestión de actividades | ChatGPT | Organizar las tareas del Hito 1 y configurar el issue de normalización y diseño de la base de datos. | Descripción del issue, criterios de aceptación y flujo de ramas. | Se agruparon la normalización, el diagrama, el diccionario y los dos scripts SQL en el issue #2, con la rama `feature/03-modelo-datos` creada desde `develop`. | Cristian Pusdá |
| 17 | Revisión colaborativa | ChatGPT | Revisar los cambios del Pull Request #6 de configuración inicial. | Lista de comprobación y evaluación de `.gitignore`, `.env.example` y `BITACORA_IA.md`. | Se revisaron los tres archivos antes de integrar los cambios; se distinguió la revisión humana de la revisión automática de Copilot y se recomendó confirmar el acceso del docente. | Cristian Pusdá |
| 18 | Revisión técnica | ChatGPT | Revisar los avances y el paquete de entregables preparado por Pablo, con énfasis en el modelo y los scripts. | Evaluación de los entregables, identificación de pendientes y propuesta de validación independiente. | Se decidió reutilizar el modelo existente, sin duplicar el trabajo, y comprobar su funcionamiento mediante una base de datos nueva. | Cristian Pusdá |
| 19 | Validación de base de datos | ChatGPT | Orientar la ejecución de los scripts y la comprobación del esquema en PostgreSQL. | Comandos de conexión, creación de una base de prueba y ejecución de los archivos SQL. | Se verificó la creación de nueve tablas y la vista `resumen_ficha`, y se cargaron los catálogos. La primera comprobación auxiliar detectó una discrepancia en el conteo de ingredientes indispensables. | Cristian Pusdá |
| 20 | Corrección y validación | ChatGPT | Diagnosticar el error del resumen y orientar una nueva ejecución de los scripts. | Hipótesis de una incompatibilidad de codificación de caracteres y procedimiento de ejecución con UTF-8. | Se creó una nueva base de prueba y se configuró `\encoding UTF8` antes de ejecutar el esquema y los catálogos. La comprobación auxiliar finalizó con el mensaje `NOTICE: OK` y `ROLLBACK`, sin modificar el modelo ni los scripts de creación y carga. | Cristian Pusdá |
| 21 | Documentación | ChatGPT | Ajustar los entregables a los dos scripts SQL solicitados por el docente y corregir `03_modelo_datos.md`. | Documento actualizado con la normalización, el diagrama, el diccionario, la trazabilidad y los resultados de validación. | Se decidió conservar únicamente `01_esquema.sql` y `02_catalogos.sql` como entregables. Las comprobaciones auxiliares realizadas se documentan como evidencia, sin presentar un tercer script como parte de la entrega. | Cristian Pusdá |
| 22 | Modelado de datos | ChatGPT | Orientar la visualización del diagrama entidad-relación en Mermaid y revisar la imagen generada. | Instrucciones de visualización y revisión de las entidades y sus relaciones. | Se comprobó visualmente que el diagrama renderiza las nueve entidades, sus atributos, claves y relaciones. Se conservó el diseño existente y su fuente editable `modelo_er.mmd`. | Cristian Pusdá |

## 3. Errores y limitaciones identificados

Durante el uso de inteligencia artificial se identificaron situaciones que requirieron correcciones para garantizar la correspondencia entre los entregables, las indicaciones del docente y los objetivos del proyecto.

| Código | Error o limitación identificada | Acción correctiva | Resultado |
|---|---|---|---|
| IA-01 | El modelo inicial no contemplaba todos los campos del instrumento original. | Solicitar la revisión del Excel y reconstruir el modelo de datos. | Modelo relacional con mayor cobertura y trazabilidad de los campos originales. |
| IA-02 | Los scripts iniciales utilizaban catálogos con datos de ejemplo. | Sustituir los datos de ejemplo por las opciones de la hoja Listas del Excel. | Script de carga con 33 catálogos y 371 opciones. |
| IA-03 | El diseño inicial no representaba adecuadamente los períodos múltiples de disponibilidad. | Incorporar la entidad ingrediente_periodo. | Representación independiente de los períodos de disponibilidad de cada ingrediente. |
| IA-04 | La propuesta inicial de organización incluía actividades administrativas adicionales que podían retrasar la preparación de los entregables. | Priorizar las actividades obligatorias del Hito 1. | Organización del trabajo orientada al análisis, requisitos y diseño de datos. |
| IA-05 | La documentación contenía anotaciones repetitivas relacionadas con su proceso de elaboración. | Reestructurar y mejorar la redacción de los documentos Markdown. | Documentación académica más clara, organizada y consistente. |
| IA-06 | La selección tecnológica inicial contemplaba un frontend basado exclusivamente en HTML, CSS y JavaScript, sin considerar la indicación del docente de utilizar React. | Actualizar la selección tecnológica y el diagrama de arquitectura, incorporando React y Vite, y conservando Python, FastAPI y PostgreSQL. | Arquitectura alineada con las indicaciones del docente y con separación de responsabilidades entre frontend, backend y base de datos. |
| IA-07 | Las instrucciones iniciales de ejecución no establecían UTF-8 antes de crear el esquema; la primera comprobación del resumen devolvió cero ingredientes indispensables en lugar de uno. | Repetir la ejecución en una base nueva configurando `\encoding UTF8` desde el inicio. | La comprobación auxiliar terminó satisfactoriamente. Se incorporó la indicación de codificación a la documentación sin alterar los dos scripts entregables. |

## 4. Aportes de la inteligencia artificial

El uso de inteligencia artificial contribuyó a las siguientes actividades:

- Interpretación de las instrucciones del proyecto.
- Identificación de hallazgos en la ficha Excel.
- Levantamiento y estructuración de requisitos funcionales.
- Normalización de la base de datos hasta la tercera forma normal (3FN).
- Elaboración del modelo entidad-relación mediante Mermaid.
- Elaboración del diccionario de datos.
- Generación de scripts SQL para PostgreSQL.
- Elaboración de comprobaciones de integridad del modelo.
- Comparación y selección de tecnologías de desarrollo.
- Diseño de la arquitectura de componentes.
- Diseño de prototipos de interfaz y experiencia de usuario.
- Organización del repositorio y del flujo de trabajo colaborativo.
- Elaboración y mejora de la documentación técnica.

## 5. Criterio técnico aplicado en la selección de tecnologías

La inteligencia artificial proporcionó diferentes alternativas para la construcción de la prueba de concepto. Estas alternativas fueron consideradas de acuerdo con las características del proyecto, las indicaciones del docente y la facilidad de implementación.

La selección tecnológica quedó establecida de la siguiente manera:

| Componente | Tecnología seleccionada |
|---|---|
| Sistema operativo | Linux Fedora |
| Base de datos | PostgreSQL |
| Backend | Python + FastAPI |
| Acceso a datos | Psycopg 3 |
| Frontend | React + Vite |
| Lenguaje frontend | JavaScript |
| Estilos | CSS |
| Comunicación | API REST mediante HTTP y JSON |
| Modelado de datos | Mermaid |
| Control de versiones | Git y GitHub |

Se descartó la propuesta de utilizar exclusivamente HTML, CSS y JavaScript para la construcción del frontend, incorporando React conforme a las indicaciones del docente.

La elección de Python con FastAPI permite mantener una estructura modular en el backend, facilitar la implementación de servicios REST y establecer una comunicación directa con PostgreSQL mediante Psycopg 3.

Las modificaciones tecnológicas no alteran el modelo relacional, debido a la separación de responsabilidades entre las capas de presentación, lógica de negocio y persistencia de datos.

## 6. Uso responsable y ético

La inteligencia artificial se empleó como una herramienta complementaria para facilitar las actividades de análisis y diseño, sin sustituir el criterio técnico de los integrantes del equipo.

Las decisiones de diseño se fundamentan en las especificaciones del proyecto y en la estructura del instrumento original, evitando modificar arbitrariamente los conceptos relacionados con los saberes ancestrales.

Para proteger la información de las comunidades, se establecieron los siguientes principios:

- Utilizar exclusivamente datos ficticios para los casos de prueba.
- No proporcionar información personal real de los informantes a herramientas de inteligencia artificial.
- No compartir relatos, coordenadas geográficas ni información sensible de las comunidades.
- No publicar credenciales de acceso a los sistemas.
- Respetar la identidad cultural y la propiedad comunitaria de los saberes ancestrales.
- Revisar críticamente las respuestas generadas por inteligencia artificial.
- Contrastar las propuestas técnicas con las instrucciones del docente y el instrumento original.

## 7. Resultados del uso de inteligencia artificial en el Hito 1

Durante la etapa de análisis y diseño se documentaron 22 interacciones con inteligencia artificial y siete errores o limitaciones que motivaron acciones correctivas. El registro incluye las contribuciones de Pablo Ramírez y Cristian Pusdá.

El uso de esta herramienta permitió apoyar la elaboración de los requisitos funcionales, mejorar la cobertura del modelo de datos, estructurar los catálogos originales del Excel, diseñar la arquitectura de componentes y organizar la documentación técnica del proyecto.

Las correcciones realizadas permitieron ajustar las propuestas generadas por inteligencia artificial a las necesidades de la prueba de concepto y a las indicaciones del docente.

La validación del modelo incluyó la ejecución del esquema y los catálogos en una base nueva, la corrección del procedimiento de codificación y la visualización del diagrama Mermaid. Los dos scripts SQL entregables son `01_esquema.sql` y `02_catalogos.sql`.

La inteligencia artificial constituye un recurso de apoyo para el desarrollo de la prueba de concepto, mientras que la responsabilidad sobre las decisiones técnicas y los entregables corresponde al equipo 07.

## 8. Construcción y validación del Hito 2

El 17 de diciembre de 2026, Codex apoyó la implementación de las actividades 5 y 6 en la rama `feature/hito2-poc`.

| Intervención | Trabajo realizado | Dificultad y corrección |
|---|---|---|
| Configuración del entorno | Se detectaron Python 3.14.10, Node.js 24.24.0, npm 11.21.3 y PostgreSQL 18.6 en Fedora 44. Se instalaron las dependencias de Python en `.venv` y las de JavaScript en `frontend`. | El entorno inicial restringía DNS y la creación de sockets. Tras el cambio de permisos se preparó el clúster de la PoC en `.pg-local` con autenticación por usuario de Linux. Se cargaron los dos scripts en una base nueva y se verificaron los conteos 33, 371 y 632. |
| API REST y persistencia | Se contrastaron columnas, claves y validaciones del esquema con los modelos de entrada. Se implementaron transacciones, consultas parametrizadas, lectura de catálogos, validaciones de borrador y finalización, y consulta de `resumen_ficha`. | Se alinearon las validaciones de catálogo con los disparadores SQL. La API acepta texto libre sin un identificador de opción y exige el detalle de «Otro» al finalizar. |
| Interfaz React | Se implementaron el listado y las cuatro etapas, con edición de registros relacionados, búsqueda en catálogos, partes dependientes, mensajes de validación y aviso de salida. | La primera comprobación de navegador no encontró un selector por su etiqueta implícita. Se verificó su nombre accesible, se ajustó la comprobación para localizarlo por rol y se asociaron explícitamente etiquetas y mensajes de error con los controles. |
| Demostración y verificación | Se creó y recuperó el borrador ficticio `PRUEBA-07-001`, se comprobó el rechazo de datos incompatibles y de la finalización incompleta, se editó y finalizó la ficha, y se consultaron sus relaciones y su resumen mediante HTTP y SQL. | La consulta directa a PostgreSQL confirmó dos ingredientes, un indispensable, dos pasos, tres períodos, dos ingredientes en el segundo paso y 40 minutos calculados. En navegador se verificaron búsqueda, navegación, filtrado, duplicación, eliminación, aviso de cambios y diseño móvil. Vite compiló correctamente. |

### Corrección de selectores y respuestas personalizadas

A petición del usuario, Codex retiró las opciones agregadas por la interfaz y restringió el texto personalizado a las opciones originales «Otro» y «Otro (escriba cuál)». Se aplicó la misma regla en la API. Se actualizó la ficha ficticia para usar una comunidad del catálogo vigente. Las pruebas cubrieron respuestas sin opción, con una opción distinta de «Otro», con una opción de un catálogo incorrecto y con un período «Otro» válido.

### Consentimiento informado y fichas de prueba

Codex reubicó el consentimiento entre los datos del registro y los del informante. El formulario presenta Sí, No y Pendiente. Una ficha nueva inicia en Pendiente, que corresponde al valor nulo del campo existente.

Se crearon tres fichas ficticias mediante la API. PRUEBA-07-002 quedó completa con Sí. PRUEBA-07-003 y PRUEBA-07-004 conservaron su estado de borrador al intentar finalizarlas con No y Pendiente, respectivamente. Las pruebas comprobaron creación, recuperación, edición, períodos, ingredientes asociados, catálogo de partes y resumen. La consulta SQL confirmó dos ingredientes, dos pasos y 45 minutos en cada ficha. En navegador se verificaron búsqueda, apertura, mensajes junto al campo, guardado y recuperación de No y Pendiente, y el ancho de la interfaz móvil. La compilación de Vite finalizó correctamente.

### Captura de ubicación en Datos del registro

Codex incorporó el botón «Obtener ubicación actual» con la API `navigator.geolocation`. El navegador solicita permiso al pulsarlo. En contextos seguros, la captura completa latitud y longitud, que siguen siendo editables y opcionales. Por HTTP desde una IP local, la interfaz presenta los campos manuales.

Se verificó en Brave con una posición ficticia emulada la captura en `127.0.0.1`, la edición, el guardado y la recuperación de las coordenadas. Se simularon los errores de permiso denegado, ubicación no disponible y tiempo de espera agotado en `localhost`. Se comprobó el ingreso manual y la ausencia del botón desde la IP local por HTTP con un perfil móvil emulado. La API rechazó coordenadas fuera de rango y un par incompleto. Se restauraron las coordenadas vacías de la ficha usada para la prueba y la compilación de Vite pasó. El esquema de PostgreSQL permaneció intacto.
