# Banco de Preguntas y Especificación de Seeds — triviaSCeleste

> **NOTA IMPORTANTE PARA OPENCODE:**
> 1. **Implementación de Seeds:** Encárgate de crear e implementar los scripts de *seeds* (por ejemplo, `seed.sql` para Supabase/PostgreSQL o un script de seeding equivalente) para insertar las **6 temáticas (`quizzes`)** y sus **150 preguntas (`preguntas`, 25 por cada temática)** en la base de datos.
> 2. **Selección Rotativa de 10 Preguntas por Trivia:** Cada partida de trivia consiste exactamente en **10 preguntas**. Al crear o iniciar una sala de una temática específica, la lógica debe seleccionar **10 preguntas aleatorias/rotativas** del *pool* de 25 preguntas disponibles para esa temática (`ORDER BY random() LIMIT 10` o mezcla tipo *Fisher-Yates* en backend/cliente sin repetir preguntas en la misma partida). Idealmente, si se juegan partidas consecutivas, se debe priorizar la rotación para no repetir inmediatamente las preguntas de la ronda anterior.

---

## 1. Partidos Históricos

1. **¿Con qué marcador derrotó Sporting Cristal a Racing Club en Lima por las semifinales de la Copa Libertadores 1997?**
   - A) 2-0
   - B) 3-1
   - C) 4-1
   - D) 5-1
   - **Respuesta correcta:** C) 4-1

2. **¿En qué estadio disputó Sporting Cristal su primera final de la Copa Libertadores 1997 como local ante Cruzeiro?**
   - A) Estadio San Martín de Porres
   - B) Estadio Nacional de Lima
   - C) Estadio Alejandro Villanueva
   - D) Estadio Monumental
   - **Respuesta correcta:** B) Estadio Nacional de Lima

3. **¿Cuál fue el marcador global con el que Sporting Cristal venció a Juan Aurich en el tercer partido definitorio de la final de 2014 en Trujillo?**
   - A) 2-1
   - B) 3-2
   - C) 4-3
   - D) 1-0
   - **Respuesta correcta:** B) 3-2

4. **¿Qué rival enfrentó Sporting Cristal en el histórico 6-1 en Trujillo que le valió la clasificación a la final del Descentralizado 1996?**
   - A) Carlos A. Mannucci
   - B) Deportivo Municipal
   - C) Atlético Torino
   - D) Alianza Atlético
   - **Respuesta correcta:** A) Carlos A. Mannucci

5. **¿Cuál fue el marcador de la goleada de Sporting Cristal sobre Alianza Lima en la primera final nacional de 2018 en Matute?**
   - A) 3-0
   - B) 4-1
   - C) 2-0
   - D) 5-2
   - **Respuesta correcta:** B) 4-1

6. **¿Contra qué equipo jugó Sporting Cristal en la recordada final de 2018 en el Estadio Nacional que terminó 3-0 a favor de los celestes?**
   - A) FBC Melgar
   - B) Universitario de Deportes
   - C) Alianza Lima
   - D) Real Garcilaso
   - **Respuesta correcta:** C) Alianza Lima

7. **¿Cómo terminó el partido de ida de la final de la Copa Libertadores 1997 entre Sporting Cristal y Cruzeiro en Lima?**
   - A) 0-0
   - B) 1-0
   - C) 0-1
   - D) 1-1
   - **Respuesta correcta:** A) 0-0

8. **¿Qué equipo derrotó Sporting Cristal en la final de 2020 para consagrarse campeón en plena pandemia?**
   - A) Sport Huancayo
   - B) Universitario de Deportes
   - C) Alianza Lima
   - D) Ayacucho FC
   - **Respuesta correcta:** B) Universitario de Deportes

9. **¿Con qué marcador venció Sporting Cristal a Universitario en la ida de la final 2020?**
   - A) 1-0
   - B) 2-1
   - C) 3-1
   - D) 2-0
   - **Respuesta correcta:** B) 2-1

10. **¿Qué rival fue derrotado por Sporting Cristal en la definición del título nacional de 1991 por penales?**
    - A) Universitario de Deportes
    - B) Sport Boys
    - C) Alianza Lima
    - D) FBC Melgar
    - **Respuesta correcta:** A) Universitario de Deportes

11. **¿En qué año se produjo el recordado 11-1 de Sporting Cristal ante Defensor Lima por el torneo local?**
    - A) 1992
    - B) 1994
    - C) 1996
    - D) 1998
    - **Respuesta correcta:** B) 1994

12. **¿Cuál fue el resultado del partido en que Sporting Cristal eliminó a Nacional de Paraguay en la Fase 2 de la Libertadores 2023 en Lima?**
    - A) 3-1
    - B) 4-1
    - C) 5-1
    - D) 4-0
    - **Respuesta correcta:** C) 5-1

13. **¿A qué club venció Sporting Cristal en el Estadio Nacional para lograr la clasificación a fase de grupos de la Libertadores 2023 con gol agónico de Ignacio da Silva?**
    - A) Huracán
    - B) Nacional de Paraguay
    - C) Always Ready
    - D) Barcelona SC
    - **Respuesta correcta:** A) Huracán

14. **¿Qué marcador obtuvo Sporting Cristal ante FBC Melgar en el partido de vuelta de la final 2016 en el Estadio Nacional?**
    - A) 0-0
    - B) 1-0
    - C) 2-1
    - D) 1-1
    - **Respuesta correcta:** A) 0-0

15. **¿Con qué resultado ganó Sporting Cristal el partido de ida de la final 2012 ante Real Garcilaso en Cusco?**
    - A) 0-1
    - B) 1-0
    - C) 2-0
    - D) 1-1
    - **Respuesta correcta:** B) 1-0

16. **¿En qué partido Sporting Cristal remontó un 0-2 para terminar venciendo 3-2 a Vélez Sarsfield en Lima en la Libertadores 1997?**
    - A) Cuartos de final
    - B) Octavos de final
    - C) Fase de grupos
    - D) Semifinales
    - **Respuesta correcta:** B) Octavos de final

17. **¿Cuál fue el marcador final del partido entre Sporting Cristal y Bolívar en la Libertadores 1997 donde Cristal avanzó a semifinales?**
    - A) 2-0
    - B) 3-0
    - C) 3-1
    - D) 1-0
    - **Respuesta correcta:** B) 3-0

