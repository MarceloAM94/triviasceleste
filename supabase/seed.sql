-- =============================================================================
-- TriviaSCeleste — Seed de preguntas (100% Sporting Cristal)
-- 25 preguntas verificadas con fuentes. Cada partida toma 10 de forma estable
-- y pseudoaleatoria por sala (md5(sala_id || pregunta_id)).
-- Fuentes indicadas en comentarios por pregunta; revisar antes de producción.
-- =============================================================================

insert into public.quizzes (id, titulo, descripcion)
values (
  '11111111-1111-4111-8111-111111111111',
  'Sporting Cristal: historia, títulos y récords',
  '25 preguntas sobre el Club Sporting Cristal: fundación, campeonatos, partidos emblemáticos, Copa Libertadores 1997, jugadores y estadísticas.'
)
on conflict (id) do update set
  titulo = excluded.titulo,
  descripcion = excluded.descripcion;

insert into public.preguntas (id, quiz_id, orden, enunciado, opciones, tiempo_seg)
values
-- 1. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000001', '11111111-1111-4111-8111-111111111111', 1,
 '¿En qué fecha fue fundado el Club Sporting Cristal?',
 '["13 de diciembre de 1955", "14 de diciembre de 1955", "13 de noviembre de 1955", "12 de diciembre de 1955"]'::jsonb, 20),

-- 2. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000002', '11111111-1111-4111-8111-111111111111', 2,
 '¿Cuál fue la denominación original del club al momento de su fundación?',
 '["Club Sporting Cristal", "Club Sporting Cristal Backus", "Sporting Cristal de Lima", "Club Deportivo Cristal Backus"]'::jsonb, 20),

-- 3. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000003', '11111111-1111-4111-8111-111111111111', 3,
 '¿Quiénes fundaron Sporting Cristal en 1955?',
 '["Manuel Prado y Clara de Prado", "Augusto B. Leguía y María Leguía", "Luis Alberto Sánchez y Elena de Sánchez", "Ricardo Bentín Mujica y Esther Grande de Bentín"]'::jsonb, 20),

-- 4. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000004', '11111111-1111-4111-8111-111111111111', 4,
 '¿Cuáles son los colores tradicionales de Sporting Cristal?',
 '["Celeste y blanco", "Azul y blanco", "Celeste y rojo", "Blanco y negro"]'::jsonb, 20),

-- 5. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000005', '11111111-1111-4111-8111-111111111111', 5,
 '¿Por qué se conoce a Sporting Cristal como «el club que nació campeón»?',
 '["Por ganar la Copa Libertadores en su primer año", "Por conquistar el campeonato peruano de 1956 en su primera temporada", "Por ganar el Torneo Descentralizado en 1955", "Por ser campeón en 1961 tras un desempate"]'::jsonb, 20),

-- 6. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000006', '11111111-1111-4111-8111-111111111111', 6,
 '¿Cómo se titula el himno oficial de Sporting Cristal?',
 '["Fuerza Cristal", "Somos Celestes", "La Fuerza Ganadora", "La Máquina Celeste"]'::jsonb, 20),

-- 7. Fuente: https://es.wikipedia.org/wiki/Estadio_Alberto_Gallardo
('11111111-1111-4111-8111-000000000007', '11111111-1111-4111-8111-111111111111', 7,
 '¿Cómo se denomina desde 2012 el estadio donde Sporting Cristal juega de local desde 1995?',
 '["Estadio Nacional", "Estadio Alejandro Villanueva", "Estadio Monumental", "Estadio Alberto Gallardo"]'::jsonb, 20),

-- 8. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000008', '11111111-1111-4111-8111-111111111111', 8,
 '¿Quién fue el primer entrenador de Sporting Cristal y el primero en ganar un título con el club?',
 '["Luis Tirado", "Juan Honores", "Marcos Calderón", "Carlos Peucelle"]'::jsonb, 20),

-- 9. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000009', '11111111-1111-4111-8111-111111111111', 9,
 '¿Por qué marcador venció Sporting Cristal a Alianza Lima en el partido extra por el título de 1961?',
 '["1-0", "2-1", "2-0", "3-1"]'::jsonb, 20),

