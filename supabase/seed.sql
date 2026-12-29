-- =============================================================================
-- TriviaSCeleste — Seed del banco de preguntas (100% Sporting Cristal)
-- 6 temáticas (quizzes) x 25 preguntas = 150 preguntas.
-- Cada partida selecciona 10 preguntas aleatorias/rotativas del pool de 25 de la
-- temática elegida (ver app_private.seleccionar_preguntas_de_sala / iniciar_partida).
-- Generado a partir de banco_de_preguntas_y_especificaci_n_de_seeds_triviasceleste.md
-- =============================================================================

insert into public.quizzes (id, titulo, descripcion)
values
  ('11111111-1111-4111-8111-111111111111', 'Partidos Históricos', '25 preguntas sobre partidos emblemáticos de Sporting Cristal: finales, goleadas, remontadas y noches de Copa Libertadores.'),
  ('22222222-2222-4222-8222-222222222222', 'Jugadores Memorables', '25 preguntas sobre ídolos, goleadores y figuras históricas que marcaron la historia de Sporting Cristal.'),
  ('33333333-3333-4333-8333-333333333333', 'Goles Históricos', '25 preguntas sobre los goles más recordados de Sporting Cristal y sus autores.'),
  ('44444444-4444-4444-8444-444444444444', 'Títulos y Campañas', '25 preguntas sobre los campeonatos, entrenadores y campañas que construyeron la historia de Sporting Cristal.'),
  ('55555555-5555-4555-8555-555555555555', 'Libertadores / Torneos Internacionales', '25 preguntas sobre la Copa Libertadores, la Copa Sudamericana y otras competiciones internacionales de Sporting Cristal.'),
  ('66666666-6666-4666-8666-666666666666', 'Adivina el "¿Quién Soy?"', '25 preguntas de adivinanza para identificar a jugadores, entrenadores y figuras históricas de Sporting Cristal.')
on conflict (id) do update set
  titulo = excluded.titulo,
  descripcion = excluded.descripcion;

insert into public.preguntas (id, quiz_id, orden, enunciado, opciones, tiempo_seg)
values
-- T1.1
('11111111-1111-4111-8111-000000000001', '11111111-1111-4111-8111-111111111111', 1,
 '¿Con qué marcador derrotó Sporting Cristal a Racing Club en Lima por las semifinales de la Copa Libertadores 1997?',
 '["2-0","3-1","4-1","5-1"]'::jsonb, 20),

-- T1.2
('11111111-1111-4111-8111-000000000002', '11111111-1111-4111-8111-111111111111', 2,
 '¿En qué estadio disputó Sporting Cristal su primera final de la Copa Libertadores 1997 como local ante Cruzeiro?',
 '["Estadio San Martín de Porres","Estadio Nacional de Lima","Estadio Alejandro Villanueva","Estadio Monumental"]'::jsonb, 20),

-- T1.3
('11111111-1111-4111-8111-000000000003', '11111111-1111-4111-8111-111111111111', 3,
 '¿Cuál fue el marcador global con el que Sporting Cristal venció a Juan Aurich en el tercer partido definitorio de la final de 2014 en Trujillo?',
 '["2-1","3-2","4-3","1-0"]'::jsonb, 20),

-- T1.4
('11111111-1111-4111-8111-000000000004', '11111111-1111-4111-8111-111111111111', 4,
 '¿Qué rival enfrentó Sporting Cristal en el histórico 6-1 en Trujillo que le valió la clasificación a la final del Descentralizado 1996?',
 '["Carlos A. Mannucci","Deportivo Municipal","Atlético Torino","Alianza Atlético"]'::jsonb, 20),

-- T1.5
('11111111-1111-4111-8111-000000000005', '11111111-1111-4111-8111-111111111111', 5,
 '¿Cuál fue el marcador de la goleada de Sporting Cristal sobre Alianza Lima en la primera final nacional de 2018 en Matute?',
 '["3-0","4-1","2-0","5-2"]'::jsonb, 20),

-- T1.6
('11111111-1111-4111-8111-000000000006', '11111111-1111-4111-8111-111111111111', 6,
 '¿Contra qué equipo jugó Sporting Cristal en la recordada final de 2018 en el Estadio Nacional que terminó 3-0 a favor de los celestes?',
 '["FBC Melgar","Universitario de Deportes","Alianza Lima","Real Garcilaso"]'::jsonb, 20),

-- T1.7
('11111111-1111-4111-8111-000000000007', '11111111-1111-4111-8111-111111111111', 7,
 '¿Cómo terminó el partido de ida de la final de la Copa Libertadores 1997 entre Sporting Cristal y Cruzeiro en Lima?',
 '["0-0","1-0","0-1","1-1"]'::jsonb, 20),

-- T1.8
('11111111-1111-4111-8111-000000000008', '11111111-1111-4111-8111-111111111111', 8,
 '¿Qué equipo derrotó Sporting Cristal en la final de 2020 para consagrarse campeón en plena pandemia?',
 '["Sport Huancayo","Universitario de Deportes","Alianza Lima","Ayacucho FC"]'::jsonb, 20),

-- T1.9
('11111111-1111-4111-8111-000000000009', '11111111-1111-4111-8111-111111111111', 9,
 '¿Con qué marcador venció Sporting Cristal a Universitario en la ida de la final 2020?',
 '["1-0","2-1","3-1","2-0"]'::jsonb, 20),

-- T1.10
('11111111-1111-4111-8111-00000000000a', '11111111-1111-4111-8111-111111111111', 10,
 '¿Qué rival fue derrotado por Sporting Cristal en la definición del título nacional de 1991 por penales?',
 '["Universitario de Deportes","Sport Boys","Alianza Lima","FBC Melgar"]'::jsonb, 20),

-- T1.11
('11111111-1111-4111-8111-00000000000b', '11111111-1111-4111-8111-111111111111', 11,
 '¿En qué año se produjo el recordado 11-1 de Sporting Cristal ante Defensor Lima por el torneo local?',
 '["1992","1994","1996","1998"]'::jsonb, 20),

-- T1.12
('11111111-1111-4111-8111-00000000000c', '11111111-1111-4111-8111-111111111111', 12,
 '¿Cuál fue el resultado del partido en que Sporting Cristal eliminó a Nacional de Paraguay en la Fase 2 de la Libertadores 2023 en Lima?',
 '["3-1","4-1","5-1","4-0"]'::jsonb, 20),

-- T1.13
('11111111-1111-4111-8111-00000000000d', '11111111-1111-4111-8111-111111111111', 13,
 '¿A qué club venció Sporting Cristal en el Estadio Nacional para lograr la clasificación a fase de grupos de la Libertadores 2023 con gol agónico de Ignacio da Silva?',
 '["Huracán","Nacional de Paraguay","Always Ready","Barcelona SC"]'::jsonb, 20),

-- T1.14
('11111111-1111-4111-8111-00000000000e', '11111111-1111-4111-8111-111111111111', 14,
 '¿Qué marcador obtuvo Sporting Cristal ante FBC Melgar en el partido de vuelta de la final 2016 en el Estadio Nacional?',
 '["0-0","1-0","2-1","1-1"]'::jsonb, 20),

-- T1.15
('11111111-1111-4111-8111-00000000000f', '11111111-1111-4111-8111-111111111111', 15,
 '¿Con qué resultado ganó Sporting Cristal el partido de ida de la final 2012 ante Real Garcilaso en Cusco?',
 '["0-1","1-0","2-0","1-1"]'::jsonb, 20),

-- T1.16
('11111111-1111-4111-8111-000000000010', '11111111-1111-4111-8111-111111111111', 16,
 '¿En qué partido Sporting Cristal remontó un 0-2 para terminar venciendo 3-2 a Vélez Sarsfield en Lima en la Libertadores 1997?',
 '["Cuartos de final","Octavos de final","Fase de grupos","Semifinales"]'::jsonb, 20),

-- T1.17
('11111111-1111-4111-8111-000000000011', '11111111-1111-4111-8111-111111111111', 17,
 '¿Cuál fue el marcador final del partido entre Sporting Cristal y Bolívar en la Libertadores 1997 donde Cristal avanzó a semifinales?',
 '["2-0","3-0","3-1","1-0"]'::jsonb, 20),

-- T1.18
('11111111-1111-4111-8111-000000000012', '11111111-1111-4111-8111-111111111111', 18,
 '¿Qué club derrotó Sporting Cristal en el partido que inauguró oficialmente el Estadio San Martín de Porres (hoy Alberto Gallardo) en 1995?',
 '["Alianza Lima","Cienciano","Universitario","Deportivo Pesquero"]'::jsonb, 20),

