-- Derivado del modelo ER en docs/modelo_er.mmd. Ejecutar en una base vacía.

BEGIN;

CREATE TABLE catalogo (
    codigo text PRIMARY KEY,
    columna_excel text NOT NULL UNIQUE
);

CREATE TABLE opcion_catalogo (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    catalogo_codigo text NOT NULL,
    valor text NOT NULL,
    orden integer NOT NULL CHECK (orden > 0),
    UNIQUE (catalogo_codigo, valor),
    UNIQUE (catalogo_codigo, orden),
    FOREIGN KEY (catalogo_codigo) REFERENCES catalogo (codigo)
);

CREATE TABLE categoria_parte (
    categoria_id bigint NOT NULL,
    parte_id bigint NOT NULL,
    PRIMARY KEY (categoria_id, parte_id),
    FOREIGN KEY (categoria_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (parte_id) REFERENCES opcion_catalogo (id)
);

CREATE TABLE ficha (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    estado text NOT NULL DEFAULT 'BORRADOR' CHECK (estado IN ('BORRADOR','COMPLETA')),
    codigo text UNIQUE,
    fecha_registro date,
    comunidad_id bigint,
    comunidad_otro text,
    latitud numeric CHECK (latitud BETWEEN -90 AND 90),
    longitud numeric CHECK (longitud BETWEEN -180 AND 180),
    altitud_m numeric,
    informante text,
    edad_id bigint,
    edad_otro text,
    sexo_id bigint,
    sexo_otro text,
    rol_id bigint,
    rol_otro text,
    idioma_id bigint,
    idioma_otro text,
    anios_preparando integer CHECK (anios_preparando >= 0),
    aprendio_id bigint,
    aprendio_otro text,
    relato_aprendizaje text,
    plato text,
    plato_local text,
    tipo_plato_id bigint,
    tipo_plato_otro text,
    ocasion_id bigint,
    ocasion_otro text,
    frecuencia_id bigint,
    frecuencia_otro text,
    motivo_desuso text,
    tiempo_declarado_h numeric CHECK (tiempo_declarado_h >= 0),
    quien_prepara_id bigint,
    quien_prepara_otro text,
    como_come_id bigint,
    como_come_otro text,
    como_sirve_id bigint,
    como_sirve_otro text,
    orden_servicio_id bigint,
    orden_servicio_otro text,
    comida_dia_id bigint,
    comida_dia_otro text,
    consentimiento boolean,
    FOREIGN KEY (comunidad_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (edad_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (sexo_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (rol_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (idioma_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (aprendio_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (tipo_plato_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (ocasion_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (frecuencia_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (quien_prepara_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (como_come_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (como_sirve_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (orden_servicio_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (comida_dia_id) REFERENCES opcion_catalogo (id),
    CHECK ((latitud IS NULL) = (longitud IS NULL))
);

CREATE TABLE ficha_significado (
    ficha_id bigint NOT NULL,
    posicion smallint NOT NULL CHECK (posicion BETWEEN 1 AND 3),
    significado_id bigint,
    significado_otro text,
    FOREIGN KEY (significado_id) REFERENCES opcion_catalogo (id),
    PRIMARY KEY (ficha_id, posicion),
    FOREIGN KEY (ficha_id) REFERENCES ficha (id) ON DELETE CASCADE
);

CREATE TABLE ingrediente (
    ficha_id bigint NOT NULL,
    numero smallint NOT NULL CHECK (numero BETWEEN 1 AND 40),
    nombre text,
    nombre_local text,
    nombre_cientifico text,
    categoria_id bigint,
    categoria_otro text,
    valor_energetico_id bigint,
    valor_energetico_otro text,
    parte_id bigint,
    parte_otro text,
    unidad_id bigint,
    unidad_otro text,
    cantidad text,
    procesamiento_id bigint,
    procesamiento_otro text,
    indispensable_id bigint,
    indispensable_otro text,
    obtencion_id bigint,
    obtencion_otro text,
    disponibilidad_id bigint,
    disponibilidad_otro text,
    PRIMARY KEY (ficha_id, numero),
    FOREIGN KEY (ficha_id) REFERENCES ficha (id) ON DELETE CASCADE,
    FOREIGN KEY (categoria_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (valor_energetico_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (parte_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (unidad_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (procesamiento_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (indispensable_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (obtencion_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (disponibilidad_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (categoria_id, parte_id) REFERENCES categoria_parte (categoria_id, parte_id),
    CHECK (parte_id IS NULL OR categoria_id IS NOT NULL)
);

CREATE TABLE ingrediente_periodo (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ficha_id bigint NOT NULL,
    ingrediente_numero smallint NOT NULL,
    periodo_id bigint,
    periodo_otro text,
    FOREIGN KEY (periodo_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (ficha_id, ingrediente_numero) REFERENCES ingrediente (ficha_id, numero) ON DELETE CASCADE,
    CHECK (periodo_id IS NOT NULL OR periodo_otro IS NOT NULL)
);

CREATE TABLE paso (
    ficha_id bigint NOT NULL,
    numero smallint NOT NULL CHECK (numero BETWEEN 1 AND 25),
    descripcion text,
    tecnica_id bigint,
    tecnica_otro text,
    tecnica_local_id bigint,
    tecnica_local_otro text,
    utensilio_id bigint,
    utensilio_otro text,
    equipo_id bigint,
    equipo_otro text,
    tiempo_min numeric CHECK (tiempo_min >= 0),
    responsable_id bigint,
    responsable_otro text,
    gesto_ritual text,
    evidencia text,
    PRIMARY KEY (ficha_id, numero),
    FOREIGN KEY (ficha_id) REFERENCES ficha (id) ON DELETE CASCADE,
    FOREIGN KEY (tecnica_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (tecnica_local_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (utensilio_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (equipo_id) REFERENCES opcion_catalogo (id),
    FOREIGN KEY (responsable_id) REFERENCES opcion_catalogo (id)
);

CREATE TABLE paso_ingrediente (
    ficha_id bigint NOT NULL,
    paso_numero smallint NOT NULL,
    ingrediente_numero smallint NOT NULL,
    PRIMARY KEY (ficha_id, paso_numero, ingrediente_numero),
    FOREIGN KEY (ficha_id, paso_numero) REFERENCES paso (ficha_id, numero) ON DELETE CASCADE,
    FOREIGN KEY (ficha_id, ingrediente_numero) REFERENCES ingrediente (ficha_id, numero) ON DELETE CASCADE
);

-- Las FK comprueban existencia; esta función comprueba pertenencia a la lista.
CREATE FUNCTION validar_opcion(p_id bigint, p_otro text, p_catalogo text) RETURNS void LANGUAGE plpgsql AS $$
DECLARE v_catalogo text; v_valor text;
BEGIN
    IF p_otro IS NOT NULL AND btrim(p_otro) = '' THEN RAISE EXCEPTION 'Respuesta libre vacía'; END IF;
    IF p_id IS NULL THEN RETURN; END IF;
    SELECT catalogo_codigo, valor INTO v_catalogo, v_valor FROM opcion_catalogo WHERE id = p_id;
    IF NOT FOUND OR (p_catalogo = '@parte' AND v_catalogo NOT IN ('Parte','ParteAnimal')) OR (p_catalogo <> '@parte' AND v_catalogo <> p_catalogo) THEN
        RAISE EXCEPTION 'Opción % no pertenece a %', p_id, p_catalogo;
    END IF;
    IF p_otro IS NOT NULL AND v_valor NOT IN ('Otro','Otro (escriba cuál)') THEN
        RAISE EXCEPTION 'La respuesta libre no corresponde a la opción seleccionada';
    END IF;
END; $$;


CREATE FUNCTION validar_ficha() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    PERFORM validar_opcion(NEW.comunidad_id, NEW.comunidad_otro, 'Comunidad');
    PERFORM validar_opcion(NEW.edad_id, NEW.edad_otro, 'Edad');
    PERFORM validar_opcion(NEW.sexo_id, NEW.sexo_otro, 'Sexo');
    PERFORM validar_opcion(NEW.rol_id, NEW.rol_otro, 'Rol');
    PERFORM validar_opcion(NEW.idioma_id, NEW.idioma_otro, 'Idioma');
    PERFORM validar_opcion(NEW.aprendio_id, NEW.aprendio_otro, 'Aprendio');
    PERFORM validar_opcion(NEW.tipo_plato_id, NEW.tipo_plato_otro, 'TipoPlato');
    PERFORM validar_opcion(NEW.ocasion_id, NEW.ocasion_otro, 'Ocasion');
    PERFORM validar_opcion(NEW.frecuencia_id, NEW.frecuencia_otro, 'Frecuencia');
    PERFORM validar_opcion(NEW.quien_prepara_id, NEW.quien_prepara_otro, 'QuienPrepara');
    PERFORM validar_opcion(NEW.como_come_id, NEW.como_come_otro, 'ComoCome');
    PERFORM validar_opcion(NEW.como_sirve_id, NEW.como_sirve_otro, 'ComoSirve');
    PERFORM validar_opcion(NEW.orden_servicio_id, NEW.orden_servicio_otro, 'OrdenServicio');
    PERFORM validar_opcion(NEW.comida_dia_id, NEW.comida_dia_otro, 'ComidaDia');
    RETURN NEW;
END; $$;
CREATE TRIGGER tr_validar_ficha BEFORE INSERT OR UPDATE ON ficha FOR EACH ROW EXECUTE FUNCTION validar_ficha();

CREATE FUNCTION validar_ficha_significado() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    PERFORM validar_opcion(NEW.significado_id, NEW.significado_otro, CASE WHEN NEW.posicion = 3 THEN 'Significado3' ELSE 'Significado' END);
    RETURN NEW;
END; $$;
CREATE TRIGGER tr_validar_ficha_significado BEFORE INSERT OR UPDATE ON ficha_significado FOR EACH ROW EXECUTE FUNCTION validar_ficha_significado();

CREATE FUNCTION validar_ingrediente() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    PERFORM validar_opcion(NEW.categoria_id, NEW.categoria_otro, 'Categoria');
    PERFORM validar_opcion(NEW.valor_energetico_id, NEW.valor_energetico_otro, 'ValorEnerg');
    PERFORM validar_opcion(NEW.parte_id, NEW.parte_otro, '@parte');
    PERFORM validar_opcion(NEW.unidad_id, NEW.unidad_otro, 'Unidad');
    PERFORM validar_opcion(NEW.procesamiento_id, NEW.procesamiento_otro, 'PrevProc');
    PERFORM validar_opcion(NEW.indispensable_id, NEW.indispensable_otro, 'SiNo');
    PERFORM validar_opcion(NEW.obtencion_id, NEW.obtencion_otro, 'Obtencion');
    PERFORM validar_opcion(NEW.disponibilidad_id, NEW.disponibilidad_otro, 'Disponib');
    RETURN NEW;
END; $$;
CREATE TRIGGER tr_validar_ingrediente BEFORE INSERT OR UPDATE ON ingrediente FOR EACH ROW EXECUTE FUNCTION validar_ingrediente();

CREATE FUNCTION validar_ingrediente_periodo() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    PERFORM validar_opcion(NEW.periodo_id, NEW.periodo_otro, 'Meses');
    RETURN NEW;
END; $$;
CREATE TRIGGER tr_validar_ingrediente_periodo BEFORE INSERT OR UPDATE ON ingrediente_periodo FOR EACH ROW EXECUTE FUNCTION validar_ingrediente_periodo();

CREATE FUNCTION validar_paso() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    PERFORM validar_opcion(NEW.tecnica_id, NEW.tecnica_otro, 'Tecnica');
    PERFORM validar_opcion(NEW.tecnica_local_id, NEW.tecnica_local_otro, 'TecnicaLocal');
    PERFORM validar_opcion(NEW.utensilio_id, NEW.utensilio_otro, 'Utensilio');
    PERFORM validar_opcion(NEW.equipo_id, NEW.equipo_otro, 'Equipo');
    PERFORM validar_opcion(NEW.responsable_id, NEW.responsable_otro, 'Responsable');
    RETURN NEW;
END; $$;
CREATE TRIGGER tr_validar_paso BEFORE INSERT OR UPDATE ON paso FOR EACH ROW EXECUTE FUNCTION validar_paso();

-- Catálogos de la PoC son datos de referencia, no editables por el usuario.
CREATE UNIQUE INDEX uq_periodo_opcion ON ingrediente_periodo (ficha_id, ingrediente_numero, periodo_id, COALESCE(periodo_otro,'')) WHERE periodo_id IS NOT NULL;
CREATE UNIQUE INDEX uq_periodo_libre ON ingrediente_periodo (ficha_id, ingrediente_numero, periodo_otro) WHERE periodo_id IS NULL;
CREATE VIEW resumen_ficha AS
SELECT f.id AS ficha_id, f.codigo, f.plato, COALESCE(f.comunidad_otro, co.valor) AS comunidad,
       (SELECT COALESCE(s.significado_otro, o.valor) FROM ficha_significado s LEFT JOIN opcion_catalogo o ON o.id=s.significado_id WHERE s.ficha_id=f.id AND s.posicion=1) AS significado_principal,
       i.total_ingredientes, i.indispensables, i.abundante, i.suficiente, i.escasa, i.muy_escasa, i.no_se_encuentra,
       p.total_pasos, p.tiempo_total_min, p.tiempo_total_min / 60.0 AS tiempo_total_h, f.tiempo_declarado_h
FROM ficha f LEFT JOIN opcion_catalogo co ON co.id=f.comunidad_id
CROSS JOIN LATERAL (
 SELECT count(*) FILTER (WHERE NULLIF(btrim(g.nombre),'') IS NOT NULL) AS total_ingredientes,
 count(*) FILTER (WHERE si.valor='Sí') AS indispensables,
 count(*) FILTER (WHERE di.valor='Abundante') AS abundante,
 count(*) FILTER (WHERE di.valor='Suficiente') AS suficiente,
 count(*) FILTER (WHERE di.valor='Escasa') AS escasa,
 count(*) FILTER (WHERE di.valor='Muy escasa / en riesgo') AS muy_escasa,
 count(*) FILTER (WHERE di.valor='Ya no se encuentra') AS no_se_encuentra
 FROM ingrediente g LEFT JOIN opcion_catalogo si ON si.id=g.indispensable_id LEFT JOIN opcion_catalogo di ON di.id=g.disponibilidad_id WHERE g.ficha_id=f.id
) i
CROSS JOIN LATERAL (
 SELECT count(*) FILTER (WHERE NULLIF(btrim(descripcion),'') IS NOT NULL) AS total_pasos, COALESCE(sum(tiempo_min),0) AS tiempo_total_min FROM paso WHERE ficha_id=f.id
) p;
COMMIT;