18. **¿Qué club derrotó Sporting Cristal en el partido que inauguró oficialmente el Estadio San Martín de Porres (hoy Alberto Gallardo) en 1995?**
    - A) Alianza Lima
    - B) Cienciano
    - C) Universitario
    - D) Deportivo Pesquero
    - **Respuesta correcta:** B) Cienciano

19. **¿Con qué resultado venció Sporting Cristal a Cienciano en la inauguración del estadio de 1995?**
    - A) 4-0
    - B) 5-0
    - C) 6-0
    - D) 3-0
    - **Respuesta correcta:** C) 6-0

20. **¿Qué equipo venció Sporting Cristal en el tercer partido extra de la final 2002?**
    - A) Alianza Lima
    - B) Universitario de Deportes
    - C) Cienciano
    - D) Coronel Bolognesi
    - **Respuesta correcta:** B) Universitario de Deportes

21. **¿En qué estadio se jugó el recordado triunfo de Sporting Cristal sobre Alianza Lima por 2-0 en la final única de 2005?**
    - A) Estadio Nacional
    - B) Estadio Alejandro Villanueva
    - C) Estadio Mansiche
    - D) Estadio San Martín de Porres
    - **Respuesta correcta:** A) Estadio Nacional

22. **¿Con qué marcador terminó el partido de Sporting Cristal ante Alianza Lima en la final nacional de 2021 (ida)?**
    - A) 0-0
    - B) 1-0 a favor de Alianza
    - C) 1-0 a favor de Cristal
    - D) 2-1 a favor de Alianza
    - **Respuesta correcta:** B) 1-0 a favor de Alianza

23. **¿A qué equipo argentino venció Sporting Cristal 2-1 en Buenos Aires en la Copa Libertadores 2004?**
    - A) Boca Juniors
    - B) River Plate
    - C) Rosario Central
    - D) San Lorenzo
    - **Respuesta correcta:** C) Rosario Central

24. **¿Qué equipo eliminó Sporting Cristal en la final de la Copa Bicentenario 2021?**
    - A) Alianza Lima
    - B) Carlos A. Mannucci
    - C) Sport Boys
    - D) FBC Melgar
    - **Respuesta correcta:** B) Carlos A. Mannucci

25. **¿Con qué resultado venció Sporting Cristal a Always Ready en Lima en la Libertadores 2024 (aunque no alcanzó en el global)?**
    - A) 2-1
    - B) 3-1
    - C) 4-1
    - D) 3-0
    - **Respuesta correcta:** B) 3-1

---

## 2. Jugadores Memorables

1. **¿Quién es el máximo goleador histórico de Sporting Cristal en torneos oficiales?**
   - A) Luis Alberto Bonnet
   - B) Jorge Soto
   - C) Julinho
   - D) Roberto Palacios
   - **Respuesta correcta:** B) Jorge Soto

2. **¿Con qué dorsal se hizo inmortal Roberto "El Chorri" Palacios en Sporting Cristal?**
   - A) 7
   - B) 8
   - C) 10
   - D) 11
   - **Respuesta correcta:** C) 10

3. **¿Qué futbolista es el jugador con más partidos disputados en la historia de Sporting Cristal?**
   - A) Erick Delgado
   - B) Jorge Soto
   - C) Carlos Lobatón
   - D) Julinho
   - **Respuesta correcta:** B) Jorge Soto

4. **¿Qué delantero argentino se convirtió en ídolo celeste tras ganar el bicampeonato 2002 y 2005 con sus goles?**
   - A) Emanuel Herrera
   - B) Luis Alberto Bonnet
   - C) Sergio Leal
   - D) Alejandro Hohberg
   - **Respuesta correcta:** B) Luis Alberto Bonnet

5. **¿Cuál fue el nombre del arquero titular de Sporting Cristal durante la histórica campaña de la Libertadores 1997?**
   - A) Miguel Miranda
   - B) Julio César Balerio
   - C) Erick Delgado
   - D) Óscar Ibáñez
   - **Respuesta correcta:** B) Julio César Balerio

6. **¿Qué delantero uruguayo rompió récords de goles en 2018 con la camiseta de Sporting Cristal?**
   - A) Santiago Silva
   - B) Emanuel Herrera
   - C) Diego Ifrán
   - D) Gabriel Costa
   - **Respuesta correcta:** B) Emanuel Herrera

7. **¿Cuántos goles anotó Emanuel Herrera en el Descentralizado 2018 con Sporting Cristal?**
   - A) 35
   - B) 38
   - C) 40
   - D) 42
   - **Respuesta correcta:** C) 40

8. **¿Qué brasileño es recordado por su velocidad, regate y los goles en el tricampeonato 94-95-96?**
   - A) Flavio Maestri
   - B) Julinho
   - C) Nolberto Solano
   - D) Alex Magallanes
   - **Respuesta correcta:** B) Julinho

9. **¿Qué lateral-volante celeste es recordado por sus tiros libres y su paso por Boca Juniors tras brillar en Cristal?**
   - A) Percy Olivares
   - B) Nolberto Solano
   - C) Pedro Garay
   - D) Martín Hidalgo
   - **Respuesta correcta:** B) Nolberto Solano

10. **¿Qué mediocampista y capitán levantó las copas nacionales de 2012, 2014, 2016 y 2018?**
    - A) Jorge Cazulo
    - B) Carlos Lobatón
    - C) Horacio Calcaterra
    - D) Josepmir Ballón
    - **Respuesta correcta:** B) Carlos Lobatón

11. **¿De qué país es originario el histórico volante Jorge "Piqui" Cazulo?**
    - A) Argentina
    - B) Uruguay
    - C) Paraguay
    - D) Chile
    - **Respuesta correcta:** B) Uruguay

12. **¿Qué delantero peruano fue formado en Sporting Cristal y se convirtió en el goleador histórico de la selección peruana por muchos años antes de Paolo Guerrero?**
    - A) Claudio Pizarro
    - B) Flavio Maestri
    - C) Teófilo Cubillas
    - D) Roberto Palacios
    - **Respuesta correcta:** B) Flavio Maestri