-- T1.19
('11111111-1111-4111-8111-000000000013', '11111111-1111-4111-8111-111111111111', 19,
 '¿Con qué resultado venció Sporting Cristal a Cienciano en la inauguración del estadio de 1995?',
 '["4-0","5-0","6-0","3-0"]'::jsonb, 20),

-- T1.20
('11111111-1111-4111-8111-000000000014', '11111111-1111-4111-8111-111111111111', 20,
 '¿Qué equipo venció Sporting Cristal en el tercer partido extra de la final 2002?',
 '["Alianza Lima","Universitario de Deportes","Cienciano","Coronel Bolognesi"]'::jsonb, 20),

-- T1.21
('11111111-1111-4111-8111-000000000015', '11111111-1111-4111-8111-111111111111', 21,
 '¿En qué estadio se jugó el recordado triunfo de Sporting Cristal sobre Alianza Lima por 2-0 en la final única de 2005?',
 '["Estadio Nacional","Estadio Alejandro Villanueva","Estadio Mansiche","Estadio San Martín de Porres"]'::jsonb, 20),

-- T1.22
('11111111-1111-4111-8111-000000000016', '11111111-1111-4111-8111-111111111111', 22,
 '¿Con qué marcador terminó el partido de Sporting Cristal ante Alianza Lima en la final nacional de 2021 (ida)?',
 '["0-0","1-0 a favor de Alianza","1-0 a favor de Cristal","2-1 a favor de Alianza"]'::jsonb, 20),

-- T1.23
('11111111-1111-4111-8111-000000000017', '11111111-1111-4111-8111-111111111111', 23,
 '¿A qué equipo argentino venció Sporting Cristal 2-1 en Buenos Aires en la Copa Libertadores 2004?',
 '["Boca Juniors","River Plate","Rosario Central","San Lorenzo"]'::jsonb, 20),

-- T1.24
('11111111-1111-4111-8111-000000000018', '11111111-1111-4111-8111-111111111111', 24,
 '¿Qué equipo eliminó Sporting Cristal en la final de la Copa Bicentenario 2021?',
 '["Alianza Lima","Carlos A. Mannucci","Sport Boys","FBC Melgar"]'::jsonb, 20),

-- T1.25
('11111111-1111-4111-8111-000000000019', '11111111-1111-4111-8111-111111111111', 25,
 '¿Con qué resultado venció Sporting Cristal a Always Ready en Lima en la Libertadores 2024 (aunque no alcanzó en el global)?',
 '["2-1","3-1","4-1","3-0"]'::jsonb, 20),

-- T2.1
('22222222-2222-4222-8222-000000000001', '22222222-2222-4222-8222-222222222222', 1,
 '¿Quién es el máximo goleador histórico de Sporting Cristal en torneos oficiales?',
 '["Luis Alberto Bonnet","Jorge Soto","Julinho","Roberto Palacios"]'::jsonb, 20),

-- T2.2
('22222222-2222-4222-8222-000000000002', '22222222-2222-4222-8222-222222222222', 2,
 '¿Con qué dorsal se hizo inmortal Roberto "El Chorri" Palacios en Sporting Cristal?',
 '["7","8","10","11"]'::jsonb, 20),

-- T2.3
('22222222-2222-4222-8222-000000000003', '22222222-2222-4222-8222-222222222222', 3,
 '¿Qué futbolista es el jugador con más partidos disputados en la historia de Sporting Cristal?',
 '["Erick Delgado","Jorge Soto","Carlos Lobatón","Julinho"]'::jsonb, 20),

-- T2.4
('22222222-2222-4222-8222-000000000004', '22222222-2222-4222-8222-222222222222', 4,
 '¿Qué delantero argentino se convirtió en ídolo celeste tras ganar el bicampeonato 2002 y 2005 con sus goles?',
 '["Emanuel Herrera","Luis Alberto Bonnet","Sergio Leal","Alejandro Hohberg"]'::jsonb, 20),

-- T2.5
('22222222-2222-4222-8222-000000000005', '22222222-2222-4222-8222-222222222222', 5,
 '¿Cuál fue el nombre del arquero titular de Sporting Cristal durante la histórica campaña de la Libertadores 1997?',
 '["Miguel Miranda","Julio César Balerio","Erick Delgado","Óscar Ibáñez"]'::jsonb, 20),

-- T2.6
('22222222-2222-4222-8222-000000000006', '22222222-2222-4222-8222-222222222222', 6,
 '¿Qué delantero uruguayo rompió récords de goles en 2018 con la camiseta de Sporting Cristal?',
 '["Santiago Silva","Emanuel Herrera","Diego Ifrán","Gabriel Costa"]'::jsonb, 20),

-- T2.7
('22222222-2222-4222-8222-000000000007', '22222222-2222-4222-8222-222222222222', 7,
 '¿Cuántos goles anotó Emanuel Herrera en el Descentralizado 2018 con Sporting Cristal?',
 '["35","38","40","42"]'::jsonb, 20),

-- T2.8
('22222222-2222-4222-8222-000000000008', '22222222-2222-4222-8222-222222222222', 8,
 '¿Qué brasileño es recordado por su velocidad, regate y los goles en el tricampeonato 94-95-96?',
 '["Flavio Maestri","Julinho","Nolberto Solano","Alex Magallanes"]'::jsonb, 20),

-- T2.9
('22222222-2222-4222-8222-000000000009', '22222222-2222-4222-8222-222222222222', 9,
 '¿Qué lateral-volante celeste es recordado por sus tiros libres y su paso por Boca Juniors tras brillar en Cristal?',
 '["Percy Olivares","Nolberto Solano","Pedro Garay","Martín Hidalgo"]'::jsonb, 20),

-- T2.10
('22222222-2222-4222-8222-00000000000a', '22222222-2222-4222-8222-222222222222', 10,
 '¿Qué mediocampista y capitán levantó las copas nacionales de 2012, 2014, 2016 y 2018?',
 '["Jorge Cazulo","Carlos Lobatón","Horacio Calcaterra","Josepmir Ballón"]'::jsonb, 20),

-- T2.11
('22222222-2222-4222-8222-00000000000b', '22222222-2222-4222-8222-222222222222', 11,
 '¿De qué país es originario el histórico volante Jorge "Piqui" Cazulo?',
 '["Argentina","Uruguay","Paraguay","Chile"]'::jsonb, 20),

-- T2.12
('22222222-2222-4222-8222-00000000000c', '22222222-2222-4222-8222-222222222222', 12,
 '¿Qué delantero peruano fue formado en Sporting Cristal y se convirtió en el goleador histórico de la selección peruana por muchos años antes de Paolo Guerrero?',
 '["Claudio Pizarro","Flavio Maestri","Teófilo Cubillas","Roberto Palacios"]'::jsonb, 20),

-- T2.13
('22222222-2222-4222-8222-00000000000d', '22222222-2222-4222-8222-222222222222', 13,
 '¿Qué jugador paraguayo fue capitán del equipo en la campaña de la Copa Libertadores 1997?',
 '["Pedro Garay","Luis Alberto Bonnet","Jorge Soto","Julio Rivera"]'::jsonb, 20),

-- T2.14
('22222222-2222-4222-8222-00000000000e', '22222222-2222-4222-8222-222222222222', 14,
 '¿Qué ídolo histórico de Sporting Cristal llevaba el apodo de "El Viejo" y fue referente del mediocampo en los años 90?',
 '["Julio Rivera","Pedro Garay","Jorge Soto","Erick Torres"]'::jsonb, 20),

-- T2.15
('22222222-2222-4222-8222-00000000000f', '22222222-2222-4222-8222-222222222222', 15,
 '¿Qué delantero nacido en Brasil fue goleador en el título nacional de 1961 con Sporting Cristal?',
 '["Alberto Gallardo","Faustino Delgado","Oswaldo Ramírez","Jorge Nicolini"]'::jsonb, 20),

-- T2.16
('22222222-2222-4222-8222-000000000010', '22222222-2222-4222-8222-222222222222', 16,
 '¿Qué futbolista es conocido como "El Jet" en la historia de Sporting Cristal?',
 '["Oswaldo Ramírez","Alberto Gallardo","Julio César Uribe","Roberto Mosquera"]'::jsonb, 20),

-- T2.17
('22222222-2222-4222-8222-000000000011', '22222222-2222-4222-8222-222222222222', 17,
 '¿Qué mediocampista de clase mundial apodado "El Diamante" inició y brilló en Sporting Cristal antes de ir a Italia?',
 '["Héctor Chumpitaz","Julio César Uribe","Juan Carlos Oblitas","Ramón Mifflin"]'::jsonb, 20),

