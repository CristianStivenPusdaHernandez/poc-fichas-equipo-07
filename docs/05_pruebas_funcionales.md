# Pruebas funcionales de la PoC del Hito 2

## Objetivo

Verificar los requisitos RF-01 a RF-19 y los criterios de la [issue #16](https://github.com/CristianStivenPusdaHernandez/poc-fichas-equipo-07/issues/16). La prueba abarca la comunicación React–FastAPI, la persistencia en PostgreSQL y la creación, edición y finalización de fichas ficticias. Los criterios detallados están en [02_requisitos.md](02_requisitos.md).

## Entorno y dependencias

| Componente | Entorno de prueba |
|---|---|
| Sistema y navegador | Fedora 44 y Brave 159.1.101.63, automatizado con Playwright |
| Aplicación web | React 19.2.4, Node.js 24.24.0, npm 11.21.3 y Vite 7.3.8 en una copia temporal del frontend |
| API | Python 3.14.10, FastAPI 0.135.1, Uvicorn 0.41.0 y Psycopg 3.3.3 |
| Base de datos | PostgreSQL 18.6, clúster local existente y conexión por socket Unix |
| Acceso | Vite en `127.0.0.1:5173` y FastAPI en `127.0.0.1:8000`. Ambas pruebas se realizaron en loopback. |

La auditoría de npm previa al arranque detectó avisos para Vite 7.3.1, entre ellos [GHSA-p4f5-76q4-ffq7](https://github.com/advisories/GHSA-p4f5-76q4-ffq7), cuya versión corregida en la rama 7 es 7.3.8. La auditoría de la copia temporal con Vite 7.3.8 no reportó avisos directos de Vite. Sí reportó un aviso bajo en esbuild, [GHSA-g7r4-m6w7-qqqr](https://github.com/advisories/GHSA-g7r4-m6w7-qqqr), relativo al servidor de desarrollo de esbuild en Windows. Son resultados de seguridad de dependencias y se registran aparte de la matriz funcional.

La actualización definitiva de las dependencias queda pendiente en la [issue #15](https://github.com/CristianStivenPusdaHernandez/poc-fichas-equipo-07/issues/15). El manifiesto y el archivo de bloqueo del repositorio conservaron sus versiones. La compilación documentada corresponde a la copia temporal auditada.

## Integración y persistencia

React envió las solicitudes al proxy de Vite y FastAPI respondió mediante HTTP y JSON. Se comprobó el estado de la API, la lectura de catálogos y la escritura de fichas desde el navegador. Otra sesión de navegador recuperó un borrador con tres ingredientes. Se cotejaron con SQL los conteos de referencia, las fichas guardadas y los totales de `resumen_ficha`.

Se revisaron las 22 capturas originales. Se añadieron cinco PNG para documentar casos que las capturas anteriores no mostraban de forma directa. El [índice de capturas](../capturas/README.md) identifica cada evidencia y la [verificación técnica](../capturas/verificacion.txt) registra las consultas y los resultados de la ejecución.

## Matriz de pruebas

| RF | Prueba y resultado esperado | Resultado obtenido | Estado | Evidencia |
|---|---|---|---|---|
| RF-01 | Crear y guardar desde el listado. La ficha debe tener un ID único y poder consultarse. | React recibió HTTP 201 e ID. Repetir el código devolvió HTTP 409. | Aprobada | [Guardado](../capturas/04-borrador-guardado.png), [verificación](../capturas/verificacion.txt) |
| RF-02 | Abrir el listado con dos fichas almacenadas. Ambas deben aparecer. | Las dos fichas de la prueba aparecieron simultáneamente en React. | Aprobada | [Listado](../capturas/01-listado.png), [verificación](../capturas/verificacion.txt) |
| RF-03 | Consultar los datos generales, ingredientes y pasos de una ficha. | Otra sesión abrió las tres secciones. Se comprobó el informante, las filas de ingredientes y las asociaciones del paso. | Aprobada | [Datos](../capturas/05-borrador-recuperado.png), [ingredientes](../capturas/23-rf10-tres-ingredientes-recuperados.png), [paso](../capturas/09-paso-con-ingredientes.png) |
| RF-04 | Editar y guardar una ficha existente. Se debe conservar su identidad. | El PUT desde React devolvió HTTP 200. La búsqueda por código conservó el mismo ID y un único registro. | Aprobada | [Verificación](../capturas/verificacion.txt) |
| RF-05 | Guardar y reabrir los datos generales y los significados. | Se compararon los valores de todos los controles generales y los tres significados con la respuesta posterior de la API. En el navegador se verificaron el informante y el rol. | Aprobada | [Datos y rol](../capturas/15-respuesta-otro.png), [verificación](../capturas/verificacion.txt) |
| RF-06 | Agregar, editar y eliminar ingredientes. Tras guardar solo debe quedar el ingrediente actualizado. | Se agregó un ingrediente y, en un escenario de dos registros, se editó uno y se eliminó el otro. La API devolvió solo «Papa ficticia editada». | Aprobada | [Alta](../capturas/16-ingrediente-nuevo.png), [eliminación](../capturas/18-ingrediente-eliminado.png), [verificación](../capturas/verificacion.txt) |
| RF-07 | Agregar, editar y eliminar pasos. Tras guardar solo debe quedar el paso actualizado. | Se registraron dos pasos, se editó el primero desde React y se eliminó el segundo. La API devolvió solo «Cocer papa editada». | Aprobada | [Paso guardado](../capturas/26-rf07-paso-editado-y-guardado.png) |
| RF-08 | Asociar dos ingredientes al mismo paso y volver a consultarlo. | La API devolvió dos asociaciones y ambas casillas aparecieron marcadas en la segunda sesión. | Aprobada | [Asociación](../capturas/09-paso-con-ingredientes.png), [SQL](../capturas/verificacion.txt) |
| RF-09 | Guardar datos parciales en estado BORRADOR. | El navegador guardó código y plato con los demás datos incompletos. | Aprobada | [Confirmación de guardado](../capturas/04-borrador-guardado.png), [verificación](../capturas/verificacion.txt) |
| RF-10 | Retomar un borrador con tres ingredientes desde una sesión nueva. | La segunda sesión mostró las tres filas de la ficha ficticia. | Aprobada | [Tres ingredientes recuperados](../capturas/23-rf10-tres-ingredientes-recuperados.png) |
| RF-11 | Obtener las opciones de PostgreSQL y mostrarlas en los selectores. | La API retornó 33 catálogos y 371 opciones. El selector filtró «Tubérculo / raíz» y permitió elegirlo con Enter. Los conteos coincidieron con SQL. | Aprobada | [Selector](../capturas/06-busqueda-en-catalogo.png), [SQL](../capturas/verificacion.txt) |
| RF-12 | Elegir «Otro», guardar el detalle y reabrir la ficha. | El rol «Otro» y «Rol ficticio para integración» se recuperaron en otra sesión. | Aprobada | [Detalle de Otro](../capturas/15-respuesta-otro.png), [verificación](../capturas/verificacion.txt) |
| RF-13 | Filtrar partes vegetales y animales y rechazar cruces incompatibles. | La API devolvió 16 partes vegetales y 38 animales. El desplegable animal coincidió con la API. Una parte animal en la categoría vegetal devolvió HTTP 422. | Aprobada | [Vegetal](../capturas/07-partes-por-categoria.png), [animal](../capturas/25-rf13-partes-categoria-animal.png), [verificación](../capturas/verificacion.txt) |
| RF-14 | Agregar un ingrediente y comprobar el recálculo del resumen. | El total pasó de uno a dos. La vista devolvió un ingrediente indispensable, un paso, 30 minutos calculados y 0,75 horas declaradas. React mostró 30 min. | Aprobada | [Resumen](../capturas/10-ficha-completa-y-resumen.png), [verificación](../capturas/verificacion.txt) |
| RF-15 | Enviar un dato inválido y mostrar un mensaje junto al campo. | La latitud 91 provocó HTTP 422. El campo Latitud se marcó como inválido y mostró el mensaje de límite. | Aprobada | [Validación de latitud](../capturas/27-rf15-rf19-latitud-fuera-de-rango.png), [verificación](../capturas/verificacion.txt) |
| RF-16 | Duplicar un ingrediente y un paso, y editar las copias por separado. | Los contadores aumentaron, las copias se editaron de forma independiente y los originales conservaron su contenido tras eliminar las copias. | Aprobada | [Ingrediente](../capturas/17-ingrediente-duplicado.png), [paso](../capturas/19-paso-duplicado.png), [verificación](../capturas/verificacion.txt) |
| RF-17 | Impedir la finalización incompleta y completar una ficha válida. | La ficha incompleta conservó BORRADOR con mensajes de campos requeridos. La ficha válida pasó a COMPLETA. | Aprobada | [Error de completitud](../capturas/11-validacion-al-finalizar.png), [resumen completo](../capturas/10-ficha-completa-y-resumen.png), [verificación](../capturas/verificacion.txt) |
| RF-18 | Guardar octubre y noviembre como períodos independientes del mismo ingrediente. | La API recuperó ambos identificadores y React mostró las dos selecciones. | Aprobada | [Octubre y noviembre](../capturas/24-rf18-octubre-y-noviembre.png) |
| RF-19 | Guardar sin GPS y rechazar valores fuera del rango. | Se guardó un borrador con las dos coordenadas nulas. La API rechazó la latitud 91 y un par incompleto. | Aprobada | [Borrador](../capturas/04-borrador-guardado.png), [latitud fuera de rango](../capturas/27-rf15-rf19-latitud-fuera-de-rango.png), [verificación](../capturas/verificacion.txt) |

## Resumen y conclusiones

Los 19 requisitos funcionales se verificaron satisfactoriamente. No quedaron pruebas funcionales fallidas ni pendientes. La escritura y la nueva lectura se comprobaron contra PostgreSQL real y la compilación del frontend finalizó con Vite 7.3.8. La actualización definitiva de las dependencias es el pendiente de seguridad de la issue #15.