13. **¿Qué jugador paraguayo fue capitán del equipo en la campaña de la Copa Libertadores 1997?**
    - A) Pedro Garay
    - B) Luis Alberto Bonnet
    - C) Jorge Soto
    - D) Julio Rivera
    - **Respuesta correcta:** A) Pedro Garay

14. **¿Qué ídolo histórico de Sporting Cristal llevaba el apodo de "El Viejo" y fue referente del mediocampo en los años 90?**
    - A) Julio Rivera
    - B) Pedro Garay
    - C) Jorge Soto
    - D) Erick Torres
    - **Respuesta correcta:** B) Pedro Garay

15. **¿Qué delantero nacido en Brasil fue goleador en el título nacional de 1961 con Sporting Cristal?**
    - A) Alberto Gallardo
    - B) Faustino Delgado
    - C) Oswaldo Ramírez
    - D) Jorge Nicolini
    - **Respuesta correcta:** A) Alberto Gallardo

16. **¿Qué futbolista es conocido como "El Jet" en la historia de Sporting Cristal?**
    - A) Oswaldo Ramírez
    - B) Alberto Gallardo
    - C) Julio César Uribe
    - D) Roberto Mosquera
    - **Respuesta correcta:** B) Alberto Gallardo

17. **¿Qué mediocampista de clase mundial apodado "El Diamante" inició y brilló en Sporting Cristal antes de ir a Italia?**
    - A) Héctor Chumpitaz
    - B) Julio César Uribe
    - C) Juan Carlos Oblitas
    - D) Ramón Mifflin
    - **Respuesta correcta:** B) Julio César Uribe

18. **¿Qué defensor central y capitán de la Selección Peruana jugó en Sporting Cristal en los años 70 y 80?**
    - A) Héctor Chumpitaz
    - B) Rubén Díaz
    - C) Jaime Duarte
    - D) Percy Rojas
    - **Respuesta correcta:** A) Héctor Chumpitaz

19. **¿Qué arquero formado en la cantera celeste debutó en 2002 y se convirtió en referente durante más de una década?**
    - A) Diego Penny
    - B) Erick Delgado
    - C) Renato Solís
    - D) Patricio Álvarez
    - **Respuesta correcta:** B) Erick Delgado

20. **¿Qué delantero peruano-uruguayo fue pieza clave en el título 2018 antes de emigrar a Colo-Colo?**
    - A) Emanuel Herrera
    - B) Gabriel Costa
    - C) Irven Ávila
    - D) Christopher Olivares
    - **Respuesta correcta:** B) Gabriel Costa

21. **¿Qué delantero peruano es conocido como "El Cholito" y ha conquistado múltiples títulos con la camiseta celeste?**
    - A) Irven Ávila
    - B) Brenner Marlos
    - C) Martín Cauteruccio
    - D) Junior Ross
    - **Respuesta correcta:** A) Irven Ávila

22. **¿Qué volante de contención y capitán fue pieza clave en el título de 2016 y 2018?**
    - A) Josepmir Ballón
    - B) Horacio Calcaterra
    - C) Yoshimar Yotún
    - D) Jesús Pretell
    - **Respuesta correcta:** A) Josepmir Ballón

23. **¿Qué extremo izquierdo campeón en 2012 y 2014 regresó al club años después como referente y capitán?**
    - A) Yoshimar Yotún
    - B) Renzo Sheput
    - C) William Chiroque
    - D) Edison Chávez
    - **Respuesta correcta:** A) Yoshimar Yotún

24. **¿Qué delantero argentino se destacó con una racha goleadora histórica al inicio de la temporada 2024?**
    - A) Emanuel Herrera
    - B) Martín Cauteruccio
    - C) Santiago Silva
    - D) Brenner Marlos
    - **Respuesta correcta:** B) Martín Cauteruccio

25. **¿Qué futbolista brasileño fue el goleador y figura del equipo en la temporada 1996 bajo el mando de Sergio Markarián?**
    - A) Julinho
    - B) Zé Carlos
    - C) Flavio Maestri
    - D) Alex Magallanes
    - **Respuesta correcta:** A) Julinho

---

## 3. Goles Históricos

1. **¿Quién marcó el recordado gol olímpico en el Estadio Nacional contra Juan Aurich en 2014 (o el gol de media cancha más icónico de Cristal)?**
   - A) Jorge Cazulo
   - B) Carlos Lobatón
   - C) Horacio Calcaterra
   - D) Renzo Sheput
   - **Respuesta correcta:** B) Carlos Lobatón

2. **¿Qué jugador anotó el gol agónico en el minuto 90+7 ante Huracán para meter a Cristal en la fase de grupos de la Libertadores 2023?**
   - A) Alejandro Hohberg
   - B) Irven Ávila
   - C) Ignacio da Silva
   - D) Martín Távara
   - **Respuesta correcta:** B) Irven Ávila

3. **¿Qué futbolista marcó el gol de la victoria celeste ante Juan Aurich en la definición del título 2014 en Trujillo (el 3-2 final en tiempo extra)?**
   - A) Irven Ávila
   - B) Sergio Blanco
   - C) Edinson Chávez
   - D) Jorge Cazulo
   - **Respuesta correcta:** C) Edinson Chávez

4. **¿Quién anotó el primer gol de Sporting Cristal en la final de ida de 2018 ante Alianza Lima en Matute?**
   - A) Marcos López
   - B) Emanuel Herrera
   - C) Renzo Revoredo
   - D) Gabriel Costa
   - **Respuesta correcta:** A) Marcos López

5. **¿Quién convirtió el gol del empate 1-1 ante Universitario en la final de vuelta 2020 que selló el título 20?**
   - A) Emanuel Herrera
   - B) Armando Alfageme (autogol)
   - C) Horacio Calcaterra
   - D) Jorge Cazulo
   - **Respuesta correcta:** B) Armando Alfageme (autogol)

6. **¿Qué jugador hizo el gol de la clasificación celeste ante Racing Club en Lima (el cuarto gol del 4-1 en 1997)?**
   - A) Jorge Soto
   - B) Nolberto Solano
   - C) Luis Alberto Bonnet
   - D) Julinho
   - **Respuesta correcta:** A) Jorge Soto

