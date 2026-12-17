export const general = [
  ['Datos del registro', [
    ['codigo', 'Código de ficha *'],
    ['fecha_registro', 'Fecha de registro *', 'date'],
    ['comunidad', 'Comunidad *', 'catalogo', 'Comunidad'],
    ['latitud', 'Latitud', 'number', { min: -90, max: 90 }],
    ['longitud', 'Longitud', 'number', { min: -180, max: 180 }],
    ['altitud_m', 'Altitud (m)', 'number'],
  ]],
  ['Consentimiento informado', [
    ['consentimiento', '¿El informante autoriza el registro? *', 'boolean'],
  ]],
  ['Informante', [
    ['informante', 'Nombre del informante *'],
    ['edad', 'Rango de edad', 'catalogo', 'Edad'],
    ['sexo', 'Sexo', 'catalogo', 'Sexo'],
    ['rol', 'Rol en la comunidad', 'catalogo', 'Rol'],
    ['idioma', 'Idioma', 'catalogo', 'Idioma'],
    ['anios_preparando', 'Años preparando el plato', 'number', { min: 0, step: 1 }],
    ['aprendio', 'De quién aprendió', 'catalogo', 'Aprendio'],
    ['relato_aprendizaje', 'Relato de aprendizaje', 'textarea'],
  ]],
  ['Plato tradicional', [
    ['plato', 'Nombre del plato *'],
    ['plato_local', 'Nombre local'],
    ['tipo_plato', 'Tipo de plato', 'catalogo', 'TipoPlato'],
    ['ocasion', 'Ocasión', 'catalogo', 'Ocasion'],
    ['frecuencia', 'Frecuencia', 'catalogo', 'Frecuencia'],
    ['tiempo_declarado_h', 'Tiempo declarado (h)', 'number', { min: 0 }],
    ['motivo_desuso', 'Motivo de desuso o cambio', 'textarea'],
  ]],
  ['Consumo y servicio', [
    ['quien_prepara', 'Quién prepara', 'catalogo', 'QuienPrepara'],
    ['como_come', 'Cómo se come', 'catalogo', 'ComoCome'],
    ['como_sirve', 'Cómo se sirve', 'catalogo', 'ComoSirve'],
    ['orden_servicio', 'Orden de servicio', 'catalogo', 'OrdenServicio'],
    ['comida_dia', 'Comida del día', 'catalogo', 'ComidaDia'],
  ]],
]

export const ingrediente = [
  ['nombre', 'Nombre del ingrediente *'],
  ['nombre_local', 'Nombre local'],
  ['nombre_cientifico', 'Nombre científico'],
  ['categoria', 'Categoría', 'catalogo', 'Categoria'],
  ['parte', 'Parte utilizada', 'catalogo', 'partes'],
  ['valor_energetico', 'Valor energético cultural', 'catalogo', 'ValorEnerg'],
  ['cantidad', 'Cantidad'],
  ['unidad', 'Unidad', 'catalogo', 'Unidad'],
  ['procesamiento', 'Procesamiento previo', 'catalogo', 'PrevProc'],
  ['indispensable', '¿Es indispensable?', 'catalogo', 'SiNo'],
  ['obtencion', 'Forma de obtención', 'catalogo', 'Obtencion'],
  ['disponibilidad', 'Disponibilidad actual', 'catalogo', 'Disponib'],
]

export const paso = [
  ['descripcion', 'Descripción del paso *', 'textarea'],
  ['tecnica', 'Técnica', 'catalogo', 'Tecnica'],
  ['tecnica_local', 'Técnica local', 'catalogo', 'TecnicaLocal'],
  ['utensilio', 'Utensilio', 'catalogo', 'Utensilio'],
  ['equipo', 'Equipo o fogón', 'catalogo', 'Equipo'],
  ['tiempo_min', 'Duración (min)', 'number', { min: 0 }],
  ['responsable', 'Responsable', 'catalogo', 'Responsable'],
  ['gesto_ritual', 'Gesto ritual', 'textarea'],
  ['evidencia', 'Evidencia o referencia', 'textarea'],
]
