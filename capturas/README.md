# Evidencias del Hito 2

Las capturas se tomaron en Brave con la PoC ejecutándose en Fedora y conectada a PostgreSQL. Las fichas y las coordenadas de demostración son ficticias.

| Captura | Qué muestra |
|---|---|
| [01 · Listado](01-listado.png) | Fichas de prueba con su código, plato, comunidad y estado. |
| [02 · Búsqueda](02-busqueda.png) | Listado filtrado por el nombre del plato. |
| [03 · Registro, consentimiento y GPS](03-registro-consentimiento-y-gps.png) | Coordenadas capturadas con una posición emulada y consentimiento pendiente. |
| [04 · Borrador guardado](04-borrador-guardado.png) | Confirmación de guardado de Tortillas de maíz. |
| [05 · Borrador recuperado](05-borrador-recuperado.png) | La ficha vuelve a mostrar las coordenadas guardadas. |
| [06 · Búsqueda en catálogo](06-busqueda-en-catalogo.png) | El desplegable filtra sus opciones en el mismo campo. |
| [07 · Partes por categoría](07-partes-por-categoria.png) | Partes disponibles para la categoría Tubérculo / raíz. |
| [08 · Períodos seleccionados](08-periodos-seleccionados.png) | Selección de varios períodos de disponibilidad. |
| [09 · Paso con ingredientes](09-paso-con-ingredientes.png) | Papa y queso fresco asociados al mismo paso. |
| [10 · Ficha completa y resumen](10-ficha-completa-y-resumen.png) | Totales, disponibilidad y tiempos calculados para el locro de papa. |
| [11 · Validación al finalizar](11-validacion-al-finalizar.png) | La interfaz señala el consentimiento requerido junto al campo. |
| [12 · Permiso de ubicación denegado](12-permiso-de-ubicacion-denegado.png) | Mensaje de error y coordenadas manuales disponibles. |
| [13 · Ingreso manual en red local](13-ingreso-manual-en-red-local.png) | Vista móvil emulada por HTTP desde una IP local con ingreso manual. |
| [14 · API en Swagger](14-api-swagger.png) | Documentación OpenAPI servida por FastAPI. |
| [15 · Respuesta «Otro»](15-respuesta-otro.png) | Campo de detalle habilitado para una opción original «Otro». |
| [16 · Ingrediente nuevo](16-ingrediente-nuevo.png) | Registro agregado al formulario. |
| [17 · Ingrediente duplicado](17-ingrediente-duplicado.png) | Dos registros con los datos del ingrediente duplicado. |
| [18 · Ingrediente eliminado](18-ingrediente-eliminado.png) | El contador baja y queda una sola copia del ingrediente. |
| [19 · Paso duplicado](19-paso-duplicado.png) | Copia del paso con sus ingredientes asociados. |
| [20 · Ubicación no disponible](20-ubicacion-no-disponible.png) | Mensaje al simular que el navegador no determina la ubicación. |
| [21 · Tiempo de espera agotado](21-ubicacion-tiempo-agotado.png) | Mensaje al simular que el navegador supera el tiempo de espera. |
| [22 · Resumen en la API](22-resumen-respuesta-api.png) | Respuesta JSON del endpoint que consulta `resumen_ficha`. |

## Evidencias adicionales de la issue #16

Estas capturas se tomaron en loopback con Vite 7.3.8 en una copia temporal.

| Captura | Qué muestra |
|---|---|
| [23 · Tres ingredientes recuperados](23-rf10-tres-ingredientes-recuperados.png) | RF-10. Borrador reabierto desde una segunda sesión con sus tres ingredientes. |
| [24 · Octubre y noviembre](24-rf18-octubre-y-noviembre.png) | RF-18. Los dos períodos reaparecen como selecciones independientes. |
| [25 · Partes de una categoría animal](25-rf13-partes-categoria-animal.png) | RF-13. Opciones de parte para Ave de corral. |
| [26 · Paso editado y guardado](26-rf07-paso-editado-y-guardado.png) | RF-07. El borrador conserva un único paso después de editar y eliminar. |
| [27 · Latitud fuera de rango](27-rf15-rf19-latitud-fuera-de-rango.png) | RF-15 y RF-19. La aplicación señala junto al campo que el valor supera el límite. |

[Verificación de PostgreSQL y del conjunto de capturas](verificacion.txt).

Consulta la [matriz RF-01 a RF-19](../docs/05_pruebas_funcionales.md).
