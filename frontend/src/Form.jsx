import { useEffect, useId, useRef, useState } from 'react'
import { api } from './api'
import BuscadorCatalogo from './BuscadorCatalogo'
import { general, ingrediente, paso } from './fields'

const esOtro = value => value === 'Otro' || value === 'Otro (escriba cuál)'

function Mensaje({ text, id }) {
  return text && <small id={id} className="error-text" role="alert">{text}</small>
}

function Campo({ name, label, type = 'text', props, row, update, error }) {
  const id = useId()
  const value = row[name] ?? ''
  const common = {
    'aria-invalid': Boolean(error),
    'aria-describedby': error ? id : undefined,
    value,
    onChange: event => update({ [name]: event.target.value || null }),
  }
  return <label className={'field' + (type === 'textarea' ? ' wide' : '')}>
    <span>{label}</span>
    {type === 'textarea' ? <textarea {...common} rows="3" />
      : type === 'boolean' ? <select {...common} value={String(value)} onChange={event =>
        update({ [name]: event.target.value === '' ? null : event.target.value === 'true' })}>
        <option value="true">Sí</option><option value="false">No</option><option value="">Pendiente</option>
      </select> : <input type={type} step={type === 'number' ? 'any' : undefined} {...props} {...common} />}
    <Mensaje text={error} id={id} />
  </label>
}

function Catalogo({ name, label, row, update, options = [], errors, prefix, onSelect }) {
  const controlId = useId()
  const id = row[name + '_id']
  const other = row[name + '_otro']
  const selected = options.find(option => option.id === id)
  const legacy = other && !esOtro(selected?.valor)
  const error = errors[prefix + name + '_id'] || (legacy ? errors[prefix + name + '_otro'] : '')
  function select(choice) {
    const next = { [name + '_id']: choice, [name + '_otro']: null }
    if (onSelect) onSelect(next)
    else update(next)
  }
  const describedBy = error ? controlId + '-error' : undefined
  return <div className="field">
    <label htmlFor={controlId} id={controlId + '-label'}><span>{label}</span></label>
    {options.length >= 14
      ? <BuscadorCatalogo id={controlId} options={options} selected={id == null ? [] : [id]}
        onSelect={select} onClear={() => select(null)} invalid={Boolean(error)} describedBy={describedBy} />
      : <select id={controlId} value={id ?? ''} aria-invalid={Boolean(error)} aria-describedby={describedBy}
        onChange={event => select(Number(event.target.value) || null)}>
        <option value="">Selecciona una opción</option>
        {options.map(option => <option key={option.id} value={option.id}>{option.valor}</option>)}
      </select>}
    <Mensaje text={error} id={controlId + '-error'} />
    {legacy && <div className="inline"><small>Respuesta anterior: {other}</small>
      <button type="button" className="secondary" onClick={() => update({ [name + '_otro']: null })}>Quitar respuesta</button>
    </div>}
    {esOtro(selected?.valor) &&
      <Campo name={name + '_otro'} label="Especifica la respuesta" row={row}
        update={update}
        error={errors[prefix + name + '_otro']} />}
  </div>
}

function Campos({ definitions, row, update, catalogs, errors, prefix = '', onCategory, children }) {
  return <div className="fields">{definitions.map(([name, label, type, props]) =>
    type === 'catalogo'
      ? <Catalogo key={name} {...{ name, label, row, update, errors, prefix }}
        options={catalogs[props]} onSelect={name === 'categoria' ? onCategory : undefined} />
      : <Campo key={name} {...{ name, label, row, update, type, props }} error={errors[prefix + name]} />
  )}{children}</div>
}

const erroresUbicacion = {
  1: 'El navegador no permitió acceder a tu ubicación. Puedes ingresar las coordenadas manualmente.',
  2: 'No se pudo determinar tu ubicación. Puedes volver a intentarlo o ingresar las coordenadas manualmente.',
  3: 'La búsqueda de ubicación tardó demasiado. Puedes volver a intentarlo o ingresar las coordenadas manualmente.',
}

