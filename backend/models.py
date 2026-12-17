from datetime import date
from decimal import Decimal
from typing import Annotated, Literal

from pydantic import BaseModel, ConfigDict, Field, StringConstraints

Texto = Annotated[str, StringConstraints(strip_whitespace=True)]
Id = Annotated[int, Field(gt=0, le=9223372036854775807)]
NumeroIngrediente = Annotated[int, Field(ge=1, le=40)]
NumeroPaso = Annotated[int, Field(ge=1, le=25)]
NoNegativo = Annotated[Decimal, Field(ge=0, allow_inf_nan=False)]


class Datos(BaseModel):
    model_config = ConfigDict(extra="forbid")


class Significado(Datos):
    posicion: Literal[1, 2, 3]
    significado_id: Id | None = None
    significado_otro: Texto | None = None


class Periodo(Datos):
    periodo_id: Id | None = None
    periodo_otro: Texto | None = None


class Ingrediente(Datos):
    numero: NumeroIngrediente
    nombre: Texto | None = None
    nombre_local: Texto | None = None
    nombre_cientifico: Texto | None = None
    categoria_id: Id | None = None
    categoria_otro: Texto | None = None
    valor_energetico_id: Id | None = None
    valor_energetico_otro: Texto | None = None
    parte_id: Id | None = None
    parte_otro: Texto | None = None
    unidad_id: Id | None = None
    unidad_otro: Texto | None = None
    cantidad: Texto | None = None
    procesamiento_id: Id | None = None
    procesamiento_otro: Texto | None = None
    indispensable_id: Id | None = None
    indispensable_otro: Texto | None = None
    obtencion_id: Id | None = None
    obtencion_otro: Texto | None = None
    disponibilidad_id: Id | None = None
    disponibilidad_otro: Texto | None = None
    periodos: list[Periodo] = Field(default_factory=list)


class Paso(Datos):
    numero: NumeroPaso
    descripcion: Texto | None = None
    tecnica_id: Id | None = None
    tecnica_otro: Texto | None = None
    tecnica_local_id: Id | None = None
    tecnica_local_otro: Texto | None = None
    utensilio_id: Id | None = None
    utensilio_otro: Texto | None = None
    equipo_id: Id | None = None
    equipo_otro: Texto | None = None
    tiempo_min: NoNegativo | None = None
    responsable_id: Id | None = None
    responsable_otro: Texto | None = None
    gesto_ritual: Texto | None = None
    evidencia: Texto | None = None
    ingredientes: list[NumeroIngrediente] = Field(default_factory=list, max_length=40)


class Ficha(Datos):
    estado: Literal["BORRADOR", "COMPLETA"] = "BORRADOR"
    codigo: Texto | None = None
    fecha_registro: date | None = None
    comunidad_id: Id | None = None
    comunidad_otro: Texto | None = None
    latitud: Annotated[Decimal, Field(ge=-90, le=90)] | None = None
    longitud: Annotated[Decimal, Field(ge=-180, le=180)] | None = None
    altitud_m: Annotated[Decimal, Field(allow_inf_nan=False)] | None = None
    informante: Texto | None = None
    edad_id: Id | None = None
    edad_otro: Texto | None = None
    sexo_id: Id | None = None
    sexo_otro: Texto | None = None
    rol_id: Id | None = None
    rol_otro: Texto | None = None
    idioma_id: Id | None = None
    idioma_otro: Texto | None = None
    anios_preparando: Annotated[int, Field(ge=0, le=2147483647)] | None = None
    aprendio_id: Id | None = None
    aprendio_otro: Texto | None = None
    relato_aprendizaje: Texto | None = None
    plato: Texto | None = None
    plato_local: Texto | None = None
    tipo_plato_id: Id | None = None
    tipo_plato_otro: Texto | None = None
    ocasion_id: Id | None = None
    ocasion_otro: Texto | None = None
    frecuencia_id: Id | None = None
    frecuencia_otro: Texto | None = None
    motivo_desuso: Texto | None = None
    tiempo_declarado_h: NoNegativo | None = None
    quien_prepara_id: Id | None = None
    quien_prepara_otro: Texto | None = None
    como_come_id: Id | None = None
    como_come_otro: Texto | None = None
    como_sirve_id: Id | None = None
    como_sirve_otro: Texto | None = None
    orden_servicio_id: Id | None = None
    orden_servicio_otro: Texto | None = None
    comida_dia_id: Id | None = None
    comida_dia_otro: Texto | None = None
    consentimiento: bool | None = None
    significados: list[Significado] = Field(default_factory=list, max_length=3)
    ingredientes: list[Ingrediente] = Field(default_factory=list, max_length=40)
    pasos: list[Paso] = Field(default_factory=list, max_length=25)
