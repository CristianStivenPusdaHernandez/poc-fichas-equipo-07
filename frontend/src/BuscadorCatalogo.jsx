import { useEffect, useRef, useState } from 'react'

const normalizar = value => value.normalize('NFD').replace(/\p{Diacritic}/gu, '').toLowerCase()

export default function BuscadorCatalogo({ id, options, selected, onSelect, onClear, invalid, describedBy }) {
  const [open, setOpen] = useState(false)
  const [query, setQuery] = useState('')
  const [index, setIndex] = useState(-1)
  const input = useRef(null)
  const active = useRef(null)
  const multiple = !onClear
  const listId = id + '-opciones'
  const matches = options.filter(option => normalizar(option.valor).includes(normalizar(query.trim())))
  const current = open ? matches[index] : undefined
  const value = multiple ? '' : options.find(option => selected.includes(option.id))?.valor ?? ''

  useEffect(() => {
    active.current?.scrollIntoView({ block: 'nearest' })
  }, [current?.id])

  function close() {
    setOpen(false)
    setQuery('')
    setIndex(-1)
  }

  function choose(option) {
    onSelect(option.id)
    if (!multiple) close()
  }

  function handleKey(event) {
    if (event.nativeEvent.isComposing) return
    if (event.key === 'ArrowDown' || event.key === 'ArrowUp') {
      event.preventDefault()
      const down = event.key === 'ArrowDown'
      setOpen(true)
      setIndex(!open || !current ? (down ? 0 : matches.length - 1)
        : Math.max(0, Math.min(index + (down ? 1 : -1), matches.length - 1)))
    } else if (event.key === 'Enter' && (!open || current)) {
      event.preventDefault()
      if (current) choose(current)
      else setOpen(true)
    } else if (event.key === 'Escape' && open) {
      event.preventDefault()
      close()
    } else if (!open && (event.key === 'Backspace' || event.key === 'Delete')) {
      event.preventDefault()
      if (selected.length && onClear) onClear()
      else setOpen(true)
    } else if (!open && event.key.length === 1 && !event.ctrlKey && !event.metaKey && !event.altKey) {
      event.currentTarget.select()
    }
  }

  return <div className="catalog-picker">
    <div className="catalog-input">
      <input ref={input} id={id} role="combobox" autoComplete="off" aria-autocomplete="list"
        aria-expanded={open} aria-controls={listId}
        aria-activedescendant={current ? listId + '-' + current.id : undefined}
        aria-invalid={invalid} aria-describedby={describedBy}
        value={open ? query : value}
        placeholder={open ? 'Escribe para buscar' : multiple && selected.length
          ? `${selected.length} seleccionados` : 'Buscar y seleccionar'}
        onClick={() => setOpen(true)}
        onChange={event => {
          setOpen(true)
          setQuery(event.target.value)
          setIndex(0)
        }}
        onBlur={close} onKeyDown={handleKey} />
      {onClear && selected.length > 0 && <button type="button" className="catalog-clear" aria-label="Quitar selección"
        onClick={() => { onClear(); close(); input.current?.focus() }}>×</button>}
      <span className="catalog-arrow" aria-hidden="true">⌄</span>
    </div>
    <ul id={listId} role="listbox" aria-labelledby={id + '-label'}
      aria-multiselectable={multiple || undefined} className="catalog-options" hidden={!open}>
      {open && matches.map(option => <li key={option.id} id={listId + '-' + option.id} role="option"
        aria-selected={selected.includes(option.id)} data-active={option.id === current?.id}
        ref={option.id === current?.id ? active : undefined}
        onMouseDown={event => event.preventDefault()}
        onClick={() => { input.current?.focus(); choose(option) }}>
        {multiple && <span aria-hidden="true">{selected.includes(option.id) ? '☑' : '☐'}</span>}
        {option.valor}
      </li>)}
    </ul>
    {open && !matches.length && <div className="catalog-options catalog-empty" role="status">Sin coincidencias</div>}
  </div>
}