-- T2.18
('22222222-2222-4222-8222-000000000012', '22222222-2222-4222-8222-222222222222', 18,
 '¿Qué defensor central y capitán de la Selección Peruana jugó en Sporting Cristal en los años 70 y 80?',
 '["Héctor Chumpitaz","Rubén Díaz","Jaime Duarte","Percy Rojas"]'::jsonb, 20),

-- T2.19
('22222222-2222-4222-8222-000000000013', '22222222-2222-4222-8222-222222222222', 19,
 '¿Qué arquero formado en la cantera celeste debutó en 2002 y se convirtió en referente durante más de una década?',
 '["Diego Penny","Erick Delgado","Renato Solís","Patricio Álvarez"]'::jsonb, 20),

-- T2.20
('22222222-2222-4222-8222-000000000014', '22222222-2222-4222-8222-222222222222', 20,
 '¿Qué delantero peruano-uruguayo fue pieza clave en el título 2018 antes de emigrar a Colo-Colo?',
 '["Emanuel Herrera","Gabriel Costa","Irven Ávila","Christopher Olivares"]'::jsonb, 20),

-- T2.21
('22222222-2222-4222-8222-000000000015', '22222222-2222-4222-8222-222222222222', 21,
 '¿Qué delantero peruano es conocido como "El Cholito" y ha conquistado múltiples títulos con la camiseta celeste?',
 '["Irven Ávila","Brenner Marlos","Martín Cauteruccio","Junior Ross"]'::jsonb, 20),

-- T2.22
('22222222-2222-4222-8222-000000000016', '22222222-2222-4222-8222-222222222222', 22,
 '¿Qué volante de contención y capitán fue pieza clave en el título de 2016 y 2018?',
 '["Josepmir Ballón","Horacio Calcaterra","Yoshimar Yotún","Jesús Pretell"]'::jsonb, 20),

-- T2.23
('22222222-2222-4222-8222-000000000017', '22222222-2222-4222-8222-222222222222', 23,
 '¿Qué extremo izquierdo campeón en 2012 y 2014 regresó al club años después como referente y capitán?',
 '["Yoshimar Yotún","Renzo Sheput","William Chiroque","Edison Chávez"]'::jsonb, 20),

-- T2.24
('22222222-2222-4222-8222-000000000018', '22222222-2222-4222-8222-222222222222', 24,
 '¿Qué delantero argentino se destacó con una racha goleadora histórica al inicio de la temporada 2024?',
 '["Emanuel Herrera","Martín Cauteruccio","Santiago Silva","Brenner Marlos"]'::jsonb, 20),

-- T2.25
('22222222-2222-4222-8222-000000000019', '22222222-2222-4222-8222-222222222222', 25,
 '¿Qué futbolista brasileño fue el goleador y figura del equipo en la temporada 1996 bajo el mando de Sergio Markarián?',
 '["Julinho","Zé Carlos","Flavio Maestri","Alex Magallanes"]'::jsonb, 20),

-- T3.1
('33333333-3333-4333-8333-000000000001', '33333333-3333-4333-8333-333333333333', 1,
 '¿Quién marcó el recordado gol olímpico en el Estadio Nacional contra Juan Aurich en 2014 (o el gol de media cancha más icónico de Cristal)?',
 '["Jorge Cazulo","Carlos Lobatón","Horacio Calcaterra","Renzo Sheput"]'::jsonb, 20),

-- T3.2
('33333333-3333-4333-8333-000000000002', '33333333-3333-4333-8333-333333333333', 2,
 '¿Qué jugador anotó el gol agónico en el minuto 90+7 ante Huracán para meter a Cristal en la fase de grupos de la Libertadores 2023?',
 '["Alejandro Hohberg","Irven Ávila","Ignacio da Silva","Martín Távara"]'::jsonb, 20),

-- T3.3
('33333333-3333-4333-8333-000000000003', '33333333-3333-4333-8333-333333333333', 3,
 '¿Qué futbolista marcó el gol de la victoria celeste ante Juan Aurich en la definición del título 2014 en Trujillo (el 3-2 final en tiempo extra)?',
 '["Irven Ávila","Sergio Blanco","Edinson Chávez","Jorge Cazulo"]'::jsonb, 20),

-- T3.4
('33333333-3333-4333-8333-000000000004', '33333333-3333-4333-8333-333333333333', 4,
 '¿Quién anotó el primer gol de Sporting Cristal en la final de ida de 2018 ante Alianza Lima en Matute?',
 '["Marcos López","Emanuel Herrera","Renzo Revoredo","Gabriel Costa"]'::jsonb, 20),

-- T3.5
('33333333-3333-4333-8333-000000000005', '33333333-3333-4333-8333-333333333333', 5,
 '¿Quién convirtió el gol del empate 1-1 ante Universitario en la final de vuelta 2020 que selló el título 20?',
 '["Emanuel Herrera","Armando Alfageme (autogol)","Horacio Calcaterra","Jorge Cazulo"]'::jsonb, 20),

-- T3.6
('33333333-3333-4333-8333-000000000006', '33333333-3333-4333-8333-333333333333', 6,
 '¿Qué jugador hizo el gol de la clasificación celeste ante Racing Club en Lima (el cuarto gol del 4-1 en 1997)?',
 '["Jorge Soto","Nolberto Solano","Luis Alberto Bonnet","Julinho"]'::jsonb, 20),

-- T3.7
('33333333-3333-4333-8333-000000000007', '33333333-3333-4333-8333-333333333333', 7,
 '¿Quién anotó el único gol en el partido de ida de la final 2012 ante Real Garcilaso en Cusco?',
 '["Junior Ross","Irven Ávila","Hernán Rengifo","Renzo Sheput"]'::jsonb, 20),

-- T3.8
('33333333-3333-4333-8333-000000000008', '33333333-3333-4333-8333-333333333333', 8,
 '¿Qué delantero convirtió el doblete en el 3-0 ante Alianza Lima en la final de vuelta 2018? (Uno de ellos fue de penal)',
 '["Emanuel Herrera","Gabriel Costa","Jorge Cazulo","Marcos López"]'::jsonb, 20),

-- T3.9
('33333333-3333-4333-8333-000000000009', '33333333-3333-4333-8333-333333333333', 9,
 '¿Quién marcó el recordado gol de larga distancia ante River Plate en la Libertadores 1996?',
 '["Nolberto Solano","Roberto Palacios","Jorge Soto","Julinho"]'::jsonb, 20),

-- T3.10
('33333333-3333-4333-8333-00000000000a', '33333333-3333-4333-8333-333333333333', 10,
 '¿Qué jugador marcó el primer gol de la remontada 3-2 frente a Vélez Sarsfield en la Libertadores 1997?',
 '["Jorge Soto","Julinho","Luis Alberto Bonnet","Nolberto Solano"]'::jsonb, 20),

-- T3.11
('33333333-3333-4333-8333-00000000000b', '33333333-3333-4333-8333-333333333333', 11,
 '¿Qué futbolista anotó el gol del triunfo en el minuto 90 ante Bolívar en Lima en cuartos de final de la Libertadores 1997?',
 '["Nolberto Solano","Jorge Soto","Julinho","Luis Alberto Bonnet"]'::jsonb, 20),

-- T3.12
('33333333-3333-4333-8333-00000000000c', '33333333-3333-4333-8333-333333333333', 12,
 '¿Quién anotó el histórico gol de tiro libre con el que Cristal venció 1-0 a Universitario en el primer partido de la final 1998?',
 '["Roberto Palacios","Andrés Mendoza","Jorge Soto","Germán Pinillos"]'::jsonb, 20),

-- T3.13
('33333333-3333-4333-8333-00000000000d', '33333333-3333-4333-8333-333333333333', 13,
 '¿Qué delantero marcó el gol del triunfo de Sporting Cristal ante Alianza Lima en la final única de 2005 (1-0)?',
 '["Luis Alberto Bonnet","Henry Quinteros","Jorge Soto","Carlos Zegarra"]'::jsonb, 20),

-- T3.14
('33333333-3333-4333-8333-00000000000e', '33333333-3333-4333-8333-333333333333', 14,
 '¿Quién anotó el gol de Cristal en la final de ida del 2016 ante Melgar en Arequipa?',
 '["Diego Ifrán","Carlos Lobatón","Horacio Calcaterra","Santiago Silva"]'::jsonb, 20),