function UbicacionActual({ update }) {
  const [buscando, setBuscando] = useState(false)
  const [mensaje, setMensaje] = useState(null)
  const solicitud = useRef(null)

  useEffect(() => () => { solicitud.current = null }, [])

  if (!window.isSecureContext || !navigator.geolocation) return null

  function obtener() {
    if (solicitud.current) return
    const activa = {}
    solicitud.current = activa
    setBuscando(true)
    setMensaje(null)

    function terminar(texto, error) {
      solicitud.current = null
      setBuscando(false)
      setMensaje({ texto, error })
    }

    navigator.geolocation.getCurrentPosition(({ coords }) => {
      if (solicitud.current !== activa) return
      update({ latitud: String(coords.latitude), longitud: String(coords.longitude) })
      terminar('Ubicación registrada. Puedes editar las coordenadas.', false)
    }, error => {
      if (solicitud.current !== activa) return
      terminar(erroresUbicacion[error.code] || erroresUbicacion[2], true)
    }, { timeout: 15000 })
  }

  return <div className="gps-actions">
    <button type="button" className="secondary" onClick={obtener} disabled={buscando}>
      Obtener ubicación actual
    </button>
    {buscando && <p className="muted" role="status">Solicitando ubicación…</p>}
    {mensaje && <p className={mensaje.error ? 'error-text' : 'muted'} role={mensaje.error ? 'alert' : 'status'}>
      {mensaje.texto}
    </p>}
  </div>
}

export function DatosGenerales({ form, update, catalogs, errors }) {
  const significados = [1, 2, 3].map(posicion => form.significados.find(item => item.posicion === posicion) || { posicion })
  return <>
    {general.map(([title, definitions]) => <section className="panel form-panel" key={title}>
      <h2>{title}</h2>
      {title === 'Datos del registro' && <p className="muted">Las coordenadas GPS son opcionales.</p>}
      {title === 'Consentimiento informado' && <p className="muted">
        Explica al informante que la ficha documenta los ingredientes, saberes y prácticas de preparación del plato. Registra su decisión sobre el uso de la información que comparte.
      </p>}
      <Campos {...{ definitions, catalogs, errors, update }} row={form}>
        {title === 'Datos del registro' && <UbicacionActual update={update} />}
      </Campos>
    </section>)}
    <section className="panel form-panel">
      <h2>Significado cultural</h2>
      <div className="fields">{significados.map((row, index) => <Catalogo key={row.posicion}
        name="significado" label={['Significado principal', 'Segundo significado', 'Tercer significado'][index]}
        row={row} errors={errors} prefix={'significados.' + index + '.'}
        options={catalogs[index === 2 ? 'Significado3' : 'Significado']}
        update={next => update({ significados: significados.map((item, i) => i === index ? { ...item, ...next } : item) })} />)}</div>
    </section>
  </>
}

function Periodos({ row, update, options, errors, prefix }) {
  const periods = row.periodos || []
  function toggle(id) {
    const next = periods.some(item => item.periodo_id === id)
      ? periods.filter(item => item.periodo_id !== id) : [...periods, { periodo_id: id }]
    update({ periodos: next })
  }
  const controlId = useId()
  const selected = periods.map(item => item.periodo_id).filter(id => id != null)
  return <fieldset className="choice-field">
    <legend>Períodos de disponibilidad</legend>
    <label className="sr-only" id={controlId + '-label'} htmlFor={controlId}>Seleccionar períodos</label>
    <BuscadorCatalogo id={controlId} options={options} selected={selected} onSelect={toggle} />
    {selected.length > 0 && <ul className="catalog-tags" aria-label="Períodos seleccionados">
      {options.filter(option => selected.includes(option.id)).map(option => <li key={option.id}>
        <button type="button" onClick={() => toggle(option.id)} aria-label={'Quitar ' + option.valor}>
          {option.valor} <span aria-hidden="true">×</span>
        </button>
      </li>)}
    </ul>}
    {periods.map((period, index) => {
      const error = errors[prefix + 'periodos.' + index + '.periodo_otro']
      const optionError = errors[prefix + 'periodos.' + index + '.periodo_id']
      const option = options.find(item => item.id === period.periodo_id)
      return <div key={index}>
        {esOtro(option?.valor) && <Campo name="periodo_otro" label="Especifica el período" row={period} error={error}
          update={next => update({ periodos: periods.map((item, i) => i === index ? { ...item, ...next } : item) })} />}
        {!esOtro(option?.valor) && period.periodo_otro && <div className="inline">
          <small>Período anterior: {period.periodo_otro}</small>
          <button type="button" className="secondary"
            onClick={() => update({ periodos: periods.filter((_, i) => i !== index) })}>Quitar período</button>
          <Mensaje text={error} />
        </div>}
        <Mensaje text={optionError} />
      </div>
    })}
  </fieldset>
}

