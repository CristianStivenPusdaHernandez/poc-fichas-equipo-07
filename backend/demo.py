"""Crea y verifica la ficha ficticia del Hito 2 por la API REST."""
import copy
import json
import os
from urllib.error import HTTPError
from urllib.request import Request, urlopen

BASE = os.getenv("DEMO_API_URL", "http://127.0.0.1:8000").rstrip("/") + "/api"
CODIGO = "PRUEBA-07-001"


def pedir(ruta, *, metodo="GET", cuerpo=None, estado=200):
    datos = json.dumps(cuerpo).encode("utf-8") if cuerpo is not None else None
    consulta = Request(BASE + ruta, data=datos, method=metodo, headers={"Content-Type": "application/json"})
    try:
        respuesta = urlopen(consulta, timeout=10)
    except HTTPError as error:
        respuesta = error
    with respuesta:
        contenido = json.load(respuesta)
        if respuesta.status != estado:
            raise RuntimeError(f"{metodo} {ruta}: se esperaba HTTP {estado}, llegó {respuesta.status}: {contenido}")
        return contenido


def main():
    assert pedir("/salud") == {"estado": "ok", "base_datos": "postgresql"}
    listas = pedir("/catalogos")
    assert len(listas) == 33 and sum(map(len, listas.values())) == 371

    def opcion(lista, valor):
        return next(item["id"] for item in listas[lista] if item["valor"] == valor)

    vegetal = opcion("Categoria", "Tubérculo / raíz")
    ave = opcion("Categoria", "Ave de corral (gallina, pollo)")
    partes_vegetales = pedir(f"/catalogos/partes/{vegetal}")
    partes_animales = pedir(f"/catalogos/partes/{ave}")
    assert len(partes_vegetales) == 16 and len(partes_animales) == 38
    assert {item["id"] for item in partes_vegetales}.isdisjoint(item["id"] for item in partes_animales)

    if any(row["codigo"] == CODIGO for row in pedir(f"/fichas?q={CODIGO}")):
        raise SystemExit(f"La ficha {CODIGO} ya existe. Se conservó su contenido.")

    inicial = {"codigo": CODIGO, "plato": "Locro de papa", "estado": "BORRADOR"}
    ficha = pedir("/fichas", metodo="POST", cuerpo=inicial, estado=201)
    ruta = f"/fichas/{ficha['id']}"
    assert pedir(ruta) == ficha and ficha["estado"] == "BORRADOR"
    error = pedir(ruta, metodo="PUT", cuerpo={**inicial, "estado": "COMPLETA"}, estado=422)
    assert {"informante", "pasos", "ingredientes"} <= set(error["detail"])
    assert pedir(ruta) == ficha

    editada = {
        **inicial,
        "fecha_registro": "2026-12-17",
        "comunidad_id": opcion("Comunidad", "Cochas"),
        "informante": "Informante ficticia 07",
        "rol_id": opcion("Rol", "Otro"),
        "rol_otro": "Encargada ficticia de la cocina comunitaria",
        "plato_local": "Locro de Loma Clara",
        "relato_aprendizaje": "Relato ficticio de aprendizaje en la cocina familiar.",
        "consentimiento": True,
        "tiempo_declarado_h": "0.75",
        "significados": [{"posicion": 1, "significado_id": opcion("Significado", "Memoria y ancestros")}],
        "ingredientes": [
            {
                "numero": 1, "nombre": "Papa", "categoria_id": vegetal,
                "parte_id": next(item["id"] for item in partes_vegetales if item["valor"] == "Tubérculo"),
                "cantidad": "4", "indispensable_id": opcion("SiNo", "Sí"),
                "disponibilidad_id": opcion("Disponib", "Abundante"),
                "periodos": [
                    {"periodo_id": opcion("Meses", "Época de lluvias (octubre a mayo)")},
                    {"periodo_id": opcion("Meses", "Tiempo de cosecha – Inti Raymi (mayo a julio)")},
                ],
            },
            {
                "numero": 2, "nombre": "Queso fresco", "cantidad": "1 taza",
                "categoria_id": opcion("Categoria", "Lácteo / huevo"),
                "disponibilidad_id": opcion("Disponib", "Suficiente"),
                "periodos": [{"periodo_id": opcion("Meses", "Todo el año")}],
            },
        ],
        "pasos": [
            {"numero": 1, "descripcion": "Cocinar la papa hasta que esté suave.", "tiempo_min": 30, "ingredientes": [1]},
            {"numero": 2, "descripcion": "Mezclar la papa cocida con el queso y servir.", "tiempo_min": 10,
             "ingredientes": [1, 2]},
        ],
    }
    incompatible = copy.deepcopy(editada)
    incompatible["ingredientes"][0]["parte_id"] = partes_animales[0]["id"]
    error = pedir(ruta, metodo="PUT", cuerpo=incompatible, estado=422)
    assert "ingredientes.0.parte_id" in error["detail"] and pedir(ruta) == ficha
    guardada = pedir(ruta, metodo="PUT", cuerpo=editada)
    assert pedir(ruta) == guardada
    assert guardada["pasos"][1]["ingredientes"] == [1, 2]
    assert len(guardada["ingredientes"][0]["periodos"]) == 2
    assert guardada["rol_otro"] == editada["rol_otro"]
    conflicto = pedir("/fichas", metodo="POST", cuerpo=inicial, estado=409)
    assert "codigo" in conflicto["detail"]

    completa = pedir(ruta, metodo="PUT", cuerpo={**editada, "estado": "COMPLETA"})
    assert pedir(ruta) == completa and completa["estado"] == "COMPLETA"
    [encontrada] = pedir(f"/fichas?q={CODIGO}")
    assert encontrada["id"] == completa["id"]
    resumen = pedir(ruta + "/resumen")
    assert resumen == completa["resumen"]
    assert resumen["total_ingredientes"] == 2 and resumen["indispensables"] == 1
    assert resumen["abundante"] == 1 and resumen["suficiente"] == 1
    assert resumen["total_pasos"] == 2 and float(resumen["tiempo_total_min"]) == 40
    assert float(resumen["tiempo_declarado_h"]) == 0.75
    assert resumen["significado_principal"] == "Memoria y ancestros"
    print(f"Comprobaciones API correctas. {CODIGO} disponible en /fichas/{completa['id']}.")


if __name__ == "__main__":
    main()