7. **¿Quién anotó el único gol en el partido de ida de la final 2012 ante Real Garcilaso en Cusco?**
   - A) Junior Ross
   - B) Irven Ávila
   - C) Hernán Rengifo
   - D) Renzo Sheput
   - **Respuesta correcta:** A) Junior Ross

8. **¿Qué delantero convirtió el doblete en el 3-0 ante Alianza Lima en la final de vuelta 2018? (Uno de ellos fue de penal)**
   - A) Emanuel Herrera
   - B) Gabriel Costa
   - C) Jorge Cazulo
   - D) Marcos López
   - **Respuesta correcta:** A) Emanuel Herrera

9. **¿Quién marcó el recordado gol de larga distancia ante River Plate en la Libertadores 1996?**
   - A) Nolberto Solano
   - B) Roberto Palacios
   - C) Jorge Soto
   - D) Julinho
   - **Respuesta correcta:** B) Roberto Palacios

10. **¿Qué jugador marcó el primer gol de la remontada 3-2 frente a Vélez Sarsfield en la Libertadores 1997?**
    - A) Jorge Soto
    - B) Julinho
    - C) Luis Alberto Bonnet
    - D) Nolberto Solano
    - **Respuesta correcta:** A) Jorge Soto

11. **¿Qué futbolista anotó el gol del triunfo en el minuto 90 ante Bolívar en Lima en cuartos de final de la Libertadores 1997?**
    - A) Nolberto Solano
    - B) Jorge Soto
    - C) Julinho
    - D) Luis Alberto Bonnet
    - **Respuesta correcta:** B) Jorge Soto

12. **¿Quién anotó el histórico gol de tiro libre con el que Cristal venció 1-0 a Universitario en el primer partido de la final 1998?**
    - A) Roberto Palacios
    - B) Andrés Mendoza
    - C) Jorge Soto
    - D) Germán Pinillos
    - **Respuesta correcta:** C) Jorge Soto

13. **¿Qué delantero marcó el gol del triunfo de Sporting Cristal ante Alianza Lima en la final única de 2005 (1-0)?**
    - A) Luis Alberto Bonnet
    - B) Henry Quinteros
    - C) Jorge Soto
    - D) Carlos Zegarra
    - **Respuesta correcta:** C) Jorge Soto

14. **¿Quién anotó el gol de Cristal en la final de ida del 2016 ante Melgar en Arequipa?**
    - A) Diego Ifrán
    - B) Carlos Lobatón
    - C) Horacio Calcaterra
    - D) Santiago Silva
    - **Respuesta correcta:** A) Diego Ifrán

15. **¿Qué futbolista anotó el recordado golazo de tijera / chalaca ante Universitario en 1994?**
    - A) Flavio Maestri
    - B) Roberto Palacios
    - C) Julinho
    - D) Jorge Soto
    - **Respuesta correcta:** A) Flavio Maestri

16. **¿Quién marcó el último penal en la definición de 1991 frente a Universitario?**
    - A) Horacio Baldessari
    - B) Roberto Palacios
    - C) Percy Olivares
    - D) Pablo Zegarra
    - **Respuesta correcta:** A) Horacio Baldessari

17. **¿Qué futbolista anotó el gol número 100 de Sporting Cristal en Copa Libertadores?**
    - A) Jorge Soto
    - B) Julinho
    - C) Flavio Maestri
    - D) Luis Alberto Bonnet
    - **Respuesta correcta:** A) Jorge Soto

18. **¿Quién convirtió el gol de la victoria ante Juan Aurich en el primer partido de la final 2014 en Chiclayo (2-2 final)?**
    - A) José Carlos Fernández
    - B) Irven Ávila
    - C) Carlos Lobatón
    - D) Sergio Blanco
    - **Respuesta correcta:** B) Irven Ávila

19. **¿Qué jugador anotó el golazo desde casi la mitad de la cancha ante Unión Comercio en 2014?**
    - A) Carlos Lobatón
    - B) Renzo Sheput
    - C) Jorge Cazulo
    - D) Yoshimar Yotún
    - **Respuesta correcta:** A) Carlos Lobatón

20. **¿Quién marcó el gol de la victoria celeste 1-0 frente a Nacional en Asunción o el primer gol del 5-1 en Lima 2023?**
    - A) Irven Ávila
    - B) Ignácio da Silva
    - C) Jhilmar Lora
    - D) Brenner Marlos
    - **Respuesta correcta:** A) Irven Ávila

21. **¿Qué defensor anotó de cabeza el gol del triunfo ante The Strongest en Lima por la Libertadores 2023?**
    - A) Ignácio da Silva
    - B) Gianfranco Chávez
    - C) Jhilmar Lora
    - D) Rafael Lutiger
    - **Respuesta correcta:** C) Jhilmar Lora

22. **¿Quién anotó el primer gol de Sporting Cristal en la final de 2018 vuelta (el 3-0 ante Alianza)?**
    - A) Jorge Cazulo
    - B) Emanuel Herrera
    - C) Gabriel Costa
    - D) Marcos López
    - **Respuesta correcta:** A) Jorge Cazulo

23. **¿Qué jugador marcó el gol de penal que le dio el triunfo 2-1 a Cristal ante Universitario en la final de ida 2020?**
    - A) Emanuel Herrera
    - B) Horacio Calcaterra
    - C) Jorge Cazulo
    - D) Nilson Loyola
    - **Respuesta correcta:** C) Jorge Cazulo

24. **¿Qué futbolista anotó el recordado "gol de rabona" con Sporting Cristal en un partido del torneo local?**
    - A) Carlos Lobatón
    - B) Roberto Palacios
    - C) Julinho
    - D) Renzo Sheput
    - **Respuesta correcta:** B) Roberto Palacios

25. **¿Quién anotó el gol de la victoria celeste ante Fluminense o el primer gol del empate 1-1 en el Maracaná por Libertadores 2023?**
    - A) Brenner Marlos
    - B) Ignácio da Silva
    - C) Alejandro Hohberg
    - D) Irven Ávila
    - **Respuesta correcta:** A) Brenner Marlos

---

## 4. Títulos y Campañas

1. **¿En qué año se fundó oficialmente el Club Sporting Cristal?**
   - A) 1954
   - B) 1955
   - C) 1956
   - D) 1957
   - **Respuesta correcta:** B) 1955

