import { useEffect, useRef, useState } from 'react'
import { createRoot } from 'react-dom/client'
import { api } from './api'
import { Coleccion, DatosGenerales, Resumen } from './Form'
import './style.css'

const stages = ['Datos generales', 'Ingredientes', 'Preparación', 'Resumen']
const blank = () => ({ estado: 'BORRADOR', significados: [], ingredientes: [], pasos: [] })

function Estado({ estado }) {
  return <span className={'status ' + (estado === 'COMPLETA' ? 'complete' : 'draft')}>
    {estado === 'COMPLETA' ? 'Completa' : 'Borrador'}
  </span>
}

function Listado({ navigate }) {
  const [query, setQuery] = useState('')
  const [results, setResults] = useState(null)
  const [error, setError] = useState('')
  const [retry, setRetry] = useState(0)
  useEffect(() => {
    const controller = new AbortController()
    const timer = setTimeout(() => {
      setError('')
      api('/fichas?q=' + encodeURIComponent(query), { signal: controller.signal })
        .then(setResults).catch(err => {
          if (!controller.signal.aborted) setError(err.message)
        })
    }, query ? 200 : 0)
    return () => { clearTimeout(timer); controller.abort() }
  }, [query, retry])
  return <>
    <div className="hero">
      <div><h1>Fichas de campo</h1>
        <p>Registro de ingredientes, saberes y territorio de platos tradicionales andinos.</p></div>
      <button className="primary" onClick={() => navigate('/fichas/nueva')}>+ Nueva ficha</button>
    </div>
    <section className="panel listing" aria-label="Listado de fichas">
      <div className="list-toolbar">
        <h2>Fichas registradas</h2>
        <label className="search"><span className="sr-only">Buscar fichas</span>
          <input type="search" placeholder="Buscar por código, plato o comunidad" value={query}
            maxLength={160} onChange={event => setQuery(event.target.value)} />
        </label>
      </div>
      {error ? <div className="notice error" role="alert">{error} <button className="secondary" onClick={() => setRetry(retry + 1)}>Reintentar</button></div>
        : results === null ? <p className="empty" role="status">Cargando fichas…</p>
        : results.length ? <div className="table-scroll"><table>
          <thead><tr><th scope="col">Código</th><th scope="col">Plato tradicional</th><th scope="col">Comunidad</th>
            <th scope="col">Estado</th><th scope="col"><span className="sr-only">Acción</span></th></tr></thead>
          <tbody>{results.map(row => <tr key={row.id}>
            <td className="code">{row.codigo || 'Sin código'}</td><td>{row.plato || 'Sin nombre'}</td>
            <td>{row.comunidad || '—'}</td><td><Estado estado={row.estado} /></td>
            <td><button className="text-button" onClick={() => navigate('/fichas/' + row.id)}>
              {row.estado === 'BORRADOR' ? 'Retomar' : 'Abrir'} <span aria-hidden="true">→</span>
            </button></td>
          </tr>)}</tbody>
        </table></div>
        : <p className="empty">{query ? 'No hay fichas que coincidan con la búsqueda.' : 'Aún no hay fichas registradas.'}</p>}
    </section>
  </>
}

