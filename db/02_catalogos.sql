-- 33 listas y 371 opciones literales, extraídas de la hoja Listas.

BEGIN;

INSERT INTO catalogo (codigo,columna_excel) VALUES
('SiNo','A'),
('Comunidad','B'),
('Sexo','C'),
('Edad','D'),
('Rol','E'),
('Idioma','F'),
('Aprendio','G'),
('Piso','H'),
('TipoPlato','I'),
('Ocasion','J'),
('Frecuencia','K'),
('Significado','L'),
('Categoria','M'),
('CatAnimal','N'),
('Obtencion','O'),
('Meses','P'),
('ComoCome','Q'),
('ComoSirve','R'),
('OrdenServicio','S'),
('ComidaDia','T'),
('Significado3','U'),
('ValorEnerg','V'),
('Disponib','W'),
('PrevProc','X'),
('Parte','Y'),
('QuienPrepara','Z'),
('Tecnica','AA'),
('TecnicaLocal','AB'),
('ParteAnimal','AC'),
('Unidad','AD'),
('Utensilio','AE'),
('Equipo','AF'),
('Responsable','AG');

-- Listas: SiNo, A2:A3
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('SiNo','Sí',1),
('SiNo','No',2);

-- Listas: Comunidad, B2:B7
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Comunidad','Angochagua',1),
('Comunidad','Cochas',2),
('Comunidad','El Chilco',3),
('Comunidad','La Magdalena',4),
('Comunidad','La Rinconada',5),
('Comunidad','Zuleta',6);

-- Listas: Sexo, C2:C4
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Sexo','Mujer',1),
('Sexo','Hombre',2),
('Sexo','Otro / prefiere no decir',3);

-- Listas: Edad, D2:D4
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Edad','20 – 40 años',1),
('Edad','41 – 60 años',2),
('Edad','Más de 60 años',3);

-- Listas: Rol, E2:E10
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Rol','Cocinera/o del hogar',1),
('Rol','Abuela/o – sabia/o',2),
('Rol','Prioste / organizador de fiesta',3),
('Rol','Yachak / curandera/o',4),
('Rol','Agricultor/a',5),
('Rol','Comerciante',6),
('Rol','Mama cocinera',7),
('Rol','Taita cocinero',8),
('Rol','Otro',9);

-- Listas: Idioma, F2:F5
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Idioma','Kichwa',1),
('Idioma','Español',2),
('Idioma','Kichwa y español',3),
('Idioma','Otro',4);

-- Listas: Aprendio, G2:G11
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Aprendio','Padres (madre / padre)',1),
('Aprendio','Abuelos o bisabuelos',2),
('Aprendio','Tías o tíos',3),
('Aprendio','Hermanos o primos',4),
('Aprendio','Familia política (suegros, cuñados, cónyuge)',5),
('Aprendio','Persona mayor de la comunidad',6),
('Aprendio','Cocinera/o tradicional',7),
('Aprendio','Amiga/o o vecina/o',8),
('Aprendio','Aprendió observando o practicando por cuenta propia',9),
('Aprendio','No recuerda',10);

-- Listas: Piso, H2:H6
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Piso','Valle cálido (<2000 m)',1),
('Piso','Valle templado (2000–2800 m)',2),
('Piso','Zona de cultivo andino (2800–3500 m)',3),
('Piso','Páramo (>3500 m)',4),
('Piso','Varios pisos',5);

-- Listas: TipoPlato, I2:I9
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('TipoPlato','Sopa / locro',1),
('TipoPlato','Colada / mazamorra',2),
('TipoPlato','Bebida / chicha',3),
('TipoPlato','Plato principal',4),
('TipoPlato','Acompañante (mote, tostado…)',5),
('TipoPlato','Pan / masa',6),
('TipoPlato','Postre / dulce',7),
('TipoPlato','Otro',8);

-- Listas: Ocasion, J2:J21
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Ocasion','Kuya Raymi',1),
('Ocasion','Capac Raymi',2),
('Ocasion','Pawkar Raymi',3),
('Ocasion','Inti Raymi',4),
('Ocasion','Difuntos (Aya Markay)',5),
('Ocasion','Semana Santa',6),
('Ocasion','Navidad',7),
('Ocasion','Fiesta patronal',8),
('Ocasion','Minga',9),
('Ocasion','Trabajo comunitario',10),
('Ocasion','Pedida de mano',11),
('Ocasion','Matrimonio',12),
('Ocasion','Bautizo / nacimiento',13),
('Ocasion','Velorio / funeral',14),
('Ocasion','Posparto',15),
('Ocasion','Enfermedad / curación',16),
('Ocasion','Visita / hospitalidad',17),
('Ocasion','Cotidiano',18),
('Ocasion','Para todas las ocasiones',19),
('Ocasion','Otro',20);