2. **¿En qué año ganó Sporting Cristal su primer campeonato profesional de Primera División?**
   - A) 1955
   - B) 1956
   - C) 1961
   - D) 1968
   - **Respuesta correcta:** B) 1956

3. **¿En qué tres años consecutivos consiguió Sporting Cristal el histórico Tricampeonato Nacional?**
   - A) 1991, 1992, 1993
   - B) 1994, 1995, 1996
   - C) 1995, 1996, 1997
   - D) 1992, 1993, 1994
   - **Respuesta correcta:** B) 1994, 1995, 1996

4. **¿Cuántos títulos nacionales de Primera División acumuló Sporting Cristal tras ganar el campeonato de 2020?**
   - A) 18
   - B) 19
   - C) 20
   - D) 21
   - **Respuesta correcta:** C) 20

5. **¿Quién fue el director técnico de Sporting Cristal en el título nacional de 1994?**
   - A) Sergio Markarián
   - B) Juan Carlos Oblitas
   - C) Marcos Calderón
   - D) Roberto Mosquera
   - **Respuesta correcta:** B) Juan Carlos Oblitas

6. **¿Quién fue el director técnico que dirigió a Sporting Cristal en la campaña de 1996?**
   - A) Juan Carlos Oblitas
   - B) Sergio Markarián
   - C) Luis Alberto Bonnet
   - D) Paulo Autuori
   - **Respuesta correcta:** B) Sergio Markarián

7. **¿Quién fue el entrenador campeón con Sporting Cristal en la temporada 2002?**
   - A) José del Solar
   - B) Paulo Autuori
   - C) Edgardo Bauza
   - D) Juan Reynoso
   - **Respuesta correcta:** B) Paulo Autuori

8. **¿Qué técnico llevó a Sporting Cristal a ganar el título nacional de 2005 en la final contra Alianza Lima?**
   - A) José Guillermo del Solar
   - B) Paulo Autuori
   - C) Sergio Markarián
   - D) Mariano Soso
   - **Respuesta correcta:** A) José Guillermo del Solar

9. **¿Quién dirigió a Sporting Cristal en la obtención del campeonato nacional de 2012?**
   - A) Daniel Ahmed
   - B) Roberto Mosquera
   - C) Mariano Soso
   - D) Mario Salas
   - **Respuesta correcta:** B) Roberto Mosquera

10. **¿Qué entrenador argentino sacó campeón a Sporting Cristal en el Descentralizado 2014?**
    - A) Mariano Soso
    - B) Daniel Ahmed
    - C) Mario Salas
    - D) Tiago Nunes
    - **Respuesta correcta:** B) Daniel Ahmed

11. **¿Qué técnico llevó a Sporting Cristal a conseguir el título de 2016?**
    - A) Daniel Ahmed
    - B) Mariano Soso
    - C) Roberto Mosquera
    - D) Pablo Zegarra
    - **Respuesta correcta:** B) Mariano Soso

12. **¿Quién fue el director técnico chileno que ganó el Descentralizado 2018 con Sporting Cristal?**
    - A) Mario Salas
    - B) Claudio Vivas
    - C) Manuel Barreto
    - D) Roberto Mosquera
    - **Respuesta correcta:** A) Mario Salas

13. **¿Qué entrenador comandó a Sporting Cristal en el título de la Liga 1 2020?**
    - A) Mario Salas
    - B) Roberto Mosquera
    - C) Tiago Nunes
    - D) Enderson Moreira
    - **Respuesta correcta:** B) Roberto Mosquera

14. **¿Qué logro adicional consiguió Sporting Cristal en la temporada 2021 además del subcampeonato nacional?**
    - A) Campeón de la Copa Bicentenario
    - B) Semifinalista de Copa Sudamericana
    - C) Campeón de la Supercopa Peruana
    - D) Campeón del Torneo de Reservas
    - **Respuesta correcta:** A) Campeón de la Copa Bicentenario

15. **¿Con qué apodo se conoce al equipo campeón de Sporting Cristal de 1994 por su juego ofensivo y arrollador?**
    - A) La Máquina Celeste
    - B) El Rodillo Celeste
    - C) Los Galácticos del Rímac
    - D) La Aplanadora del Rímac
    - **Respuesta correcta:** A) La Máquina Celeste

16. **¿En qué década ganó Sporting Cristal su bicampeonato 1979-1980?**
    - A) Años 60 y 70
    - B) Años 70 y 80
    - C) Años 80 y 90
    - D) Años 90
    - **Respuesta correcta:** B) Años 70 y 80

17. **¿Quién fue el DT campeón de Sporting Cristal en el recordado bicampeonato de 1979-1980?**
    - A) Marcos Calderón
    - B) Didí
    - C) Juan Carlos Oblitas
    - D) Eloy Campos
    - **Respuesta correcta:** A) Marcos Calderón

18. **¿Qué leyenda del fútbol brasileño dirigió y sacó campeón a Sporting Cristal en 1988?**
    - A) Didí
    - B) Alberto Gallardo
    - C) Waldir Pereira
    - D) Zico
    - **Respuesta correcta:** A) Didí

19. **¿En qué año ganó Sporting Cristal el Torneo Apertura 2018 y el Torneo Clausura 2018 (sin necesitar final adicional)?**
    - A) En 2018 ganó el Torneo de Verano y el Apertura
    - B) En 2018 ganó el Apertura y el Clausura
    - C) En 2018 solo ganó el Clausura
    - D) En 2018 no ganó torneos cortos
    - **Respuesta correcta:** A) En 2018 ganó el Torneo de Verano y el Apertura

20. **¿Qué equipo fue subcampeón en el título de Sporting Cristal de 1994?**
    - A) Universitario de Deportes
    - B) Alianza Lima
    - C) Deportivo Municipal
    - D) Sport Boys
    - **Respuesta correcta:** B) Alianza Lima

21. **¿Qué torneo ganó Sporting Cristal en 2018 con una ventaja de puntos tal que fue el equipo más goleador de la historia de los torneos cortos peruanos?**
    - A) Torneo Descentralizado 2018
    - B) Torneo Apertura 2018
    - C) Torneo Clausura 2018
    - D) Torneo de Verano 2018
    - **Respuesta correcta:** A) Torneo Descentralizado 2018

