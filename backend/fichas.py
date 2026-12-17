from collections import defaultdict

from fastapi import HTTPException
from psycopg import sql


OTRO = {"Otro", "Otro (escriba cuál)"}
CATALOGOS_FICHA = {
    "comunidad": "Comunidad", "edad": "Edad", "sexo": "Sexo", "rol": "Rol",
    "idioma": "Idioma", "aprendio": "Aprendio", "tipo_plato": "TipoPlato",
    "ocasion": "Ocasion", "frecuencia": "Frecuencia", "quien_prepara": "QuienPrepara",
    "como_come": "ComoCome", "como_sirve": "ComoSirve",
    "orden_servicio": "OrdenServicio", "comida_dia": "ComidaDia",
}
CATALOGOS_INGREDIENTE = {
    "categoria": "Categoria", "valor_energetico": "ValorEnerg", "parte": "@parte",
    "unidad": "Unidad", "procesamiento": "PrevProc", "indispensable": "SiNo",
    "obtencion": "Obtencion", "disponibilidad": "Disponib",
}
CATALOGOS_PASO = {
    "tecnica": "Tecnica", "tecnica_local": "TecnicaLocal", "utensilio": "Utensilio",
    "equipo": "Equipo", "responsable": "Responsable",
}


def exigir_ficha(fila):
    if fila is None:
        raise HTTPException(404, "La ficha solicitada no existe.")
    return fila


def resumen(conn, ficha_id):
    return exigir_ficha(conn.execute(
        "SELECT * FROM resumen_ficha WHERE ficha_id = %s", (ficha_id,)
    ).fetchone())


def detalle(conn, ficha_id):
    ficha = exigir_ficha(conn.execute(
        "SELECT * FROM ficha WHERE id = %s FOR SHARE", (ficha_id,)
    ).fetchone())
    ficha["significados"] = conn.execute(
        """SELECT posicion, significado_id, significado_otro
           FROM ficha_significado WHERE ficha_id = %s ORDER BY posicion""", (ficha_id,)
    ).fetchall()
    ingredientes = conn.execute(
        "SELECT * FROM ingrediente WHERE ficha_id = %s ORDER BY numero", (ficha_id,)
    ).fetchall()
    periodos = defaultdict(list)
    for fila in conn.execute(
        """SELECT ingrediente_numero, periodo_id, periodo_otro
           FROM ingrediente_periodo WHERE ficha_id = %s ORDER BY id""", (ficha_id,)
    ):
        periodos[fila.pop("ingrediente_numero")].append(fila)
    for ingrediente in ingredientes:
        ingrediente.pop("ficha_id")
        ingrediente["periodos"] = periodos[ingrediente["numero"]]
    pasos = conn.execute("SELECT * FROM paso WHERE ficha_id = %s ORDER BY numero", (ficha_id,)).fetchall()
    asociaciones = defaultdict(list)
    for fila in conn.execute(
        """SELECT paso_numero, ingrediente_numero FROM paso_ingrediente
           WHERE ficha_id = %s ORDER BY ingrediente_numero""", (ficha_id,)
    ):
        asociaciones[fila["paso_numero"]].append(fila["ingrediente_numero"])
    for paso in pasos:
        paso.pop("ficha_id")
        paso["ingredientes"] = asociaciones[paso["numero"]]
    ficha.update(ingredientes=ingredientes, pasos=pasos, resumen=resumen(conn, ficha_id))
    return ficha


