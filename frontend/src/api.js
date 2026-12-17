export async function api(path, { method = 'GET', body, signal } = {}) {
  let response
  try {
    response = await fetch('/api' + path, {
      method,
      signal,
      ...(body && { headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) }),
    })
  } catch (error) {
    if (signal?.aborted) throw error
    throw new Error('No se pudo conectar con la API.')
  }
  const data = await response.json().catch(() => {
    throw new Error('La API no devolvió una respuesta válida.')
  })
  if (response.ok) return data
  const error = new Error(typeof data.detail === 'string' ? data.detail : 'Revisa los campos indicados.')
  error.fields = typeof data.detail === 'object' ? data.detail : {}
  throw error
}