-- Listas: Frecuencia, K2:K7
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Frecuencia','Diaria',1),
('Frecuencia','Semanal',2),
('Frecuencia','Mensual',3),
('Frecuencia','Solo en fiestas / ocasiones',4),
('Frecuencia','Una vez al año',5),
('Frecuencia','Ya casi no se prepara',6);

-- Listas: Significado, L2:L9
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Significado','Identidad',1),
('Significado','Memoria y ancestros',2),
('Significado','Sagrado o ritual',3),
('Significado','Reciprocidad y unión',4),
('Significado','Celebración',5),
('Significado','Salud y cuidado',6),
('Significado','Transmisión',7),
('Significado','Prestigio y estatus',8);

-- Listas: Categoria, M2:M24
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Categoria','Cereal / grano',1),
('Categoria','Leguminosa',2),
('Categoria','Tubérculo / raíz',3),
('Categoria','Hortaliza',4),
('Categoria','Fruta',5),
('Categoria','Hierba aromática / medicinal',6),
('Categoria','Especia / condimento',7),
('Categoria','Carne / animal',8),
('Categoria','Bovino (res)',9),
('Categoria','Porcino (cerdo)',10),
('Categoria','Ovino (borrego)',11),
('Categoria','Caprino (chivo)',12),
('Categoria','Cuy',13),
('Categoria','Conejo',14),
('Categoria','Ave de corral (gallina, pollo)',15),
('Categoria','Pato / pavo',16),
('Categoria','Pescado (trucha, tilapia)',17),
('Categoria','Camélido (llama, alpaca)',18),
('Categoria','Lácteo / huevo',19),
('Categoria','Grasa',20),
('Categoria','Endulzante',21),
('Categoria','Agua / líquido',22),
('Categoria','Otro',23);

-- Listas: CatAnimal, N2:N13
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('CatAnimal','Carne / animal',1),
('CatAnimal','Bovino (res)',2),
('CatAnimal','Porcino (cerdo)',3),
('CatAnimal','Ovino (borrego)',4),
('CatAnimal','Caprino (chivo)',5),
('CatAnimal','Cuy',6),
('CatAnimal','Conejo',7),
('CatAnimal','Ave de corral (gallina, pollo)',8),
('CatAnimal','Pato / pavo',9),
('CatAnimal','Pescado (trucha, tilapia)',10),
('CatAnimal','Camélido (llama, alpaca)',11),
('CatAnimal','Lácteo / huevo',12);

-- Listas: Obtencion, O2:O8
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Obtencion','Cultivo propio',1),
('Obtencion','Recolección silvestre',2),
('Obtencion','Crianza propia',3),
('Obtencion','Trueque / intercambio',4),
('Obtencion','Regalo',5),
('Obtencion','Reciprocidad (ranti ranti)',6),
('Obtencion','Compra',7);

-- Listas: Meses, P2:P22
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Meses','Todo el año',1),
('Meses','Tiempo de siembra – Kuya Raymi (septiembre a noviembre)',2),
('Meses','Tiempo de deshierbe y aporque – Capac Raymi (diciembre a enero)',3),
('Meses','Tiempo de florecimiento y granos tiernos – Pawkar Raymi (febrero a abril)',4),
('Meses','Tiempo de cosecha – Inti Raymi (mayo a julio)',5),
('Meses','Tiempo de descanso y preparación de la tierra (julio a agosto)',6),
('Meses','Época de lluvias (octubre a mayo)',7),
('Meses','Época seca / verano (junio a septiembre)',8),
('Meses','Enero – Kamay Killa',9),
('Meses','Febrero – Pawkar Waray',10),
('Meses','Marzo – Pacha Pukuy',11),
('Meses','Abril – Inka Raymi',12),
('Meses','Mayo – Aymuray',13),
('Meses','Junio – Inti Raymi',14),
('Meses','Julio – Chakra Kunakuy',15),
('Meses','Agosto – Chakra Yapuy',16),
('Meses','Septiembre – Kuya Raymi',17),
('Meses','Octubre – Uma Raymi',18),
('Meses','Noviembre – Aya Markay Killa',19),
('Meses','Diciembre – Capac Raymi',20),
('Meses','Otro (escriba cuál)',21);