def validar(conn, ficha):
    opciones = {fila["id"]: fila for fila in conn.execute("SELECT * FROM opcion_catalogo")}
    pares = {(fila["categoria_id"], fila["parte_id"]) for fila in conn.execute("SELECT * FROM categoria_parte")}
    completa = ficha["estado"] == "COMPLETA"
    errores = {}

    def validar_opciones(datos, catalogos, prefijo=""):
        for campo, catalogo in catalogos.items():
            clave_id, clave_otro = f"{campo}_id", f"{campo}_otro"
            opcion_id, otro = datos[clave_id], datos[clave_otro]
            opcion = opciones.get(opcion_id)
            permitidos = {"Parte", "ParteAnimal"} if catalogo == "@parte" else {catalogo}
            if opcion_id is not None and (not opcion or opcion["catalogo_codigo"] not in permitidos):
                errores[prefijo + clave_id] = "Selecciona una opción válida."
            if otro and (not opcion or opcion["catalogo_codigo"] not in permitidos or opcion["valor"] not in OTRO):
                errores[prefijo + clave_otro] = "Selecciona Otro para introducir una respuesta personalizada."
            if completa and opcion and opcion["valor"] in OTRO and not otro:
                errores[prefijo + clave_otro] = "Especifica la respuesta."

    validar_opciones(ficha, CATALOGOS_FICHA)
    if (ficha["latitud"] is None) != (ficha["longitud"] is None):
        campo = "latitud" if ficha["latitud"] is None else "longitud"
        errores[campo] = "Introduce ambas coordenadas o deja las dos vacías."

    posiciones = set()
    for indice, dato in enumerate(ficha["significados"]):
        prefijo = f"significados.{indice}."
        posicion = dato["posicion"]
        if posicion in posiciones:
            errores[prefijo + "posicion"] = "La posición del significado está repetida."
        posiciones.add(posicion)
        validar_opciones(dato, {"significado": "Significado3" if posicion == 3 else "Significado"}, prefijo)

    numeros = set()
    for indice, dato in enumerate(ficha["ingredientes"]):
        prefijo = f"ingredientes.{indice}."
        if dato["numero"] in numeros:
            errores[prefijo + "numero"] = "El número de ingrediente está repetido."
        numeros.add(dato["numero"])
        if completa and not dato["nombre"]:
            errores[prefijo + "nombre"] = "Escribe el nombre del ingrediente."
        validar_opciones(dato, CATALOGOS_INGREDIENTE, prefijo)
        if dato["parte_id"] is not None and (dato["categoria_id"], dato["parte_id"]) not in pares:
            errores[prefijo + "parte_id"] = "Selecciona una parte válida para la categoría."
        vistos = set()
        for pos, periodo in enumerate(dato["periodos"]):
            ruta = f"{prefijo}periodos.{pos}."
            validar_opciones(periodo, {"periodo": "Meses"}, ruta)
            clave = (periodo["periodo_id"], periodo["periodo_otro"])
            if clave == (None, None):
                errores[ruta + "periodo_id"] = "Selecciona un período del catálogo."
            elif clave in vistos:
                errores[ruta + "periodo_id"] = "Este período está repetido."
            vistos.add(clave)

    pasos = set()
    for indice, dato in enumerate(ficha["pasos"]):
        prefijo = f"pasos.{indice}."
        if dato["numero"] in pasos:
            errores[prefijo + "numero"] = "El número de paso está repetido."
        pasos.add(dato["numero"])
        if completa and not dato["descripcion"]:
            errores[prefijo + "descripcion"] = "Describe el paso de preparación."
        validar_opciones(dato, CATALOGOS_PASO, prefijo)
        referencias = set(dato["ingredientes"])
        if referencias - numeros or len(referencias) != len(dato["ingredientes"]):
            errores[prefijo + "ingredientes"] = "Selecciona ingredientes de esta ficha sin repetirlos."

    if completa:
        for campo in ("codigo", "fecha_registro", "plato", "informante"):
            if not ficha[campo]:
                errores[campo] = "Completa este campo para finalizar."
        if not ficha["comunidad_id"]:
            errores["comunidad_id"] = "Indica la comunidad."
        if ficha["consentimiento"] is not True:
            errores["consentimiento"] = "Confirma el consentimiento del informante."
        if not numeros:
            errores["ingredientes"] = "Agrega al menos un ingrediente."
        if not pasos:
            errores["pasos"] = "Agrega al menos un paso."
    if errores:
        raise HTTPException(422, errores)


def insertar(conn, tabla, datos):
    consulta = sql.SQL("INSERT INTO {} ({}) VALUES ({})").format(
        sql.Identifier(tabla),
        sql.SQL(", ").join(map(sql.Identifier, datos)),
        sql.SQL(", ").join(sql.Placeholder() for _ in datos),
    )
    if tabla == "ficha":
        consulta += sql.SQL(" RETURNING id")
    return conn.execute(consulta, list(datos.values()))


def guardar(conn, modelo, ficha_id=None):
    ficha = modelo.model_dump()
    for fila in [ficha, *ficha["significados"], *ficha["ingredientes"], *ficha["pasos"],
                 *(periodo for ingrediente in ficha["ingredientes"] for periodo in ingrediente["periodos"])]:
        for campo, valor in fila.items():
            if valor == "":
                fila[campo] = None
    validar(conn, ficha)
    significados = ficha.pop("significados")
    ingredientes = ficha.pop("ingredientes")
    pasos = ficha.pop("pasos")
    if ficha_id is None:
        ficha_id = insertar(conn, "ficha", ficha).fetchone()["id"]
    else:
        asignaciones = sql.SQL(", ").join(
            sql.SQL("{} = %s").format(sql.Identifier(campo)) for campo in ficha
        )
        exigir_ficha(conn.execute(
            sql.SQL("UPDATE ficha SET {} WHERE id = %s RETURNING id").format(asignaciones),
            [*ficha.values(), ficha_id],
        ).fetchone())
        conn.execute("DELETE FROM paso WHERE ficha_id = %s", (ficha_id,))
        conn.execute("DELETE FROM ingrediente WHERE ficha_id = %s", (ficha_id,))
        conn.execute("DELETE FROM ficha_significado WHERE ficha_id = %s", (ficha_id,))

    for dato in significados:
        if dato["significado_id"] or dato["significado_otro"]:
            insertar(conn, "ficha_significado", {"ficha_id": ficha_id, **dato})
    for dato in ingredientes:
        periodos = dato.pop("periodos")
        insertar(conn, "ingrediente", {"ficha_id": ficha_id, **dato})
        for periodo in periodos:
            insertar(conn, "ingrediente_periodo", {
                "ficha_id": ficha_id, "ingrediente_numero": dato["numero"], **periodo,
            })
    for dato in pasos:
        referencias = dato.pop("ingredientes")
        insertar(conn, "paso", {"ficha_id": ficha_id, **dato})
        for numero in referencias:
            insertar(conn, "paso_ingrediente", {
                "ficha_id": ficha_id, "paso_numero": dato["numero"], "ingrediente_numero": numero,
            })
    return detalle(conn, ficha_id)