-- T3.15
('33333333-3333-4333-8333-00000000000f', '33333333-3333-4333-8333-333333333333', 15,
 '¿Qué futbolista anotó el recordado golazo de tijera / chalaca ante Universitario en 1994?',
 '["Flavio Maestri","Roberto Palacios","Julinho","Jorge Soto"]'::jsonb, 20),

-- T3.16
('33333333-3333-4333-8333-000000000010', '33333333-3333-4333-8333-333333333333', 16,
 '¿Quién marcó el último penal en la definición de 1991 frente a Universitario?',
 '["Horacio Baldessari","Roberto Palacios","Percy Olivares","Pablo Zegarra"]'::jsonb, 20),

-- T3.17
('33333333-3333-4333-8333-000000000011', '33333333-3333-4333-8333-333333333333', 17,
 '¿Qué futbolista anotó el gol número 100 de Sporting Cristal en Copa Libertadores?',
 '["Jorge Soto","Julinho","Flavio Maestri","Luis Alberto Bonnet"]'::jsonb, 20),

-- T3.18
('33333333-3333-4333-8333-000000000012', '33333333-3333-4333-8333-333333333333', 18,
 '¿Quién convirtió el gol de la victoria ante Juan Aurich en el primer partido de la final 2014 en Chiclayo (2-2 final)?',
 '["José Carlos Fernández","Irven Ávila","Carlos Lobatón","Sergio Blanco"]'::jsonb, 20),

-- T3.19
('33333333-3333-4333-8333-000000000013', '33333333-3333-4333-8333-333333333333', 19,
 '¿Qué jugador anotó el golazo desde casi la mitad de la cancha ante Unión Comercio en 2014?',
 '["Carlos Lobatón","Renzo Sheput","Jorge Cazulo","Yoshimar Yotún"]'::jsonb, 20),

-- T3.20
('33333333-3333-4333-8333-000000000014', '33333333-3333-4333-8333-333333333333', 20,
 '¿Quién marcó el gol de la victoria celeste 1-0 frente a Nacional en Asunción o el primer gol del 5-1 en Lima 2023?',
 '["Irven Ávila","Ignácio da Silva","Jhilmar Lora","Brenner Marlos"]'::jsonb, 20),

-- T3.21
('33333333-3333-4333-8333-000000000015', '33333333-3333-4333-8333-333333333333', 21,
 '¿Qué defensor anotó de cabeza el gol del triunfo ante The Strongest en Lima por la Libertadores 2023?',
 '["Ignácio da Silva","Gianfranco Chávez","Jhilmar Lora","Rafael Lutiger"]'::jsonb, 20),

-- T3.22
('33333333-3333-4333-8333-000000000016', '33333333-3333-4333-8333-333333333333', 22,
 '¿Quién anotó el primer gol de Sporting Cristal en la final de 2018 vuelta (el 3-0 ante Alianza)?',
 '["Jorge Cazulo","Emanuel Herrera","Gabriel Costa","Marcos López"]'::jsonb, 20),

-- T3.23
('33333333-3333-4333-8333-000000000017', '33333333-3333-4333-8333-333333333333', 23,
 '¿Qué jugador marcó el gol de penal que le dio el triunfo 2-1 a Cristal ante Universitario en la final de ida 2020?',
 '["Emanuel Herrera","Horacio Calcaterra","Jorge Cazulo","Nilson Loyola"]'::jsonb, 20),

-- T3.24
('33333333-3333-4333-8333-000000000018', '33333333-3333-4333-8333-333333333333', 24,
 '¿Qué futbolista anotó el recordado "gol de rabona" con Sporting Cristal en un partido del torneo local?',
 '["Carlos Lobatón","Roberto Palacios","Julinho","Renzo Sheput"]'::jsonb, 20),

-- T3.25
('33333333-3333-4333-8333-000000000019', '33333333-3333-4333-8333-333333333333', 25,
 '¿Quién anotó el gol de la victoria celeste ante Fluminense o el primer gol del empate 1-1 en el Maracaná por Libertadores 2023?',
 '["Brenner Marlos","Ignácio da Silva","Alejandro Hohberg","Irven Ávila"]'::jsonb, 20),

-- T4.1
('44444444-4444-4444-8444-000000000001', '44444444-4444-4444-8444-444444444444', 1,
 '¿En qué año se fundó oficialmente el Club Sporting Cristal?',
 '["1954","1955","1956","1957"]'::jsonb, 20),

-- T4.2
('44444444-4444-4444-8444-000000000002', '44444444-4444-4444-8444-444444444444', 2,
 '¿En qué año ganó Sporting Cristal su primer campeonato profesional de Primera División?',
 '["1955","1956","1961","1968"]'::jsonb, 20),

-- T4.3
('44444444-4444-4444-8444-000000000003', '44444444-4444-4444-8444-444444444444', 3,
 '¿En qué tres años consecutivos consiguió Sporting Cristal el histórico Tricampeonato Nacional?',
 '["1991, 1992, 1993","1994, 1995, 1996","1995, 1996, 1997","1992, 1993, 1994"]'::jsonb, 20),

-- T4.4
('44444444-4444-4444-8444-000000000004', '44444444-4444-4444-8444-444444444444', 4,
 '¿Cuántos títulos nacionales de Primera División acumuló Sporting Cristal tras ganar el campeonato de 2020?',
 '["18","19","20","21"]'::jsonb, 20),

-- T4.5
('44444444-4444-4444-8444-000000000005', '44444444-4444-4444-8444-444444444444', 5,
 '¿Quién fue el director técnico de Sporting Cristal en el título nacional de 1994?',
 '["Sergio Markarián","Juan Carlos Oblitas","Marcos Calderón","Roberto Mosquera"]'::jsonb, 20),

-- T4.6
('44444444-4444-4444-8444-000000000006', '44444444-4444-4444-8444-444444444444', 6,
 '¿Quién fue el director técnico que dirigió a Sporting Cristal en la campaña de 1996?',
 '["Juan Carlos Oblitas","Sergio Markarián","Luis Alberto Bonnet","Paulo Autuori"]'::jsonb, 20),

-- T4.7
('44444444-4444-4444-8444-000000000007', '44444444-4444-4444-8444-444444444444', 7,
 '¿Quién fue el entrenador campeón con Sporting Cristal en la temporada 2002?',
 '["José del Solar","Paulo Autuori","Edgardo Bauza","Juan Reynoso"]'::jsonb, 20),

-- T4.8
('44444444-4444-4444-8444-000000000008', '44444444-4444-4444-8444-444444444444', 8,
 '¿Qué técnico llevó a Sporting Cristal a ganar el título nacional de 2005 en la final contra Alianza Lima?',
 '["José Guillermo del Solar","Paulo Autuori","Sergio Markarián","Mariano Soso"]'::jsonb, 20),

-- T4.9
('44444444-4444-4444-8444-000000000009', '44444444-4444-4444-8444-444444444444', 9,
 '¿Quién dirigió a Sporting Cristal en la obtención del campeonato nacional de 2012?',
 '["Daniel Ahmed","Roberto Mosquera","Mariano Soso","Mario Salas"]'::jsonb, 20),

-- T4.10
('44444444-4444-4444-8444-00000000000a', '44444444-4444-4444-8444-444444444444', 10,
 '¿Qué entrenador argentino sacó campeón a Sporting Cristal en el Descentralizado 2014?',
 '["Mariano Soso","Daniel Ahmed","Mario Salas","Tiago Nunes"]'::jsonb, 20),

-- T4.11
('44444444-4444-4444-8444-00000000000b', '44444444-4444-4444-8444-444444444444', 11,
 '¿Qué técnico llevó a Sporting Cristal a conseguir el título de 2016?',
 '["Daniel Ahmed","Mariano Soso","Roberto Mosquera","Pablo Zegarra"]'::jsonb, 20),

-- T4.12
('44444444-4444-4444-8444-00000000000c', '44444444-4444-4444-8444-444444444444', 12,
 '¿Quién fue el director técnico chileno que ganó el Descentralizado 2018 con Sporting Cristal?',
 '["Mario Salas","Claudio Vivas","Manuel Barreto","Roberto Mosquera"]'::jsonb, 20),

-- T4.13
('44444444-4444-4444-8444-00000000000d', '44444444-4444-4444-8444-444444444444', 13,
 '¿Qué entrenador comandó a Sporting Cristal en el título de la Liga 1 2020?',
 '["Mario Salas","Roberto Mosquera","Tiago Nunes","Enderson Moreira"]'::jsonb, 20),