function Editor({ route, dirty, setDirty, locked, setLocked, navigate, replaceRoute }) {
  const fichaId = route === '/fichas/nueva' ? null : route.split('/').at(-1)
  const [form, setForm] = useState(blank)
  const [catalogs, setCatalogs] = useState(null)
  const [summary, setSummary] = useState(null)
  const [stage, setStage] = useState(0)
  const [errors, setErrors] = useState({})
  const [message, setMessage] = useState(null)
  const [loadError, setLoadError] = useState('')
  const [retry, setRetry] = useState(0)
  const current = useRef(null)

  function loadFicha(data) {
    const { id, resumen, ...values } = data
    current.current = String(id)
    setForm(values)
    setSummary(resumen)
  }

  useEffect(() => {
    const controller = new AbortController()
    Promise.all([
      api('/catalogos', { signal: controller.signal }),
      fichaId && current.current !== fichaId ? api('/fichas/' + fichaId, { signal: controller.signal }) : null,
    ]).then(([values, data]) => {
      setCatalogs(values)
      if (data) loadFicha(data)
    }).catch(error => {
      if (!controller.signal.aborted) setLoadError(error.message)
    })
    return () => controller.abort()
  }, [fichaId, retry])

  function update(next) {
    setForm(previous => ({ ...previous, ...next }))
    setDirty(true)
    setMessage(null)
  }
  function go(next) {
    setStage(next)
    window.scrollTo({ top: 0 })
  }
  async function save(estado) {
    if (locked) return
    setLocked(true)
    setErrors({})
    setMessage(null)
    const significados = [1, 2, 3].map(posicion =>
      form.significados.find(item => item.posicion === posicion) || { posicion })
    const body = { ...form, estado, significados }
    try {
      const data = await api(fichaId ? '/fichas/' + fichaId : '/fichas', {
        method: fichaId ? 'PUT' : 'POST', body,
      })
      loadFicha(data)
      if (!fichaId) replaceRoute('/fichas/' + data.id)
      setDirty(false)
      setMessage({ text: estado === 'COMPLETA' ? 'Ficha completa guardada.' : 'Borrador guardado.' })
    } catch (error) {
      const fields = error.fields || {}
      setErrors(fields)
      setMessage({ text: error.message, error: true })
      const first = Object.keys(fields)[0]
      if (first) go(first.startsWith('ingredientes') ? 1 : first.startsWith('pasos') ? 2 : 0)
    } finally {
      setLocked(false)
    }
  }

  if (loadError) return <div className="notice error" role="alert">{loadError} <button className="secondary"
    onClick={() => { setLoadError(''); setRetry(retry + 1) }}>Reintentar</button></div>
  if (!catalogs) return <p className="empty" role="status">Cargando ficha y catálogos…</p>
  return <>
    <button className="text-button back" onClick={() => navigate('/')} disabled={locked}>← Volver a fichas</button>
    <div className="editor-heading"><div><h1>{form.plato || (fichaId ? 'Ficha de campo' : 'Nueva ficha')}</h1>
      {form.codigo && <p className="muted code">{form.codigo}</p>}</div><Estado estado={form.estado} /></div>
    <nav className="stages" aria-label="Etapas de la ficha">
      {stages.map((name, index) => <button key={name} type="button" disabled={locked} onClick={() => go(index)}
        aria-current={stage === index ? 'step' : undefined}>
        <span className="stage-number">{index + 1}</span><span>{name}</span>
      </button>)}
    </nav>
    {message && <p className={'notice' + (message.error ? ' error' : '')} role={message.error ? 'alert' : 'status'}>{message.text}</p>}
    <fieldset className="editor-fields" disabled={locked} aria-label={stages[stage]}>
      {stage === 0 && <><p className="required-note">Los campos marcados con * se requieren para finalizar.</p>
        <DatosGenerales {...{ form, update, catalogs, errors }} /></>}
      {stage === 1 && <Coleccion key="ingredientes" kind="ingredientes" {...{ form, update, catalogs, errors }} />}
      {stage === 2 && <Coleccion key="pasos" kind="pasos" {...{ form, update, catalogs, errors }} />}
      {stage === 3 && <Resumen data={summary} dirty={dirty} />}
    </fieldset>
    <div className="editor-footer">
      <div className="footer-left">
        {stage > 0 && <button className="secondary" disabled={locked} onClick={() => go(stage - 1)}>← Anterior</button>}
        <button className={stage === 3 ? 'secondary' : 'text-button'} disabled={locked}
          onClick={() => save(form.estado)}>{locked ? 'Guardando…' : form.estado === 'COMPLETA' ? 'Guardar cambios' : 'Guardar borrador'}</button>
      </div>
      {stage < 3 ? <button className="primary" disabled={locked} onClick={() => go(stage + 1)}>Siguiente →</button>
        : form.estado === 'BORRADOR' && <button className="primary" disabled={locked} onClick={() => save('COMPLETA')}>Finalizar ficha</button>}
    </div>
  </>
}

function App() {
  const [route, setRoute] = useState(window.location.pathname)
  const [dirty, setDirty] = useState(false)
  const [locked, setLocked] = useState(false)
  const [editorKey, setEditorKey] = useState(0)
  const confirmLeave = () => !dirty || window.confirm('Hay cambios sin guardar. ¿Salir de la ficha?')
  useEffect(() => {
    function leave(event) {
      if (dirty || locked) {
        event.preventDefault()
        event.returnValue = true
      }
    }
    function onPop() {
      if (locked || !confirmLeave()) window.history.pushState(null, '', route)
      else {
        setDirty(false)
        setEditorKey(value => value + 1)
        setRoute(window.location.pathname)
      }
    }
    window.addEventListener('beforeunload', leave)
    window.addEventListener('popstate', onPop)
    return () => {
      window.removeEventListener('beforeunload', leave)
      window.removeEventListener('popstate', onPop)
    }
  }, [dirty, locked, route])
  function navigate(path) {
    if (route === path || locked || !confirmLeave()) return
    window.history.pushState(null, '', path)
    setDirty(false)
    setEditorKey(value => value + 1)
    setRoute(path)
    window.scrollTo({ top: 0 })
  }
  function replaceRoute(path) {
    window.history.replaceState(null, '', path)
    setRoute(path)
  }
  return <>
    <header className="site-header"><div className="wrap brand">
      <button onClick={() => navigate('/')} className="brand-title">
        <span className="brand-icon" aria-hidden="true">◈</span>
        Saberes ancestrales
      </button>
      <span className="brand-project">EMPOWER2LIV@UTN</span>
    </div></header>
    <main className="wrap">
      {route === '/' ? <Listado {...{ navigate }} />
        : /^\/fichas\/(nueva|[0-9]+)$/.test(route) ? <Editor key={editorKey}
          {...{ route, dirty, setDirty, locked, setLocked, navigate, replaceRoute }} />
        : <section className="panel form-panel"><h1>Página no encontrada</h1>
          <button className="primary" onClick={() => navigate('/')}>Volver a fichas</button></section>}
    </main>
    <footer className="site-footer wrap">Universidad Técnica del Norte · Equipo 07</footer>
  </>
}

createRoot(document.getElementById('root')).render(<App />)
