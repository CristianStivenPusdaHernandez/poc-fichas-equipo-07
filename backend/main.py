import logging

import psycopg
from fastapi import FastAPI, HTTPException, Path, Query
from fastapi.encoders import jsonable_encoder
from fastapi.exceptions import RequestValidationError
from fastapi.responses import JSONResponse
from typing import Annotated

from .db import conectar
from .fichas import detalle, guardar, resumen
from .models import Ficha

app = FastAPI(title="Fichas de campo · Saberes ancestrales", version="1.0.0")
logger = logging.getLogger(__name__)
IdRuta = Annotated[int, Path(gt=0, le=9223372036854775807)]

MENSAJES = {
    "int_parsing": "Introduce un número entero.",
    "decimal_parsing": "Introduce un número válido.",
    "date_from_datetime_parsing": "Introduce una fecha válida.",
    "date_parsing": "Introduce una fecha válida.",
    "greater_than": "Introduce un valor mayor que cero.",
    "greater_than_equal": "El valor está por debajo del mínimo permitido.",
    "less_than_equal": "El valor supera el máximo permitido.",
    "too_long": "La cantidad supera el límite permitido.",
    "extra_forbidden": "Este campo no está contemplado.",
    "literal_error": "Selecciona un valor válido.",
}


@app.exception_handler(RequestValidationError)
async def error_validacion(_request, exc):
    campos = {}
    for error in exc.errors():
        ruta = ".".join(str(parte) for parte in error["loc"][1:]) or "formulario"
        campos[ruta] = MENSAJES.get(error["type"], "Revisa el valor de este campo.")
    return JSONResponse({"detail": campos}, status_code=422)


@app.exception_handler(psycopg.OperationalError)
async def error_conexion(_request, _exc):
    return JSONResponse({"detail": "No se pudo conectar a PostgreSQL. Revisa la configuración."}, status_code=503)


@app.exception_handler(psycopg.Error)
async def error_base(_request, exc):
    if isinstance(exc, psycopg.errors.UniqueViolation) and exc.diag.constraint_name == "ficha_codigo_key":
        return JSONResponse({"detail": {"codigo": "Ya existe una ficha con este código."}}, status_code=409)
    if isinstance(exc, psycopg.IntegrityError):
        return JSONResponse({"detail": "Los datos incumplen una restricción de la ficha."}, status_code=422)
    if isinstance(exc, psycopg.DataError):
        return JSONResponse({"detail": "Un dato supera los límites admitidos por PostgreSQL."}, status_code=422)
    logger.error("Error de PostgreSQL", exc_info=exc)
    return JSONResponse({"detail": "No se pudo completar la operación de base de datos."}, status_code=500)


@app.get("/api/salud", tags=["Estado"])
def salud():
    with conectar() as conn:
        conn.execute("SELECT 1 FROM resumen_ficha LIMIT 1")
        conn.execute("SELECT 1 FROM catalogo LIMIT 1")
    return {"estado": "ok", "base_datos": "postgresql"}


@app.get("/api/catalogos", tags=["Catálogos"])
def catalogos():
    with conectar() as conn:
        listas = {fila["codigo"]: [] for fila in conn.execute("SELECT codigo FROM catalogo ORDER BY codigo")}
        for fila in conn.execute(
            "SELECT id, catalogo_codigo, valor FROM opcion_catalogo ORDER BY catalogo_codigo, orden"
        ):
            listas[fila.pop("catalogo_codigo")].append(fila)
    return listas


@app.get("/api/catalogos/partes/{categoria_id}", tags=["Catálogos"])
def partes(categoria_id: IdRuta):
    with conectar() as conn:
        categoria = conn.execute(
            "SELECT id FROM opcion_catalogo WHERE id = %s AND catalogo_codigo = 'Categoria'", (categoria_id,)
        ).fetchone()
        if categoria is None:
            raise HTTPException(404, "La categoría solicitada no existe.")
        return conn.execute(
            """SELECT o.id, o.valor FROM categoria_parte cp
               JOIN opcion_catalogo o ON o.id = cp.parte_id
               WHERE cp.categoria_id = %s ORDER BY o.orden""",
            (categoria_id,),
        ).fetchall()


@app.get("/api/fichas", tags=["Fichas"])
def listar(q: Annotated[str, Query(max_length=160)] = ""):
    with conectar() as conn:
        return conn.execute(
            """SELECT f.id, f.codigo, f.plato, f.estado, f.fecha_registro, r.comunidad
               FROM ficha f JOIN resumen_ficha r ON r.ficha_id = f.id
               WHERE strpos(lower(concat_ws(' ', f.codigo, f.plato, r.comunidad)), lower(%s)) > 0
                  OR %s = ''
               ORDER BY f.id DESC""",
            (q.strip(), q.strip()),
        ).fetchall()


@app.post("/api/fichas", status_code=201, tags=["Fichas"])
def crear(ficha: Ficha):
    with conectar() as conn:
        datos = guardar(conn, ficha)
    return serializar(datos)


@app.get("/api/fichas/{ficha_id}", tags=["Fichas"])
def obtener(ficha_id: IdRuta):
    with conectar() as conn:
        return serializar(detalle(conn, ficha_id))


@app.put("/api/fichas/{ficha_id}", tags=["Fichas"])
def actualizar(ficha_id: IdRuta, ficha: Ficha):
    with conectar() as conn:
        datos = guardar(conn, ficha, ficha_id)
    return serializar(datos)


@app.get("/api/fichas/{ficha_id}/resumen", tags=["Fichas"])
def obtener_resumen(ficha_id: IdRuta):
    with conectar() as conn:
        return serializar(resumen(conn, ficha_id))


def serializar(datos):
    # Los decimales viajan como texto para conservar la precisión de GPS y tiempos.
    from decimal import Decimal

    return jsonable_encoder(datos, custom_encoder={Decimal: str})