-- Listas: ComoCome, Q2:Q13
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('ComoCome','Con la mano',1),
('ComoCome','Con cuchara',2),
('ComoCome','Con cuchara de palo',3),
('ComoCome','Con cubiertos (cuchara, tenedor, cuchillo)',4),
('ComoCome','Bebido en pilche, mate o jarro',5),
('ComoCome','En plato individual',6),
('ComoCome','De una misma fuente compartida',7),
('ComoCome','Sentados en el suelo, en pampamesa',8),
('ComoCome','Sentados a la mesa',9),
('ComoCome','En la chakra o en la minga',10),
('ComoCome','En el cementerio',11),
('ComoCome','Otro (escriba cuál)',12);

-- Listas: ComoSirve, R2:R9
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('ComoSirve','En pampamesa (sobre manteles en el suelo, comida compartida)',1),
('ComoSirve','En plato individual servido por la cocinera / el cocinero',2),
('ComoSirve','En fuente, batea u olla al centro para compartir',3),
('ComoSirve','Envuelto o sobre hoja (achira, maíz, plátano)',4),
('ComoSirve','En pilche, mate o pondo (bebidas)',5),
('ComoSirve','Directo de la olla de barro',6),
('ComoSirve','Para llevar (kukayu / fiambre)',7),
('ComoSirve','Otro (escriba cuál)',8);

-- Listas: OrdenServicio, S2:S9
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('OrdenServicio','Primero a los mayores',1),
('OrdenServicio','Primero a las autoridades o priostes',2),
('OrdenServicio','Primero al invitado o compadre (en abundancia, como respeto)',3),
('OrdenServicio','Primera porción a la Pachamama o a los difuntos',4),
('OrdenServicio','A todos por igual, al mismo tiempo',5),
('OrdenServicio','Primero a los hombres',6),
('OrdenServicio','Primero a los niños',7),
('OrdenServicio','Otro (escriba cuál)',8);

-- Listas: ComidaDia, T2:T10
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('ComidaDia','Madrugada, antes de salir a la chakra (colada, café)',1),
('ComidaDia','Desayuno',2),
('ComidaDia','Media mañana / kukayu en la chakra o la minga',3),
('ComidaDia','Almuerzo',4),
('ComidaDia','Media tarde / café de la tarde',5),
('ComidaDia','Merienda',6),
('ComidaDia','Cena',7),
('ComidaDia','En la fiesta, a cualquier hora',8),
('ComidaDia','Otro (escriba cuál)',9);

-- Listas: Significado3, U2:U3
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Significado3','Caliente',1),
('Significado3','Fresco',2);

-- Listas: ValorEnerg, V2:V5
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('ValorEnerg','Hembra',1),
('ValorEnerg','Macho',2),
('ValorEnerg','Caliente',3),
('ValorEnerg','Fresco',4);

-- Listas: Disponib, W2:W6
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Disponib','Abundante',1),
('Disponib','Suficiente',2),
('Disponib','Escasa',3),
('Disponib','Muy escasa / en riesgo',4),
('Disponib','Ya no se encuentra',5);

-- Listas: PrevProc, X2:X13
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('PrevProc','Ninguno (fresco)',1),
('PrevProc','Germinado',2),
('PrevProc','Secado al sol',3),
('PrevProc','Tostado',4),
('PrevProc','Molido',5),
('PrevProc','Remojado',6),
('PrevProc','Fermentado',7),
('PrevProc','Cocido / pelado (mote)',8),
('PrevProc','Ahumado',9),
('PrevProc','Refrigerado',10),
('PrevProc','Congelado',11),
('PrevProc','Otro',12);

-- Listas: Parte, Y2:Y17
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Parte','Raíz',1),
('Parte','Tubérculo',2),
('Parte','Rizoma o bulbo',3),
('Parte','Tallo',4),
('Parte','Hoja',5),
('Parte','Flor',6),
('Parte','Fruto',7),
('Parte','Semilla o grano',8),
('Parte','Mazorca / choclo',9),
('Parte','Vaina',10),
('Parte','Brote o cogollo',11),
('Parte','Corteza',12),
('Parte','Planta entera',13),
('Parte','Grasa vegetal',14),
('Parte','No aplica (ingrediente animal o mineral)',15),
('Parte','Otro',16);