-- T4.14
('44444444-4444-4444-8444-00000000000e', '44444444-4444-4444-8444-444444444444', 14,
 '¿Qué logro adicional consiguió Sporting Cristal en la temporada 2021 además del subcampeonato nacional?',
 '["Campeón de la Copa Bicentenario","Semifinalista de Copa Sudamericana","Campeón de la Supercopa Peruana","Campeón del Torneo de Reservas"]'::jsonb, 20),

-- T4.15
('44444444-4444-4444-8444-00000000000f', '44444444-4444-4444-8444-444444444444', 15,
 '¿Con qué apodo se conoce al equipo campeón de Sporting Cristal de 1994 por su juego ofensivo y arrollador?',
 '["La Máquina Celeste","El Rodillo Celeste","Los Galácticos del Rímac","La Aplanadora del Rímac"]'::jsonb, 20),

-- T4.16
('44444444-4444-4444-8444-000000000010', '44444444-4444-4444-8444-444444444444', 16,
 '¿En qué década ganó Sporting Cristal su bicampeonato 1979-1980?',
 '["Años 60 y 70","Años 70 y 80","Años 80 y 90","Años 90"]'::jsonb, 20),

-- T4.17
('44444444-4444-4444-8444-000000000011', '44444444-4444-4444-8444-444444444444', 17,
 '¿Quién fue el DT campeón de Sporting Cristal en el recordado bicampeonato de 1979-1980?',
 '["Marcos Calderón","Didí","Juan Carlos Oblitas","Eloy Campos"]'::jsonb, 20),

-- T4.18
('44444444-4444-4444-8444-000000000012', '44444444-4444-4444-8444-444444444444', 18,
 '¿Qué leyenda del fútbol brasileño dirigió y sacó campeón a Sporting Cristal en 1988?',
 '["Didí","Alberto Gallardo","Waldir Pereira","Zico"]'::jsonb, 20),

-- T4.19
('44444444-4444-4444-8444-000000000013', '44444444-4444-4444-8444-444444444444', 19,
 '¿En qué año ganó Sporting Cristal el Torneo Apertura 2018 y el Torneo Clausura 2018 (sin necesitar final adicional)?',
 '["En 2018 ganó el Torneo de Verano y el Apertura","En 2018 ganó el Apertura y el Clausura","En 2018 solo ganó el Clausura","En 2018 no ganó torneos cortos"]'::jsonb, 20),

-- T4.20
('44444444-4444-4444-8444-000000000014', '44444444-4444-4444-8444-444444444444', 20,
 '¿Qué equipo fue subcampeón en el título de Sporting Cristal de 1994?',
 '["Universitario de Deportes","Alianza Lima","Deportivo Municipal","Sport Boys"]'::jsonb, 20),

-- T4.21
('44444444-4444-4444-8444-000000000015', '44444444-4444-4444-8444-444444444444', 21,
 '¿Qué torneo ganó Sporting Cristal en 2018 con una ventaja de puntos tal que fue el equipo más goleador de la historia de los torneos cortos peruanos?',
 '["Torneo Descentralizado 2018","Torneo Apertura 2018","Torneo Clausura 2018","Torneo de Verano 2018"]'::jsonb, 20),

-- T4.22
('44444444-4444-4444-8444-000000000016', '44444444-4444-4444-8444-444444444444', 22,
 '¿En qué año conquistó Sporting Cristal su primer bicampeonato (1979-1980) o ya había sido bicampeón antes?',
 '["Fue bicampeón en 1979-1980 por primera vez","Fue bicampeón en 1955-1956","Fue bicampeón en 1961-1962","Fue bicampeón en 1970-1972"]'::jsonb, 20),

-- T4.23
('44444444-4444-4444-8444-000000000017', '44444444-4444-4444-8444-444444444444', 23,
 '¿Cuántas veces fue campeón Sporting Cristal en la década de los 90?',
 '["3 veces","4 veces","5 veces","2 veces"]'::jsonb, 20),

-- T4.24
('44444444-4444-4444-8444-000000000018', '44444444-4444-4444-8444-444444444444', 24,
 '¿Qué entrenador dirigió al primer equipo campeón de Sporting Cristal en 1956?',
 '["Luis Tirado","Didí","Marcos Calderón","Alberto Gallardo"]'::jsonb, 20),

-- T4.25
('44444444-4444-4444-8444-000000000019', '44444444-4444-4444-8444-444444444444', 25,
 '¿Qué jugador levantó la copa como capitán de Sporting Cristal en el título nacional de 2020?',
 '["Jorge Cazulo","Horacio Calcaterra","Carlos Lobatón","Omar Merlo"]'::jsonb, 20),

-- T5.1
('55555555-5555-4555-8555-000000000001', '55555555-5555-4555-8555-555555555555', 1,
 '¿Cuál es la mejor participación histórica de Sporting Cristal en la Copa Libertadores?',
 '["Cuartos de final","Semifinales","Subcampeón (1997)","Campeón"]'::jsonb, 20),

-- T5.2
('55555555-5555-4555-8555-000000000002', '55555555-5555-4555-8555-555555555555', 2,
 '¿Contra qué equipo brasileño perdió Sporting Cristal la final de la Copa Libertadores 1997?',
 '["Palmeiras","Cruzeiro","Grêmio","São Paulo"]'::jsonb, 20),

-- T5.3
('55555555-5555-4555-8555-000000000003', '55555555-5555-4555-8555-555555555555', 3,
 '¿Qué club peruano comparte con Sporting Cristal el récord de haber jugado una final de Copa Libertadores?',
 '["Alianza Lima","Universitario de Deportes","Cienciano","FBC Melgar"]'::jsonb, 20),

-- T5.4
('55555555-5555-4555-8555-000000000004', '55555555-5555-4555-8555-555555555555', 4,
 '¿A qué equipo argentino eliminó Sporting Cristal en semifinales de la Copa Libertadores 1997?',
 '["River Plate","Racing Club","Vélez Sarsfield","Boca Juniors"]'::jsonb, 20),

-- T5.5
('55555555-5555-4555-8555-000000000005', '55555555-5555-4555-8555-555555555555', 5,
 '¿Qué equipo boliviano fue el rival de Sporting Cristal en los cuartos de final de la Copa Libertadores 1997?',
 '["The Strongest","Bolívar","Oriente Petrolero","Wilstermann"]'::jsonb, 20),

-- T5.6
('55555555-5555-4555-8555-000000000006', '55555555-5555-4555-8555-555555555555', 6,
 '¿Qué equipo argentino cayó ante Sporting Cristal en los octavos de final de la Copa Libertadores 1997?',
 '["Boca Juniors","Vélez Sarsfield","San Lorenzo","Independiente"]'::jsonb, 20),

-- T5.7
('55555555-5555-4555-8555-000000000007', '55555555-5555-4555-8555-555555555555', 7,
 '¿Quién fue el director técnico de Sporting Cristal en la campaña subcampeona de la Copa Libertadores 1997?',
 '["Juan Carlos Oblitas","Sergio Markarián","Paulo Autuori","Marcos Calderón"]'::jsonb, 20),

-- T5.8
('55555555-5555-4555-8555-000000000008', '55555555-5555-4555-8555-555555555555', 8,
 '¿Quién fue el jugador que convirtió el único gol de la final de vuelta de 1997 en Belo Horizonte?',
 '["Elivélton","Marcelo Ramos","Palhinha","Ricardinho"]'::jsonb, 20),

-- T5.9
('55555555-5555-4555-8555-000000000009', '55555555-5555-4555-8555-555555555555', 9,
 '¿En qué estadio se jugó la final de vuelta de la Copa Libertadores 1997 en Brasil?',
 '["Estadio Maracaná","Estadio Mineirão","Estadio Morumbi","Estadio Beira-Rio"]'::jsonb, 20),

-- T5.10
('55555555-5555-4555-8555-00000000000a', '55555555-5555-4555-8555-555555555555', 10,
 '¿Qué equipo eliminó Sporting Cristal en la Fase 2 y Fase 3 de la Libertadores 2023 respectivamente?',
 '["Nacional (PAR) y Huracán (ARG)","Bolívar (BOL) y Fluminense (BRA)","The Strongest (BOL) y River Plate (ARG)","Barcelona (ECU) y Always Ready (BOL)"]'::jsonb, 20),

-- T5.11
('55555555-5555-4555-8555-00000000000b', '55555555-5555-4555-8555-555555555555', 11,
 '¿En qué torneo internacional jugó Sporting Cristal en 2023 tras quedar tercero en su grupo de Libertadores?',
 '["Copa Sudamericana (Playoffs)","Recopa Sudamericana","Copa Mercosur","Copa Conmebol"]'::jsonb, 20),