22. **¿En qué año conquistó Sporting Cristal su primer bicampeonato (1979-1980) o ya había sido bicampeón antes?**
    - A) Fue bicampeón en 1979-1980 por primera vez
    - B) Fue bicampeón en 1955-1956
    - C) Fue bicampeón en 1961-1962
    - D) Fue bicampeón en 1970-1972
    - **Respuesta correcta:** A) Fue bicampeón en 1979-1980 por primera vez

23. **¿Cuántas veces fue campeón Sporting Cristal en la década de los 90?**
    - A) 3 veces
    - B) 4 veces
    - C) 5 veces
    - D) 2 veces
    - **Respuesta correcta:** B) 4 veces (1991, 1994, 1995, 1996)

24. **¿Qué entrenador dirigió al primer equipo campeón de Sporting Cristal en 1956?**
    - A) Luis Tirado
    - B) Didí
    - C) Marcos Calderón
    - D) Alberto Gallardo
    - **Respuesta correcta:** A) Luis Tirado

25. **¿Qué jugador levantó la copa como capitán de Sporting Cristal en el título nacional de 2020?**
    - A) Jorge Cazulo
    - B) Horacio Calcaterra
    - C) Carlos Lobatón
    - D) Omar Merlo
    - **Respuesta correcta:** A) Jorge Cazulo

---

## 5. Libertadores / Torneos Internacionales

1. **¿Cuál es la mejor participación histórica de Sporting Cristal en la Copa Libertadores?**
   - A) Cuartos de final
   - B) Semifinales
   - C) Subcampeón (1997)
   - D) Campeón
   - **Respuesta correcta:** C) Subcampeón (1997)

2. **¿Contra qué equipo brasileño perdió Sporting Cristal la final de la Copa Libertadores 1997?**
   - A) Palmeiras
   - B) Cruzeiro
   - C) Grêmio
   - D) São Paulo
   - **Respuesta correcta:** B) Cruzeiro

3. **¿Qué club peruano comparte con Sporting Cristal el récord de haber jugado una final de Copa Libertadores?**
   - A) Alianza Lima
   - B) Universitario de Deportes
   - C) Cienciano
   - D) FBC Melgar
   - **Respuesta correcta:** B) Universitario de Deportes

4. **¿A qué equipo argentino eliminó Sporting Cristal en semifinales de la Copa Libertadores 1997?**
   - A) River Plate
   - B) Racing Club
   - C) Vélez Sarsfield
   - D) Boca Juniors
   - **Respuesta correcta:** B) Racing Club

5. **¿Qué equipo boliviano fue el rival de Sporting Cristal en los cuartos de final de la Copa Libertadores 1997?**
   - A) The Strongest
   - B) Bolívar
   - C) Oriente Petrolero
   - D) Wilstermann
   - **Respuesta correcta:** B) Bolívar

6. **¿Qué equipo argentino cayó ante Sporting Cristal en los octavos de final de la Copa Libertadores 1997?**
   - A) Boca Juniors
   - B) Vélez Sarsfield
   - C) San Lorenzo
   - D) Independiente
   - **Respuesta correcta:** B) Vélez Sarsfield

7. **¿Quién fue el director técnico de Sporting Cristal en la campaña subcampeona de la Copa Libertadores 1997?**
   - A) Juan Carlos Oblitas
   - B) Sergio Markarián
   - C) Paulo Autuori
   - D) Marcos Calderón
   - **Respuesta correcta:** B) Sergio Markarián

8. **¿Quién fue el jugador que convirtió el único gol de la final de vuelta de 1997 en Belo Horizonte?**
   - A) Elivélton
   - B) Marcelo Ramos
   - C) Palhinha
   - D) Ricardinho
   - **Respuesta correcta:** A) Elivélton

9. **¿En qué estadio se jugó la final de vuelta de la Copa Libertadores 1997 en Brasil?**
   - A) Estadio Maracaná
   - B) Estadio Mineirão
   - C) Estadio Morumbi
   - D) Estadio Beira-Rio
   - **Respuesta correcta:** B) Estadio Mineirão

10. **¿Qué equipo eliminó Sporting Cristal en la Fase 2 y Fase 3 de la Libertadores 2023 respectivamente?**
    - A) Nacional (PAR) y Huracán (ARG)
    - B) Bolívar (BOL) y Fluminense (BRA)
    - C) The Strongest (BOL) y River Plate (ARG)
    - D) Barcelona (ECU) y Always Ready (BOL)
    - **Respuesta correcta:** A) Nacional (PAR) y Huracán (ARG)

11. **¿En qué torneo internacional jugó Sporting Cristal en 2023 tras quedar tercero en su grupo de Libertadores?**
    - A) Copa Sudamericana (Playoffs)
    - B) Recopa Sudamericana
    - C) Copa Mercosur
    - D) Copa Conmebol
    - **Respuesta correcta:** A) Copa Sudamericana (Playoffs)

12. **¿Contra qué equipo ecuatoriano quedó eliminado Sporting Cristal en los playoffs de la Copa Sudamericana 2023?**
    - A) LDU de Quito
    - B) Emelec
    - C) Independiente del Valle
    - D) Barcelona SC
    - **Respuesta correcta:** B) Emelec

13. **¿A qué equipo venezolano derrotó Sporting Cristal 2-1 en el Estadio Nacional en la Libertadores 2021 para asegurar su pase a Sudamericana?**
    - A) Deportivo Táchira
    - B) Rentistas
    - C) Caracas FC
    - D) Carabobo
    - **Respuesta correcta:** B) Rentistas

14. **¿Qué equipo paraguayo derrotó Sporting Cristal en los octavos de final de la Copa Sudamericana 2021?**
    - A) Peñarol (Uruguay)
    - B) Arsenal de Sarandí (Argentina)
    - C) Olimpia (Paraguay)
    - D) Cerro Porteño (Paraguay)
    - **Respuesta correcta:** B) Arsenal de Sarandí (Argentina)

15. **¿En qué instancia quedó eliminado Sporting Cristal en la Copa Sudamericana 2021 ante Peñarol?**
    - A) Octavos de final
    - B) Cuartos de final
    - C) Semifinales
    - D) Fase de grupos
    - **Respuesta correcta:** B) Cuartos de final