-- Listas: QuienPrepara, Z2:Z14
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('QuienPrepara','La / el informante',1),
('QuienPrepara','Padres (madre / padre)',2),
('QuienPrepara','Abuelos o bisabuelos',3),
('QuienPrepara','Tías o tíos',4),
('QuienPrepara','Hermanos o primos',5),
('QuienPrepara','Hijas o hijos',6),
('QuienPrepara','Familia política (suegros, cuñados, cónyuge)',7),
('QuienPrepara','Persona mayor de la comunidad',8),
('QuienPrepara','Cocinera/o tradicional',9),
('QuienPrepara','Amiga/o o vecina/o',10),
('QuienPrepara','Toda la familia',11),
('QuienPrepara','Grupo comunitario / priostes',12),
('QuienPrepara','Otro',13);

-- Listas: Tecnica, AA2:AA21
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Tecnica','Hervir / cocer en agua',1),
('Tecnica','Cocer al vapor',2),
('Tecnica','Asar a la brasa',3),
('Tecnica','Asar a la parrilla',4),
('Tecnica','Hornear',5),
('Tecnica','Freír',6),
('Tecnica','Sofreír / refrito',7),
('Tecnica','Guisar / estofar',8),
('Tecnica','Tostar',9),
('Tecnica','Moler',10),
('Tecnica','Cernir / tamizar',11),
('Tecnica','Remojar',12),
('Tecnica','Pelar',13),
('Tecnica','Picar / cortar',14),
('Tecnica','Licuar / majar',15),
('Tecnica','Amasar',16),
('Tecnica','Envolver',17),
('Tecnica','Fermentar',18),
('Tecnica','Reducir / espesar',19),
('Tecnica','Otro',20);

-- Listas: TecnicaLocal, AB2:AB20
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('TecnicaLocal','Tostado en tiesto (kamcha)',1),
('TecnicaLocal','Molienda en piedra o batán',2),
('TecnicaLocal','Pelado de maíz con ceniza o cal (mote pelado)',3),
('TecnicaLocal','Mote cocido en olla de barro',4),
('TecnicaLocal','Chuchuca (maíz tierno cocido y secado al sol)',5),
('TecnicaLocal','Germinado de maíz para jora',6),
('TecnicaLocal','Fermentación de chicha (aswa) en pondo',7),
('TecnicaLocal','Desamargado del chocho en agua corriente',8),
('TecnicaLocal','Soleado o endulzado de ocas al sol',9),
('TecnicaLocal','Secado o deshidratado al sol',10),
('TecnicaLocal','Cocción en horno de tierra (pampa / huatia)',11),
('TecnicaLocal','Envuelto en hoja de achira, maíz o plátano (humitas, tamales)',12),
('TecnicaLocal','Asado de cuy al carbón con vara',13),
('TecnicaLocal','Fritada en paila de bronce (cocción en su propia grasa)',14),
('TecnicaLocal','Hornado en horno de leña',15),
('TecnicaLocal','Ahumado al fogón',16),
('TecnicaLocal','Colada o mazamorra espesada con harina de granos',17),
('TecnicaLocal','Cocción lenta a leña en olla de barro',18),
('TecnicaLocal','Otro (escriba cuál)',19);