-- T5.12
('55555555-5555-4555-8555-00000000000c', '55555555-5555-4555-8555-555555555555', 12,
 '¿Contra qué equipo ecuatoriano quedó eliminado Sporting Cristal en los playoffs de la Copa Sudamericana 2023?',
 '["LDU de Quito","Emelec","Independiente del Valle","Barcelona SC"]'::jsonb, 20),

-- T5.13
('55555555-5555-4555-8555-00000000000d', '55555555-5555-4555-8555-555555555555', 13,
 '¿A qué equipo venezolano derrotó Sporting Cristal 2-1 en el Estadio Nacional en la Libertadores 2021 para asegurar su pase a Sudamericana?',
 '["Deportivo Táchira","Rentistas","Caracas FC","Carabobo"]'::jsonb, 20),

-- T5.14
('55555555-5555-4555-8555-00000000000e', '55555555-5555-4555-8555-555555555555', 14,
 '¿Qué equipo paraguayo derrotó Sporting Cristal en los octavos de final de la Copa Sudamericana 2021?',
 '["Peñarol (Uruguay)","Arsenal de Sarandí (Argentina)","Olimpia (Paraguay)","Cerro Porteño (Paraguay)"]'::jsonb, 20),

-- T5.15
('55555555-5555-4555-8555-00000000000f', '55555555-5555-4555-8555-555555555555', 15,
 '¿En qué instancia quedó eliminado Sporting Cristal en la Copa Sudamericana 2021 ante Peñarol?',
 '["Octavos de final","Cuartos de final","Semifinales","Fase de grupos"]'::jsonb, 20),

-- T5.16
('55555555-5555-4555-8555-000000000010', '55555555-5555-4555-8555-555555555555', 16,
 '¿Cuántos puntos logró Sporting Cristal en la fase de grupos de la Copa Libertadores 2023 (frente a River, Fluminense y The Strongest)?',
 '["5 puntos","8 puntos","9 puntos","10 puntos"]'::jsonb, 20),

-- T5.17
('55555555-5555-4555-8555-000000000011', '55555555-5555-4555-8555-555555555555', 17,
 '¿Cómo terminó el partido de visita de Sporting Cristal ante Fluminense en el Maracaná por la Libertadores 2023?',
 '["1-1","2-1 ganó Fluminense","1-0 ganó Cristal","0-0"]'::jsonb, 20),

-- T5.18
('55555555-5555-4555-8555-000000000012', '55555555-5555-4555-8555-555555555555', 18,
 '¿Qué equipo eliminó a Sporting Cristal en cuartos de final de la Copa Libertadores 1995?',
 '["Emelec","River Plate","Vélez Sarsfield","Palmeiras"]'::jsonb, 20),

-- T5.19
('55555555-5555-4555-8555-000000000013', '55555555-5555-4555-8555-555555555555', 19,
 '¿Qué equipo argentino jugó en el mismo grupo de Sporting Cristal en la Libertadores 1995 junto a River Plate y Cerro Porteño?',
 '["Boca Juniors","River Plate","Independiente","Racing Club"]'::jsonb, 20),

-- T5.20
('55555555-5555-4555-8555-000000000014', '55555555-5555-4555-8555-555555555555', 20,
 '¿En qué año logró Sporting Cristal su mejor racha de participaciones consecutivas en Copa Libertadores (siendo el club peruano con más presencias históricas)?',
 '["13 participaciones consecutivas (1995-2007)","10 participaciones consecutivas (1992-2001)","8 participaciones consecutivas (1994-2001)","15 participaciones consecutivas"]'::jsonb, 20),

-- T5.21
('55555555-5555-4555-8555-000000000015', '55555555-5555-4555-8555-555555555555', 21,
 '¿Qué club peruano posee el récord histórico de más goles anotados en la Copa Libertadores?',
 '["Universitario de Deportes","Sporting Cristal","Alianza Lima","FBC Melgar"]'::jsonb, 20),

-- T5.22
('55555555-5555-4555-8555-000000000016', '55555555-5555-4555-8555-555555555555', 22,
 '¿Qué equipo brasileño enfrentó Sporting Cristal en la recordada Copa Libertadores 1993 donde le ganó en Lima?',
 '["América de Cali","Flamengo","São Paulo","Palmeiras"]'::jsonb, 20),

-- T5.23
('55555555-5555-4555-8555-000000000017', '55555555-5555-4555-8555-555555555555', 23,
 '¿Qué torneo internacional disputó Sporting Cristal en los años 1998 y 1999 (extinto hoy)?',
 '["Copa Mercosur","Copa Merconorte","Copa Conmebol","Supercopa Sudamericana"]'::jsonb, 20),

-- T5.24
('55555555-5555-4555-8555-000000000018', '55555555-5555-4555-8555-555555555555', 24,
 '¿Qué equipo venció Sporting Cristal en Bolivia en la altura de La Paz en la Libertadores 2023?',
 '["Bolívar","The Strongest","Always Ready","Jorge Wilstermann"]'::jsonb, 20),

-- T5.25
('55555555-5555-4555-8555-000000000019', '55555555-5555-4555-8555-555555555555', 25,
 '¿Con qué resultado ganó Sporting Cristal su último partido ante The Strongest en La Paz en la Libertadores 2023?',
 '["1-0","2-1","2-0","3-1"]'::jsonb, 20),

-- T6.1
('66666666-6666-4666-8666-000000000001', '66666666-6666-4666-8666-666666666666', 1,
 'Soy brasileño, llegué en los 90, jugué de extremo derecho, fui pieza clave en el tricampeonato 94-95-96 y mi velocidad enamoró a toda La Florida. ¿Quién soy?',
 '["Flavio Maestri","Julinho","Zé Carlos","Brenner Marlos"]'::jsonb, 20),

-- T6.2
('66666666-6666-4666-8666-000000000002', '66666666-6666-4666-8666-666666666666', 2,
 'Llevé la camiseta 10, me dicen "El Chorri", metí golazos históricos con la celeste y con la selección peruana. ¿Quién soy?',
 '["Carlos Lobatón","Roberto Palacios","Jorge Soto","Julio César Uribe"]'::jsonb, 20),

-- T6.3
('66666666-6666-4666-8666-000000000003', '66666666-6666-4666-8666-666666666666', 3,
 'Soy el máximo goleador histórico de Sporting Cristal y también el jugador con más partidos con la camiseta celeste. ¿Quién soy?',
 '["Luis Alberto Bonnet","Jorge Soto","Carlos Lobatón","Flavio Maestri"]'::jsonb, 20),

-- T6.4
('66666666-6666-4666-8666-000000000004', '66666666-6666-4666-8666-666666666666', 4,
 'Llegué desde Uruguay como un jugador de marca incansable, me volví ídolo y capitán en múltiples títulos (2012, 2014, 2016, 2018, 2020). Me dicen "Piqui". ¿Quién soy?',
 '["Jorge Cazulo","Horacio Calcaterra","Omar Merlo","Gabriel Costa"]'::jsonb, 20),

-- T6.5
('66666666-6666-4666-8666-000000000005', '66666666-6666-4666-8666-666666666666', 5,
 'En 2018 rompí el récord histórico de goles en una sola temporada del fútbol peruano anotando 40 tantos con la celeste. ¿Quién soy?',
 '["Martín Cauteruccio","Emanuel Herrera","Irven Ávila","Luis Alberto Bonnet"]'::jsonb, 20),

-- T6.6
('66666666-6666-4666-8666-000000000006', '66666666-6666-4666-8666-666666666666', 6,
 'Fui el capitán y referente de los títulos 2012, 2014, 2016 y 2018. Tengo un golazo desde media cancha y un disparo de tiro libre letal. ¿Quién soy?',
 '["Carlos Lobatón","Renzo Sheput","Yoshimar Yotún","Jorge Soto"]'::jsonb, 20),

-- T6.7
('66666666-6666-4666-8666-000000000007', '66666666-6666-4666-8666-666666666666', 7,
 'Soy delantero argentino, metí un montón de goles en los títulos 2002 y 2005, y la hinchada me recuerda con mucho cariño. ¿Quién soy?',
 '["Luis Alberto Bonnet","Horacio Baldessari","Emanuel Herrera","Diego Ifrán"]'::jsonb, 20),

-- T6.8
('66666666-6666-4666-8666-000000000008', '66666666-6666-4666-8666-666666666666', 8,
 'Fui el arquero titular en la final de la Copa Libertadores 1997. Me decían "El Viejo". ¿Quién soy?',
 '["Erick Delgado","Julio César Balerio","Miguel Miranda","Diego Penny"]'::jsonb, 20),