-- 10. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-00000000000a', '11111111-1111-4111-8111-111111111111', 10,
 '¿A qué equipo venció Sporting Cristal 2-1 en el partido extra para coronarse campeón de 1968?',
 '["Alianza Lima", "Universitario", "Sport Boys", "Juan Aurich"]'::jsonb, 20),

-- 11. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-00000000000b', '11111111-1111-4111-8111-111111111111', 11,
 '¿Cuántos partidos consecutivos sin derrotas acumuló Sporting Cristal en la Copa Libertadores entre 1962 y 1969?',
 '["12", "15", "17", "21"]'::jsonb, 20),

-- 12. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-00000000000c', '11111111-1111-4111-8111-111111111111', 12,
 '¿Quién era el entrenador de Sporting Cristal cuando ganó el título de 1988 venciendo 2-1 a Universitario en tiempo suplementario?',
 '["Didí", "Alberto Gallardo", "Juan Carlos Oblitas", "Sergio Markarián"]'::jsonb, 20),

-- 13. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-00000000000d', '11111111-1111-4111-8111-111111111111', 13,
 '¿Quién fue el goleador del Campeonato Descentralizado 1991 con 25 anotaciones para Sporting Cristal?',
 '["Juan Caballero", "Flavio Maestri", "Horacio Baldessari", "Julinho"]'::jsonb, 20),

-- 14. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-00000000000e', '11111111-1111-4111-8111-111111111111', 14,
 '¿Qué jugador anotó el gol del 1-1 ante Universitario que aseguró el título de 1996 y el primer tricampeonato del fútbol profesional peruano?',
 '["Roberto Palacios", "Pedro Garay", "Nolberto Solano", "Jorge Soto"]'::jsonb, 20),

-- 15. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-00000000000f', '11111111-1111-4111-8111-111111111111', 15,
 '¿En qué año Sporting Cristal goleó 4-0 de visita a Alianza Lima en el Estadio Alejandro Villanueva, frente al plantel apodado «los potrillos»?',
 '["1983", "1987", "1990", "1995"]'::jsonb, 20),

-- 16. Fuente: https://espndeportes.espn.com/futbol/copa-libertadores/nota/_/id/8547091/el-grato-recuerdo-de-sporting-cristal-ante-racing-en-la-copa-libertadores-1997
('11111111-1111-4111-8111-000000000010', '11111111-1111-4111-8111-111111111111', 16,
 '¿A qué club argentino eliminó Sporting Cristal en las semifinales de la Copa Libertadores 1997 con un global de 6-4?',
 '["Racing Club", "Vélez Sarsfield", "Bolívar", "Colo-Colo"]'::jsonb, 20),

-- 17. Fuente: https://es.wikipedia.org/wiki/Final_de_la_Copa_Libertadores_1997
('11111111-1111-4111-8111-000000000011', '11111111-1111-4111-8111-111111111111', 17,
 '¿Qué club fue el rival de Sporting Cristal en la final de la Copa Libertadores 1997?',
 '["Grêmio", "Santos", "Cruzeiro", "Palmeiras"]'::jsonb, 20),

-- 18. Fuente: https://es.wikipedia.org/wiki/Final_de_la_Copa_Libertadores_1997
('11111111-1111-4111-8111-000000000012', '11111111-1111-4111-8111-111111111111', 18,
 '¿Quién anotó el único gol de la final de la Copa Libertadores 1997?',
 '["Marcelo Ramos", "Elivélton", "Ricardinho", "Fabinho"]'::jsonb, 20),

-- 19. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000013', '11111111-1111-4111-8111-111111111111', 19,
 '¿Qué jugador de Sporting Cristal anotó el gol del triunfo 1-0 sobre Cienciano en la final nacional de 2005, disputada en la UNSA de Arequipa?',
 '["Jorge Soto", "Luis Alberto Bonnet", "Sergio Leal", "Carlos Zegarra"]'::jsonb, 20),

-- 20. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000014', '11111111-1111-4111-8111-111111111111', 20,
 '¿Cuál fue el marcador global con el que Sporting Cristal venció a Alianza Lima en la final del Torneo Descentralizado 2018?',
 '["7-1", "4-2", "5-2", "3-0"]'::jsonb, 20),