-- Listas: ParteAnimal, AC2:AC39
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('ParteAnimal','Carne',1),
('ParteAnimal','Piel / cuero (cuerito)',2),
('ParteAnimal','Pelo',3),
('ParteAnimal','Sangre',4),
('ParteAnimal','Patas',5),
('ParteAnimal','Vísceras / menudencia',6),
('ParteAnimal','Criadillas / testículos',7),
('ParteAnimal','Ojos',8),
('ParteAnimal','Sesos',9),
('ParteAnimal','Cabeza',10),
('ParteAnimal','Lengua',11),
('ParteAnimal','Orejas',12),
('ParteAnimal','Hocico / trompa',13),
('ParteAnimal','Cuello / pescuezo',14),
('ParteAnimal','Costillas',15),
('ParteAnimal','Lomo',16),
('ParteAnimal','Pierna',17),
('ParteAnimal','Brazuelo / paleta',18),
('ParteAnimal','Pechuga',19),
('ParteAnimal','Alas',20),
('ParteAnimal','Huesos',21),
('ParteAnimal','Tuétano / médula',22),
('ParteAnimal','Cartílago',23),
('ParteAnimal','Grasa animal (manteca, chicharrón)',24),
('ParteAnimal','Panza / mondongo',25),
('ParteAnimal','Tripas / intestinos',26),
('ParteAnimal','Hígado',27),
('ParteAnimal','Corazón',28),
('ParteAnimal','Riñones',29),
('ParteAnimal','Pulmones (bofe)',30),
('ParteAnimal','Bazo',31),
('ParteAnimal','Mollejas',32),
('ParteAnimal','Ubre',33),
('ParteAnimal','Rabo / cola',34),
('ParteAnimal','Animal entero (cuy, ave)',35),
('ParteAnimal','Leche',36),
('ParteAnimal','Huevo',37),
('ParteAnimal','Otro',38);

-- Listas: Unidad, AD2:AD18
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Unidad','Gramos (g)',1),
('Unidad','Kilogramos (kg)',2),
('Unidad','Libras (lb)',3),
('Unidad','Onzas (oz)',4),
('Unidad','Arroba',5),
('Unidad','Mililitros (ml)',6),
('Unidad','Litros (l)',7),
('Unidad','Taza',8),
('Unidad','Cucharada',9),
('Unidad','Cucharadita',10),
('Unidad','Pizca',11),
('Unidad','Puñado',12),
('Unidad','Atado / manojo',13),
('Unidad','Unidad / pieza',14),
('Unidad','Medida local (mate, pilche, jarro)',15),
('Unidad','Al gusto',16),
('Unidad','Otro',17);

-- Listas: Utensilio, AE2:AE17
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Utensilio','Olla de barro',1),
('Utensilio','Tiesto',2),
('Utensilio','Piedra de moler (kutana)',3),
('Utensilio','Batán',4),
('Utensilio','Molino de mano',5),
('Utensilio','Cedazo o cernidor',6),
('Utensilio','Cuchara de palo',7),
('Utensilio','Batea de madera',8),
('Utensilio','Olla de metal',9),
('Utensilio','Olla de presión',10),
('Utensilio','Paila de bronce',11),
('Utensilio','Pondo / pilche',12),
('Utensilio','Cuchillo',13),
('Utensilio','Tabla de picar',14),
('Utensilio','Mortero',15),
('Utensilio','Otro (escriba cuál)',16);

-- Listas: Equipo, AF2:AF19
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Equipo','Fogón de leña',1),
('Equipo','Horno de leña',2),
('Equipo','Cocina a gas',3),
('Equipo','Cocina de inducción',4),
('Equipo','Cocina eléctrica',5),
('Equipo','Horno a gas',6),
('Equipo','Horno eléctrico',7),
('Equipo','Microondas',8),
('Equipo','Licuadora',9),
('Equipo','Batidora',10),
('Equipo','Procesador de alimentos',11),
('Equipo','Molino eléctrico',12),
('Equipo','Refrigeradora',13),
('Equipo','Congelador',14),
('Equipo','Olla arrocera',15),
('Equipo','Freidora de aire',16),
('Equipo','Ninguno',17),
('Equipo','Otro (escriba cuál)',18);

-- Listas: Responsable, AG2:AG8
INSERT INTO opcion_catalogo (catalogo_codigo,valor,orden) VALUES
('Responsable','Mujer adulta',1),
('Responsable','Hombre adulto',2),
('Responsable','Abuela / abuelo',3),
('Responsable','Jóvenes',4),
('Responsable','Niñas / niños',5),
('Responsable','Toda la familia',6),
('Responsable','Grupo comunitario',7);

-- Reproduce exactamente la bifurcación IF(COUNTIF(CatAnimal,...),PartesAnimal,PartesVegetal).
INSERT INTO categoria_parte (categoria_id,parte_id)
SELECT c.id,p.id FROM opcion_catalogo c CROSS JOIN opcion_catalogo p
WHERE c.catalogo_codigo='Categoria' AND p.catalogo_codigo = CASE WHEN EXISTS (
 SELECT 1 FROM opcion_catalogo a WHERE a.catalogo_codigo='CatAnimal' AND a.valor=c.valor
) THEN 'ParteAnimal' ELSE 'Parte' END;
COMMIT;