function Ingrediente({ row, update, catalogs, errors, prefix }) {
  const [parts, setParts] = useState({ category: null, values: [], message: '' })
  const category = row.categoria_id ?? null
  useEffect(() => {
    if (!category) return
    const controller = new AbortController()
    api('/catalogos/partes/' + category, { signal: controller.signal })
      .then(values => setParts({ category, values, message: '' }))
      .catch(error => {
        if (!controller.signal.aborted) setParts({ category, values: [], message: error.message })
      })
    return () => controller.abort()
  }, [category])
  return <>
    <Campos definitions={ingrediente} row={row} update={update} errors={errors} prefix={prefix}
      catalogs={{ ...catalogs, partes: parts.category === category ? parts.values : [] }} onCategory={next => {
        const changed = (next.categoria_id ?? null) !== category
        if (changed && (row.parte_id || row.parte_otro) &&
          !window.confirm('Al cambiar la categoría se limpiará la parte utilizada. ¿Continuar?')) return
        update(changed ? { ...next, parte_id: null, parte_otro: null } : next)
      }} />
    {category && parts.category !== category && <p className="muted" role="status">Cargando partes…</p>}
    {category && parts.category === category && <Mensaje text={parts.message} />}
    <Periodos row={row} update={update} options={catalogs.Meses || []} errors={errors} prefix={prefix} />
  </>
}

function Paso({ row, update, catalogs, errors, prefix, ingredients }) {
  const selected = row.ingredientes || []
  return <>
    <Campos definitions={paso} row={row} update={update} {...{ catalogs, errors, prefix }} />
    <fieldset className="choice-field">
      <legend>Ingredientes de este paso</legend>
      {ingredients.length ? <div className="choices">{ingredients.map(item => <label key={item.numero}>
        <input type="checkbox" checked={selected.includes(item.numero)} onChange={() => update({
          ingredientes: selected.includes(item.numero) ? selected.filter(id => id !== item.numero) : [...selected, item.numero],
        })} />
        {item.nombre || 'Ingrediente ' + item.numero}
      </label>)}</div> : <p className="muted">Agrega ingredientes en la etapa anterior para poder asociarlos.</p>}
      <Mensaje text={errors[prefix + 'ingredientes']} />
    </fieldset>
  </>
}