-- T6.9
('66666666-6666-4666-8666-000000000009', '66666666-6666-4666-8666-666666666666', 9,
 'Nací en Pisco, me llamaban "El Jet", fui una de las máximas glorias del club y hoy el estadio de Sporting Cristal lleva mi nombre. ¿Quién soy?',
 '["Héctor Chumpitaz","Alberto Gallardo","Julio César Uribe","Oswaldo Ramírez"]'::jsonb, 20),

-- T6.10
('66666666-6666-4666-8666-00000000000a', '66666666-6666-4666-8666-666666666666', 10,
 'Fui volante de primera línea paraguayo, capitán en la campaña subcampeona de América en 1997. ¿Quién soy?',
 '["Pedro Garay","Jorge Soto","Julio Rivera","José Soto"]'::jsonb, 20),

-- T6.11
('66666666-6666-4666-8666-00000000000b', '66666666-6666-4666-8666-666666666666', 11,
 'Soy "El Diamante", surgí en Cristal a fines de los 70, brille en Italia y luego regresé para dar clase en el mediocampo celeste. ¿Quién soy?',
 '["Julio César Uribe","Roberto Palacios","Teófilo Cubillas","Nolberto Solano"]'::jsonb, 20),

-- T6.12
('66666666-6666-4666-8666-00000000000c', '66666666-6666-4666-8666-666666666666', 12,
 'Pateaba tiros libres con una precisión increíble, fui campeón en los 90 y luego jugué junto a Diego Armando Maradona en Boca Juniors. ¿Quién soy?',
 '["Percy Olivares","Nolberto Solano","Jorge Soto","Juan Jayo"]'::jsonb, 20),

-- T6.13
('66666666-6666-4666-8666-00000000000d', '66666666-6666-4666-8666-666666666666', 13,
 'Fui el delantero peruano que anotó el gol agónico en el minuto 90+7 ante Huracán para meter a Cristal en fase de grupos de la Libertadores 2023. Me dicen "El Cholito". ¿Quién soy?',
 '["Alejandro Hohberg","Irven Ávila","Brenner Marlos","Jhilmar Lora"]'::jsonb, 20),

-- T6.14
('66666666-6666-4666-8666-00000000000e', '66666666-6666-4666-8666-666666666666', 14,
 'Soy defensa central, fui capitán de la Selección Peruana en los 70 y jugué en Sporting Cristal. Me apodan "El Capitán de América". ¿Quién soy?',
 '["Héctor Chumpitaz","Rubén Díaz","Orlando de la Torre","Eloy Campos"]'::jsonb, 20),

-- T6.15
('66666666-6666-4666-8666-00000000000f', '66666666-6666-4666-8666-666666666666', 15,
 'Salí de las canteras del club, debuté en 2002, fui arquero y capitán de Cristal por más de 10 años. ¿Quién soy?',
 '["Erick Delgado","Renato Solís","Diego Penny","Alejandro Duarte"]'::jsonb, 20),

-- T6.16
('66666666-6666-4666-8666-000000000010', '66666666-6666-4666-8666-666666666666', 16,
 'Fui el entrenador brasileño que llevó a Cristal al campeonato de 2002 y luego fui campeón de la Libertadores con São Paulo y selección peruana/brasileña (en mi trayectoria). ¿Quién soy?',
 '["Paulo Autuori","Didí","Tiago Nunes","Enderson Moreira"]'::jsonb, 20),

-- T6.17
('66666666-6666-4666-8666-000000000011', '66666666-6666-4666-8666-666666666666', 17,
 'Soy entrenador peruano, salí campeón como jugador y como DT con Sporting Cristal (2012 y 2020). Mi estilo de juego es muy ofensivo. ¿Quién soy?',
 '["Roberto Mosquera","Juan Carlos Oblitas","Julio César Uribe","Manuel Barreto"]'::jsonb, 20),

-- T6.18
('66666666-6666-4666-8666-000000000012', '66666666-6666-4666-8666-666666666666', 18,
 'Soy extremo/delantero de origen uruguayo nacionalizado peruano, fui figura en el título 2018 con más de 25 goles y muchas asistencias. ¿Quién soy?',
 '["Gabriel Costa","Emanuel Herrera","Marcos López","Jorge Cazulo"]'::jsonb, 20),

-- T6.19
('66666666-6666-4666-8666-000000000013', '66666666-6666-4666-8666-666666666666', 19,
 'Soy el defensor central brasileño que llegó en 2023, me gané el cariño de toda la hinchada celeste por mi entrega y luego fui vendido al Fluminense. ¿Quién soy?',
 '["Ignácio da Silva","Omar Merlo","Renzo Revoredo","Brenner Marlos"]'::jsonb, 20),

-- T6.20
('66666666-6666-4666-8666-000000000014', '66666666-6666-4666-8666-666666666666', 20,
 'Soy mediocampista zurdo, salí campeón con Cristal en 2012 y 2014, fui al Mundial 2018 y regresé al club como uno de los capitanes. ¿Quién soy?',
 '["Yoshimar Yotún","Horacio Calcaterra","Carlos Lobatón","Martín Távara"]'::jsonb, 20),

-- T6.21
('66666666-6666-4666-8666-000000000015', '66666666-6666-4666-8666-666666666666', 21,
 'Fui delantero argentino, llegué para 2024 y sorprendí con una racha goleadora brutal en los primeros meses del campeonato. ¿Quién soy?',
 '["Martín Cauteruccio","Emanuel Herrera","Santiago Silva","Brenner Marlos"]'::jsonb, 20),

-- T6.22
('66666666-6666-4666-8666-000000000016', '66666666-6666-4666-8666-666666666666', 22,
 'Fui el DT que llevó a Sporting Cristal a la final de la Copa Libertadores 1997. Me apodan "El Mago". ¿Quién soy?',
 '["Sergio Markarián","Juan Carlos Oblitas","Marcos Calderón","Daniel Ahmed"]'::jsonb, 20),

-- T6.23
('66666666-6666-4666-8666-000000000017', '66666666-6666-4666-8666-666666666666', 23,
 'Soy conocido como "El Pincel", fui mediocampista zurdo muy elegante, campeón en 2012 y 2014, y autor de muchos golazos de tiro libre. ¿Quién soy?',
 '["Renzo Sheput","Carlos Lobatón","Horacio Calcaterra","Edison Chávez"]'::jsonb, 20),

-- T6.24
('66666666-6666-4666-8666-000000000018', '66666666-6666-4666-8666-666666666666', 24,
 'Soy el lateral derecho formado en el club, debuté muy joven y destaqué en la Libertadores 2023 con un golazo de cabeza frente a The Strongest. ¿Quién soy?',
 '["Jhilmar Lora","Gianfranco Chávez","Johan Madrid","Martín Távara"]'::jsonb, 20),

-- T6.25
('66666666-6666-4666-8666-000000000019', '66666666-6666-4666-8666-666666666666', 25,
 'Soy el delantero formado en Cristal que anotó el gol de "palomita" o goles memorables en los años 90 antes de jugar en la Bundesliga (Alemania) o Chile. ¿Quién soy?',
 '["Flavio Maestri","Andrés Mendoza","Luis Alberto Bonnet","Jorge Soto"]'::jsonb, 20)
on conflict (id) do update set
  quiz_id = excluded.quiz_id,
  orden = excluded.orden,
  enunciado = excluded.enunciado,
  opciones = excluded.opciones,
  tiempo_seg = excluded.tiempo_seg;