16. **¿Cuántos puntos logró Sporting Cristal en la fase de grupos de la Copa Libertadores 2023 (frente a River, Fluminense y The Strongest)?**
    - A) 5 puntos
    - B) 8 puntos
    - C) 9 puntos
    - D) 10 puntos
    - **Respuesta correcta:** B) 8 puntos

17. **¿Cómo terminó el partido de visita de Sporting Cristal ante Fluminense en el Maracaná por la Libertadores 2023?**
    - A) 1-1
    - B) 2-1 ganó Fluminense
    - C) 1-0 ganó Cristal
    - D) 0-0
    - **Respuesta correcta:** A) 1-1

18. **¿Qué equipo eliminó a Sporting Cristal en cuartos de final de la Copa Libertadores 1995?**
    - A) Emelec
    - B) River Plate
    - C) Vélez Sarsfield
    - D) Palmeiras
    - **Respuesta correcta:** A) Emelec

19. **¿Qué equipo argentino jugó en el mismo grupo de Sporting Cristal en la Libertadores 1995 junto a River Plate y Cerro Porteño?**
    - A) Boca Juniors
    - B) River Plate
    - C) Independiente
    - D) Racing Club
    - **Respuesta correcta:** B) River Plate

20. **¿En qué año logró Sporting Cristal su mejor racha de participaciones consecutivas en Copa Libertadores (siendo el club peruano con más presencias históricas)?**
    - A) 13 participaciones consecutivas (1995-2007)
    - B) 10 participaciones consecutivas (1992-2001)
    - C) 8 participaciones consecutivas (1994-2001)
    - D) 15 participaciones consecutivas
    - **Respuesta correcta:** A) 13 participaciones consecutivas (1995-2007)

21. **¿Qué club peruano posee el récord histórico de más goles anotados en la Copa Libertadores?**
    - A) Universitario de Deportes
    - B) Sporting Cristal
    - C) Alianza Lima
    - D) FBC Melgar
    - **Respuesta correcta:** B) Sporting Cristal

22. **¿Qué equipo brasileño enfrentó Sporting Cristal en la recordada Copa Libertadores 1993 donde le ganó en Lima?**
    - A) América de Cali
    - B) Flamengo
    - C) São Paulo
    - D) Palmeiras
    - **Respuesta correcta:** B) Flamengo

23. **¿Qué torneo internacional disputó Sporting Cristal en los años 1998 y 1999 (extinto hoy)?**
    - A) Copa Mercosur
    - B) Copa Merconorte
    - C) Copa Conmebol
    - D) Supercopa Sudamericana
    - **Respuesta correcta:** B) Copa Merconorte

24. **¿Qué equipo venció Sporting Cristal en Bolivia en la altura de La Paz en la Libertadores 2023?**
    - A) Bolívar
    - B) The Strongest
    - C) Always Ready
    - D) Jorge Wilstermann
    - **Respuesta correcta:** B) The Strongest

25. **¿Con qué resultado ganó Sporting Cristal su último partido ante The Strongest en La Paz en la Libertadores 2023?**
    - A) 1-0
    - B) 2-1
    - C) 2-0
    - D) 3-1
    - **Respuesta correcta:** B) 2-1

---

## 6. Adivina el "¿Quién Soy?"

1. **Soy brasileño, llegué en los 90, jugué de extremo derecho, fui pieza clave en el tricampeonato 94-95-96 y mi velocidad enamoró a toda La Florida. ¿Quién soy?**
   - A) Flavio Maestri
   - B) Julinho
   - C) Zé Carlos
   - D) Brenner Marlos
   - **Respuesta correcta:** B) Julinho

2. **Llevé la camiseta 10, me dicen "El Chorri", metí golazos históricos con la celeste y con la selección peruana. ¿Quién soy?**
   - A) Carlos Lobatón
   - B) Roberto Palacios
   - C) Jorge Soto
   - D) Julio César Uribe
   - **Respuesta correcta:** B) Roberto Palacios

3. **Soy el máximo goleador histórico de Sporting Cristal y también el jugador con más partidos con la camiseta celeste. ¿Quién soy?**
   - A) Luis Alberto Bonnet
   - B) Jorge Soto
   - C) Carlos Lobatón
   - D) Flavio Maestri
   - **Respuesta correcta:** B) Jorge Soto

4. **Llegué desde Uruguay como un jugador de marca incansable, me volví ídolo y capitán en múltiples títulos (2012, 2014, 2016, 2018, 2020). Me dicen "Piqui". ¿Quién soy?**
   - A) Jorge Cazulo
   - B) Horacio Calcaterra
   - C) Omar Merlo
   - D) Gabriel Costa
   - **Respuesta correcta:** A) Jorge Cazulo

5. **En 2018 rompí el récord histórico de goles en una sola temporada del fútbol peruano anotando 40 tantos con la celeste. ¿Quién soy?**
   - A) Martín Cauteruccio
   - B) Emanuel Herrera
   - C) Irven Ávila
   - D) Luis Alberto Bonnet
   - **Respuesta correcta:** B) Emanuel Herrera

6. **Fui el capitán y referente de los títulos 2012, 2014, 2016 y 2018. Tengo un golazo desde media cancha y un disparo de tiro libre letal. ¿Quién soy?**
   - A) Carlos Lobatón
   - B) Renzo Sheput
   - C) Yoshimar Yotún
   - D) Jorge Soto
   - **Respuesta correcta:** A) Carlos Lobatón

7. **Soy delantero argentino, metí un montón de goles en los títulos 2002 y 2005, y la hinchada me recuerda con mucho cariño. ¿Quién soy?**
   - A) Luis Alberto Bonnet
   - B) Horacio Baldessari
   - C) Emanuel Herrera
   - D) Diego Ifrán
   - **Respuesta correcta:** A) Luis Alberto Bonnet

8. **Fui el arquero titular en la final de la Copa Libertadores 1997. Me decían "El Viejo". ¿Quién soy?**
   - A) Erick Delgado
   - B) Julio César Balerio
   - C) Miguel Miranda
   - D) Diego Penny
   - **Respuesta correcta:** B) Julio César Balerio