-- 21. Fuente: https://www.espn.com.pe/futbol/peru/nota/_/id/6829235/emanuel-herrera-el-maximo-goleador-en-un-mismo-torneo
('11111111-1111-4111-8111-000000000015', '11111111-1111-4111-8111-111111111111', 21,
 '¿Cuántos goles anotó Emanuel Herrera en la temporada 2018, estableciendo el récord de goles en una temporada de la Primera División del Perú?',
 '["29", "32", "35", "40"]'::jsonb, 20),

-- 22. Fuente: https://es.wikipedia.org/wiki/Anexo:Palmar%C3%A9s_del_Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000016', '11111111-1111-4111-8111-111111111111', 22,
 '¿Cuántos títulos de Primera División del Perú conquistó Sporting Cristal entre 1956 y 2020?',
 '["18", "20", "19", "21"]'::jsonb, 20),

-- 23. Fuente: https://es.wikipedia.org/wiki/Club_Sporting_Cristal
('11111111-1111-4111-8111-000000000017', '11111111-1111-4111-8111-111111111111', 23,
 '¿Qué futbolista ostenta el récord de más partidos disputados con Sporting Cristal (566 encuentros)?',
 '["Jorge Soto", "Alberto Gallardo", "Roberto Palacios", "Alfredo Quesada"]'::jsonb, 20),

-- 24. Fuente: https://www.espn.com.pe/futbol/copa-sudamericana/nota/_/id/9083154/lecciones-de-la-participacion-de-sporting-cristal-en-la-copa-sudamericana
('11111111-1111-4111-8111-000000000018', '11111111-1111-4111-8111-111111111111', 24,
 '¿En qué instancia fue eliminado Sporting Cristal en la Copa Sudamericana 2021, su mejor campaña en ese torneo?',
 '["Octavos de final", "Cuartos de final", "Semifinales", "Fase de grupos"]'::jsonb, 20),

-- 25. Fuente: https://www.infobae.com/peru/deportes/2024/10/27/sporting-cristal-batio-el-record-de-la-maxima-goleada-en-la-historia-del-futbol-peruano-tras-humillar-12-0-a-union-comercio/
('11111111-1111-4111-8111-000000000019', '11111111-1111-4111-8111-111111111111', 25,
 '¿A qué equipo goleó Sporting Cristal 12-0 el 27 de octubre de 2024, la mayor goleada de la historia del fútbol peruano?',
 '["Defensor Lima", "Sport Boys", "Alianza Atlético", "Unión Comercio"]'::jsonb, 20)
on conflict (id) do update set
  orden = excluded.orden,
  enunciado = excluded.enunciado,
  opciones = excluded.opciones,
  tiempo_seg = excluded.tiempo_seg;

-- Claves privadas (correcta_index: 0=A, 1=B, 2=C, 3=D)
insert into public.preguntas_claves (pregunta_id, correcta_index)
values
  ('11111111-1111-4111-8111-000000000001', 0),
  ('11111111-1111-4111-8111-000000000002', 1),
  ('11111111-1111-4111-8111-000000000003', 3),
  ('11111111-1111-4111-8111-000000000004', 0),
  ('11111111-1111-4111-8111-000000000005', 1),
  ('11111111-1111-4111-8111-000000000006', 2),
  ('11111111-1111-4111-8111-000000000007', 3),
  ('11111111-1111-4111-8111-000000000008', 0),
  ('11111111-1111-4111-8111-000000000009', 2),
  ('11111111-1111-4111-8111-00000000000a', 3),
  ('11111111-1111-4111-8111-00000000000b', 2),
  ('11111111-1111-4111-8111-00000000000c', 1),
  ('11111111-1111-4111-8111-00000000000d', 2),
  ('11111111-1111-4111-8111-00000000000e', 3),
  ('11111111-1111-4111-8111-00000000000f', 1),
  ('11111111-1111-4111-8111-000000000010', 0),
  ('11111111-1111-4111-8111-000000000011', 2),
  ('11111111-1111-4111-8111-000000000012', 1),
  ('11111111-1111-4111-8111-000000000013', 3),
  ('11111111-1111-4111-8111-000000000014', 0),
  ('11111111-1111-4111-8111-000000000015', 3),
  ('11111111-1111-4111-8111-000000000016', 1),
  ('11111111-1111-4111-8111-000000000017', 0),
  ('11111111-1111-4111-8111-000000000018', 1),
  ('11111111-1111-4111-8111-000000000019', 3)
on conflict (pregunta_id) do update set
  correcta_index = excluded.correcta_index;