-- Claves privadas (correcta_index: 0=A, 1=B, 2=C, 3=D)
insert into public.preguntas_claves (pregunta_id, correcta_index)
values
  ('11111111-1111-4111-8111-000000000001', 2),
  ('11111111-1111-4111-8111-000000000002', 1),
  ('11111111-1111-4111-8111-000000000003', 1),
  ('11111111-1111-4111-8111-000000000004', 0),
  ('11111111-1111-4111-8111-000000000005', 1),
  ('11111111-1111-4111-8111-000000000006', 2),
  ('11111111-1111-4111-8111-000000000007', 0),
  ('11111111-1111-4111-8111-000000000008', 1),
  ('11111111-1111-4111-8111-000000000009', 1),
  ('11111111-1111-4111-8111-00000000000a', 0),
  ('11111111-1111-4111-8111-00000000000b', 1),
  ('11111111-1111-4111-8111-00000000000c', 2),
  ('11111111-1111-4111-8111-00000000000d', 0),
  ('11111111-1111-4111-8111-00000000000e', 0),
  ('11111111-1111-4111-8111-00000000000f', 1),
  ('11111111-1111-4111-8111-000000000010', 1),
  ('11111111-1111-4111-8111-000000000011', 1),
  ('11111111-1111-4111-8111-000000000012', 1),
  ('11111111-1111-4111-8111-000000000013', 2),
  ('11111111-1111-4111-8111-000000000014', 1),
  ('11111111-1111-4111-8111-000000000015', 0),
  ('11111111-1111-4111-8111-000000000016', 1),
  ('11111111-1111-4111-8111-000000000017', 2),
  ('11111111-1111-4111-8111-000000000018', 1),
  ('11111111-1111-4111-8111-000000000019', 1),
  ('22222222-2222-4222-8222-000000000001', 1),
  ('22222222-2222-4222-8222-000000000002', 2),
  ('22222222-2222-4222-8222-000000000003', 1),
  ('22222222-2222-4222-8222-000000000004', 1),
  ('22222222-2222-4222-8222-000000000005', 1),
  ('22222222-2222-4222-8222-000000000006', 1),
  ('22222222-2222-4222-8222-000000000007', 2),
  ('22222222-2222-4222-8222-000000000008', 1),
  ('22222222-2222-4222-8222-000000000009', 1),
  ('22222222-2222-4222-8222-00000000000a', 1),
  ('22222222-2222-4222-8222-00000000000b', 1),
  ('22222222-2222-4222-8222-00000000000c', 1),
  ('22222222-2222-4222-8222-00000000000d', 0),
  ('22222222-2222-4222-8222-00000000000e', 1),
  ('22222222-2222-4222-8222-00000000000f', 0),
  ('22222222-2222-4222-8222-000000000010', 1),
  ('22222222-2222-4222-8222-000000000011', 1),
  ('22222222-2222-4222-8222-000000000012', 0),
  ('22222222-2222-4222-8222-000000000013', 1),
  ('22222222-2222-4222-8222-000000000014', 1),
  ('22222222-2222-4222-8222-000000000015', 0),
  ('22222222-2222-4222-8222-000000000016', 0),
  ('22222222-2222-4222-8222-000000000017', 0),
  ('22222222-2222-4222-8222-000000000018', 1),
  ('22222222-2222-4222-8222-000000000019', 0),
  ('33333333-3333-4333-8333-000000000001', 1),
  ('33333333-3333-4333-8333-000000000002', 1),
  ('33333333-3333-4333-8333-000000000003', 2),
  ('33333333-3333-4333-8333-000000000004', 0),
  ('33333333-3333-4333-8333-000000000005', 1),
  ('33333333-3333-4333-8333-000000000006', 0),
  ('33333333-3333-4333-8333-000000000007', 0),
  ('33333333-3333-4333-8333-000000000008', 0),
  ('33333333-3333-4333-8333-000000000009', 1),
  ('33333333-3333-4333-8333-00000000000a', 0),
  ('33333333-3333-4333-8333-00000000000b', 1),
  ('33333333-3333-4333-8333-00000000000c', 2),
  ('33333333-3333-4333-8333-00000000000d', 2),
  ('33333333-3333-4333-8333-00000000000e', 0),
  ('33333333-3333-4333-8333-00000000000f', 0),
  ('33333333-3333-4333-8333-000000000010', 0),
  ('33333333-3333-4333-8333-000000000011', 0),
  ('33333333-3333-4333-8333-000000000012', 1),
  ('33333333-3333-4333-8333-000000000013', 0),
  ('33333333-3333-4333-8333-000000000014', 0),
  ('33333333-3333-4333-8333-000000000015', 2),
  ('33333333-3333-4333-8333-000000000016', 0),
  ('33333333-3333-4333-8333-000000000017', 2),
  ('33333333-3333-4333-8333-000000000018', 1),
  ('33333333-3333-4333-8333-000000000019', 0),
  ('44444444-4444-4444-8444-000000000001', 1),
  ('44444444-4444-4444-8444-000000000002', 1),
  ('44444444-4444-4444-8444-000000000003', 1),
  ('44444444-4444-4444-8444-000000000004', 2),
  ('44444444-4444-4444-8444-000000000005', 1),
  ('44444444-4444-4444-8444-000000000006', 1),
  ('44444444-4444-4444-8444-000000000007', 1),
  ('44444444-4444-4444-8444-000000000008', 0),
  ('44444444-4444-4444-8444-000000000009', 1),
  ('44444444-4444-4444-8444-00000000000a', 1),
  ('44444444-4444-4444-8444-00000000000b', 1),
  ('44444444-4444-4444-8444-00000000000c', 0),
  ('44444444-4444-4444-8444-00000000000d', 1),
  ('44444444-4444-4444-8444-00000000000e', 0),
  ('44444444-4444-4444-8444-00000000000f', 0),
  ('44444444-4444-4444-8444-000000000010', 1),
  ('44444444-4444-4444-8444-000000000011', 0),
  ('44444444-4444-4444-8444-000000000012', 0),
  ('44444444-4444-4444-8444-000000000013', 0),
  ('44444444-4444-4444-8444-000000000014', 1),
  ('44444444-4444-4444-8444-000000000015', 0),
  ('44444444-4444-4444-8444-000000000016', 0),
  ('44444444-4444-4444-8444-000000000017', 1),
  ('44444444-4444-4444-8444-000000000018', 0),
  ('44444444-4444-4444-8444-000000000019', 0),
  ('55555555-5555-4555-8555-000000000001', 2),
  ('55555555-5555-4555-8555-000000000002', 1),
  ('55555555-5555-4555-8555-000000000003', 1),
  ('55555555-5555-4555-8555-000000000004', 1),
  ('55555555-5555-4555-8555-000000000005', 1),
  ('55555555-5555-4555-8555-000000000006', 1),
  ('55555555-5555-4555-8555-000000000007', 1),
  ('55555555-5555-4555-8555-000000000008', 0),
  ('55555555-5555-4555-8555-000000000009', 1),
  ('55555555-5555-4555-8555-00000000000a', 0),
  ('55555555-5555-4555-8555-00000000000b', 0),
  ('55555555-5555-4555-8555-00000000000c', 1),
  ('55555555-5555-4555-8555-00000000000d', 1),
  ('55555555-5555-4555-8555-00000000000e', 1),
  ('55555555-5555-4555-8555-00000000000f', 1),
  ('55555555-5555-4555-8555-000000000010', 1),
  ('55555555-5555-4555-8555-000000000011', 0),
  ('55555555-5555-4555-8555-000000000012', 0),
  ('55555555-5555-4555-8555-000000000013', 1),
  ('55555555-5555-4555-8555-000000000014', 0),
  ('55555555-5555-4555-8555-000000000015', 1),
  ('55555555-5555-4555-8555-000000000016', 1),
  ('55555555-5555-4555-8555-000000000017', 1),
  ('55555555-5555-4555-8555-000000000018', 1),
  ('55555555-5555-4555-8555-000000000019', 1),
  ('66666666-6666-4666-8666-000000000001', 1),
  ('66666666-6666-4666-8666-000000000002', 1),
  ('66666666-6666-4666-8666-000000000003', 1),
  ('66666666-6666-4666-8666-000000000004', 0),
  ('66666666-6666-4666-8666-000000000005', 1),
  ('66666666-6666-4666-8666-000000000006', 0),
  ('66666666-6666-4666-8666-000000000007', 0),
  ('66666666-6666-4666-8666-000000000008', 1),
  ('66666666-6666-4666-8666-000000000009', 1),
  ('66666666-6666-4666-8666-00000000000a', 0),
  ('66666666-6666-4666-8666-00000000000b', 0),
  ('66666666-6666-4666-8666-00000000000c', 1),
  ('66666666-6666-4666-8666-00000000000d', 1),
  ('66666666-6666-4666-8666-00000000000e', 0),
  ('66666666-6666-4666-8666-00000000000f', 0),
  ('66666666-6666-4666-8666-000000000010', 0),
  ('66666666-6666-4666-8666-000000000011', 0),
  ('66666666-6666-4666-8666-000000000012', 0),
  ('66666666-6666-4666-8666-000000000013', 0),
  ('66666666-6666-4666-8666-000000000014', 0),
  ('66666666-6666-4666-8666-000000000015', 0),
  ('66666666-6666-4666-8666-000000000016', 0),
  ('66666666-6666-4666-8666-000000000017', 0),
  ('66666666-6666-4666-8666-000000000018', 0),
  ('66666666-6666-4666-8666-000000000019', 0)
on conflict (pregunta_id) do update set
  correcta_index = excluded.correcta_index;