export function Coleccion({ kind, form, update, catalogs, errors }) {
  const isIngredient = kind === 'ingredientes'
  const singular = isIngredient ? 'ingrediente' : 'paso'
  const title = isIngredient ? 'Ingredientes' : 'Pasos de preparación'
  const limit = isIngredient ? 40 : 25
  const rows = form[kind]
  const [open, setOpen] = useState(null)
  const modify = (number, next) => update({ [kind]: rows.map(row => row.numero === number ? { ...row, ...next } : row) })
  function add(base = {}) {
    const numero = Array.from({ length: limit }, (_, index) => index + 1).find(number =>
      !rows.some(row => row.numero === number))
    if (!numero) return
    update({ [kind]: [...rows, { ...structuredClone(base), numero }].sort((a, b) => a.numero - b.numero) })
    setOpen(numero)
  }
  function remove(number) {
    if (!window.confirm('¿Eliminar este ' + singular + ' de la ficha?')) return
    const next = { [kind]: rows.filter(row => row.numero !== number) }
    if (isIngredient) next.pasos = form.pasos.map(row => ({
      ...row, ingredientes: (row.ingredientes || []).filter(id => id !== number),
    }))
    update(next)
  }
  return <section className="panel form-panel">
    <div className="section-heading"><div><h2>{title}</h2><p className="muted">{rows.length} de {limit} registros</p></div>
      <button type="button" className="primary" onClick={() => add()} disabled={rows.length >= limit}>+ Agregar {singular}</button>
    </div>
    <Mensaje text={errors[kind]} />
    {rows.length === 0 && <p className="empty">Aún no hay {kind} en esta ficha.</p>}
    <div className="record-stack">{rows.map((row, index) => {
      const prefix = kind + '.' + index + '.'
      const invalid = Object.keys(errors).some(key => key.startsWith(prefix))
      const visible = open === row.numero || invalid
      return <article className="record" key={row.numero}>
        <div className="record-heading">
          <button type="button" className="record-title" aria-expanded={visible} onClick={() => setOpen(visible ? null : row.numero)}>
            <span className="record-number">{row.numero}</span>
            <span>{(isIngredient ? row.nombre : row.descripcion) || (isIngredient ? 'Nuevo ingrediente' : 'Nuevo paso')}</span>
            <span aria-hidden="true">{visible ? '⌃' : '⌄'}</span>
          </button>
          <div className="record-actions">
            <button type="button" className="secondary" disabled={rows.length >= limit} onClick={() => add(row)}>Duplicar</button>
            <button type="button" className="text-button danger" onClick={() => remove(row.numero)}>Eliminar</button>
          </div>
        </div>
        {visible && <div className="record-body">
          {isIngredient
            ? <Ingrediente {...{ row, catalogs, errors, prefix }} update={next => modify(row.numero, next)} />
            : <Paso {...{ row, catalogs, errors, prefix }} ingredients={form.ingredientes} update={next => modify(row.numero, next)} />}
        </div>}
      </article>
    })}</div>
  </section>
}

const amount = value => value == null ? '—' : Number(value).toLocaleString('es-EC', { maximumFractionDigits: 2 })

export function Resumen({ data, dirty }) {
  if (!data) return <section className="panel form-panel">
    <h2>Resumen de la ficha</h2><p className="muted">Guarda la ficha para calcular sus indicadores.</p>
  </section>
  return <section className="panel form-panel">
    <h2>Resumen de la ficha</h2>
    {dirty && <p className="notice">Guarda los cambios para actualizar los indicadores.</p>}
    <dl className="summary-meta">{[
      ['Código', data.codigo], ['Plato', data.plato], ['Comunidad', data.comunidad],
      ['Significado principal', data.significado_principal],
    ].map(([label, value]) => <div key={label}><dt>{label}</dt><dd>{value || 'Sin registrar'}</dd></div>)}</dl>
    <div className="metrics">{[
      ['Ingredientes', amount(data.total_ingredientes)], ['Indispensables', amount(data.indispensables)],
      ['Pasos', amount(data.total_pasos)], ['Tiempo calculado', amount(data.tiempo_total_min) + ' min'],
      ['Tiempo calculado en horas', amount(data.tiempo_total_h) + ' h'],
      ['Tiempo declarado', data.tiempo_declarado_h == null ? '—' : amount(data.tiempo_declarado_h) + ' h'],
    ].map(([label, value]) => <div key={label}><strong>{value}</strong><span>{label}</span></div>)}</div>
    <h3>Disponibilidad de ingredientes</h3>
    <dl className="availability">{[
      ['Abundante', data.abundante], ['Suficiente', data.suficiente], ['Escasa', data.escasa],
      ['Muy escasa o en riesgo', data.muy_escasa], ['Ya no se encuentra', data.no_se_encuentra],
    ].map(([label, value]) => <div key={label}><dt>{label}</dt><dd>{value}</dd></div>)}</dl>
  </section>
}