9. **Nací en Pisco, me llamaban "El Jet", fui una de las máximas glorias del club y hoy el estadio de Sporting Cristal lleva mi nombre. ¿Quién soy?**
   - A) Héctor Chumpitaz
   - B) Alberto Gallardo
   - C) Julio César Uribe
   - D) Oswaldo Ramírez
   - **Respuesta correcta:** B) Alberto Gallardo

10. **Fui volante de primera línea paraguayo, capitán en la campaña subcampeona de América en 1997. ¿Quién soy?**
    - A) Pedro Garay
    - B) Jorge Soto
    - C) Julio Rivera
    - D) José Soto
    - **Respuesta correcta:** A) Pedro Garay

11. **Soy "El Diamante", surgí en Cristal a fines de los 70, brille en Italia y luego regresé para dar clase en el mediocampo celeste. ¿Quién soy?**
    - A) Julio César Uribe
    - B) Roberto Palacios
    - C) Teófilo Cubillas
    - D) Nolberto Solano
    - **Respuesta correcta:** A) Julio César Uribe

12. **Pateaba tiros libres con una precisión increíble, fui campeón en los 90 y luego jugué junto a Diego Armando Maradona en Boca Juniors. ¿Quién soy?**
    - A) Percy Olivares
    - B) Nolberto Solano
    - C) Jorge Soto
    - D) Juan Jayo
    - **Respuesta correcta:** B) Nolberto Solano

13. **Fui el delantero peruano que anotó el gol agónico en el minuto 90+7 ante Huracán para meter a Cristal en fase de grupos de la Libertadores 2023. Me dicen "El Cholito". ¿Quién soy?**
    - A) Alejandro Hohberg
    - B) Irven Ávila
    - C) Brenner Marlos
    - D) Jhilmar Lora
    - **Respuesta correcta:** B) Irven Ávila

14. **Soy defensa central, fui capitán de la Selección Peruana en los 70 y jugué en Sporting Cristal. Me apodan "El Capitán de América". ¿Quién soy?**
    - A) Héctor Chumpitaz
    - B) Rubén Díaz
    - C) Orlando de la Torre
    - D) Eloy Campos
    - **Respuesta correcta:** A) Héctor Chumpitaz

15. **Salí de las canteras del club, debuté en 2002, fui arquero y capitán de Cristal por más de 10 años. ¿Quién soy?**
    - A) Erick Delgado
    - B) Renato Solís
    - C) Diego Penny
    - D) Alejandro Duarte
    - **Respuesta correcta:** A) Erick Delgado

16. **Fui el entrenador brasileño que llevó a Cristal al campeonato de 2002 y luego fui campeón de la Libertadores con São Paulo y selección peruana/brasileña (en mi trayectoria). ¿Quién soy?**
    - A) Paulo Autuori
    - B) Didí
    - C) Tiago Nunes
    - D) Enderson Moreira
    - **Respuesta correcta:** A) Paulo Autuori

17. **Soy entrenador peruano, salí campeón como jugador y como DT con Sporting Cristal (2012 y 2020). Mi estilo de juego es muy ofensivo. ¿Quién soy?**
    - A) Roberto Mosquera
    - B) Juan Carlos Oblitas
    - C) Julio César Uribe
    - D) Manuel Barreto
    - **Respuesta correcta:** A) Roberto Mosquera

18. **Soy extremo/delantero de origen uruguayo nacionalizado peruano, fui figura en el título 2018 con más de 25 goles y muchas asistencias. ¿Quién soy?**
    - A) Gabriel Costa
    - B) Emanuel Herrera
    - C) Marcos López
    - D) Jorge Cazulo
    - **Respuesta correcta:** A) Gabriel Costa

19. **Soy el defensor central brasileño que llegó en 2023, me gané el cariño de toda la hinchada celeste por mi entrega y luego fui vendido al Fluminense. ¿Quién soy?**
    - A) Ignácio da Silva
    - B) Omar Merlo
    - C) Renzo Revoredo
    - D) Brenner Marlos
    - **Respuesta correcta:** A) Ignácio da Silva

20. **Soy mediocampista zurdo, salí campeón con Cristal en 2012 y 2014, fui al Mundial 2018 y regresé al club como uno de los capitanes. ¿Quién soy?**
    - A) Yoshimar Yotún
    - B) Horacio Calcaterra
    - C) Carlos Lobatón
    - D) Martín Távara
    - **Respuesta correcta:** A) Yoshimar Yotún

21. **Fui delantero argentino, llegué para 2024 y sorprendí con una racha goleadora brutal en los primeros meses del campeonato. ¿Quién soy?**
    - A) Martín Cauteruccio
    - B) Emanuel Herrera
    - C) Santiago Silva
    - D) Brenner Marlos
    - **Respuesta correcta:** A) Martín Cauteruccio

22. **Fui el DT que llevó a Sporting Cristal a la final de la Copa Libertadores 1997. Me apodan "El Mago". ¿Quién soy?**
    - A) Sergio Markarián
    - B) Juan Carlos Oblitas
    - C) Marcos Calderón
    - D) Daniel Ahmed
    - **Respuesta correcta:** A) Sergio Markarián

23. **Soy conocido como "El Pincel", fui mediocampista zurdo muy elegante, campeón en 2012 y 2014, y autor de muchos golazos de tiro libre. ¿Quién soy?**
    - A) Renzo Sheput
    - B) Carlos Lobatón
    - C) Horacio Calcaterra
    - D) Edison Chávez
    - **Respuesta correcta:** A) Renzo Sheput

24. **Soy el lateral derecho formado en el club, debuté muy joven y destaqué en la Libertadores 2023 con un golazo de cabeza frente a The Strongest. ¿Quién soy?**
    - A) Jhilmar Lora
    - B) Gianfranco Chávez
    - C) Johan Madrid
    - D) Martín Távara
    - **Respuesta correcta:** A) Jhilmar Lora

25. **Soy el delantero formado en Cristal que anotó el gol de "palomita" o goles memorables en los años 90 antes de jugar en la Bundesliga (Alemania) o Chile. ¿Quién soy?**
    - A) Flavio Maestri
    - B) Andrés Mendoza
    - C) Luis Alberto Bonnet
    - D) Jorge Soto
    - **Respuesta correcta:** A) Flavio Maestri