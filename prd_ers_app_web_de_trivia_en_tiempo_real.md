# PRD / ERS: App Web de Trivia en Tiempo Real ("Trivia Live")

**Versión:** 1.0 (MVP)  
**Tipo de aplicación:** Web App responsiva (Mobile-first para jugadores, Desktop/Mobile para Admin)  
**Stack sugerido:** HTML5/CSS3/JS (o Next.js) + **Supabase** (PostgreSQL + Realtime) + **Vercel**

---

## 1. Resumen Ejecutivo y Objetivo
Desarrollar una aplicación web multijugador en tiempo real (estilo *Kahoot!*) donde un **Anfitrión (Admin)** crea una sala con un conjunto de preguntas y controla el ritmo de la partida, mientras múltiples **Jugadores** se unen simultáneamente mediante un código de sala para responder bajo un límite de tiempo. El sistema calcula el puntaje en función del acierto y la rapidez de respuesta, mostrando un ranking actualizado tras cada ronda y un podio final.

---

## 2. Roles de Usuario

| Rol | Autenticación | Responsabilidades principales |
| :--- | :--- | :--- |
| **Anfitrión (Admin)** | Sin login obligatorio en MVP (o PIN de creador) | Crear salas, elegir paquete de preguntas, iniciar partida (*Play*), avanzar a la siguiente pregunta y finalizar el juego. |
| **Jugador** | Sin registro (solo **Código de sala + Apodo**) | Unirse a la sala, esperar en el *lobby*, marcar una opción antes de que se acabe el tiempo y ver su puntaje/posición. |

---

## 3. Requisitos Funcionales (RF)

### Módulo A: Gestión de Salas y Lobby
* **RF-01 (Crear sala):** El Admin puede crear una nueva sala seleccionando un cuestionario (set de preguntas) y la app genera un código alfanumérico único de 6 caracteres (ej. `PANA42`).
* **RF-02 (Unirse a sala):** Cualquier jugador puede ingresar con el código de sala y un apodo único dentro de esa sala.
* **RF-03 (Lobby en tiempo real):** Mientras el estado sea `LOBBY`, la pantalla del Admin y la de los jugadores muestran en vivo la lista de participantes que van entrando.
* **RF-04 (Validación de estado):** No se permite el ingreso de nuevos jugadores si la partida ya terminó (`FINAL`) o si el apodo ya está en uso en esa sala.

### Módulo B: Flujo de Partida en Tiempo Real
* **RF-05 (Inicio sincronizado):** Cuando el Admin presiona **"Iniciar"**, el estado de la sala cambia a `PREGUNTA` y se envía a todos los clientes conectados el índice de la pregunta actual y la marca de tiempo de inicio (`inicio_pregunta_at`).
* **RF-06 (Temporizador sincronizado):** Cada pregunta tiene un tiempo límite (ej. 15 o 20 segundos) con una cuenta regresiva visible para todos.
* **RF-07 (Envío de respuesta):** El jugador selecciona una de las 4 opciones (A, B, C o D). Una vez marcada su respuesta, los botones se bloquean para ese turno (no puede cambiar de opción).
* **RF-08 (Cierre automático de ronda):** La ronda termina y pasa a `RESULTADO` cuando ocurre **cualquiera** de estas dos condiciones:
  1. El temporizador llega a `0`.
  2. Todos los jugadores activos de la sala ya enviaron su respuesta.
* **RF-09 (Feedback inmediato):** En el estado `RESULTADO`, se revela la opción correcta, cuántos jugadores acertaron y el **Ranking acumulado (Leaderboard)** ordenado de mayor a menor puntaje.
* **RF-10 (Avance controlado):** El Admin presiona **"Siguiente pregunta"** para pasar a la próxima ronda, o **"Ver podio"** tras la última pregunta.

### Módulo C: Cálculo de Puntaje
* **RF-11 (Fórmula de velocidad):**
  * Si la respuesta es **incorrecta** o no respondió a tiempo: **0 puntos**.
  * Si la respuesta es **correcta**:
    $$\text{Puntaje} = \text{Base} + \left(\frac{\text{Tiempo Restante}}{\text{Tiempo Total}}\right) \times \text{Bono}$$
  * *Valores recomendados:* `Base = 500`, `Bono = 500`, `Tiempo Total = 20 s`. (Acertar al instante da ~1000 pts; acertar en el último segundo da ~500 pts).
  * El resultado se redondea al entero más cercano.

### Módulo D: Gestión de Preguntas
* **RF-12 (Carga de cuestionarios):** Para el MVP, las preguntas pueden cargarse mediante:
  * Inserción directa en base de datos (Supabase Table Editor) o importación desde JSON/CSV.
  * *(Fase 2 opcional)*: Panel CRUD visual para que el Admin cree, edite y borre cuestionarios desde la misma web.

---

## 4. Requisitos No Funcionales (RNF)
* **RNF-01 (Latencia en tiempo real):** Los eventos de cambio de estado (`LOBBY` → `PREGUNTA` → `RESULTADO` → `FINAL`) deben reflejarse en todos los clientes en menos de 1 segundo mediante **Supabase Realtime**.
* **RNF-02 (Diseño responsivo):** La vista del jugador debe estar optimizada para celulares (botones grandes y fáciles de tocar); la vista del Admin debe verse cómoda tanto en PC/laptop (para proyectar) como en móvil.
* **RNF-03 (Persistencia básica):** Si un jugador recarga la página por error en medio de la partida, su `jugador_id` y `apodo` deben guardarse en `localStorage` para reconectarlo automáticamente a la sala y mantener su puntaje.
* **RNF-04 (Despliegue):** Aplicación estática o SPA servida en Vercel con conexión directa a Supabase (sin costos de servidor).

---

## 5. Máquina de Estados de la Sala

```text
LOBBY  -->  PREGUNTA  -->  RESULTADO  -->  (Siguiente pregunta)  -->  PREGUNTA
                                      -->  (Última pregunta)     -->  FINAL
```

---

## 6. Modelo de Datos (Esquema PostgreSQL / Supabase)

1. **`quizzes`** (Paquetes de trivia)
   * `id` (uuid, PK)
   * `titulo` (text) — ej. *"Cultura General"*
   * `created_at` (timestamptz)

2. **`preguntas`**
   * `id` (uuid, PK)
   * `quiz_id` (uuid, FK → `quizzes.id`)
   * `orden` (int)
   * `enunciado` (text)
   * `opciones` (jsonb) — ej. `["Opción A", "Opción B", "Opción C", "Opción D"]`
   * `correcta_index` (int) — `0`, `1`, `2` o `3`
   * `tiempo_seg` (int, default `20`)

3. **`salas`**
   * `id` (uuid, PK)
   * `codigo` (text, unique) — ej. `PANA42`
   * `quiz_id` (uuid, FK → `quizzes.id`)
   * `estado` (text) — `'LOBBY' | 'PREGUNTA' | 'RESULTADO' | 'FINAL'`
   * `pregunta_actual_idx` (int, default `0`)
   * `inicio_pregunta_at` (timestamptz, nullable)
   * `admin_token` (text) — clave simple para validar acciones del Admin

4. **`jugadores`**
   * `id` (uuid, PK)
   * `sala_id` (uuid, FK → `salas.id`)
   * `apodo` (text)
   * `puntaje_total` (int, default `0`)
   * `created_at` (timestamptz)

5. **`respuestas`**
   * `id` (uuid, PK)
   * `sala_id` (uuid, FK → `salas.id`)
   * `jugador_id` (uuid, FK → `jugadores.id`)
   * `pregunta_id` (uuid, FK → `preguntas.id`)
   * `opcion_idx` (int)
   * `es_correcta` (boolean)
   * `puntaje_obtenido` (int)
   * `tiempo_ms` (int)
   * `created_at` (timestamptz)

---

## 7. Fuera de Alcance (Para no alargar el MVP)
* Sistema de cuentas, login con Google/correo o perfiles históricos.
* Avatares personalizados o tienda de skins.
* Música y efectos de sonido complejos (se pueden agregar en una v2).
* Salas públicas aleatorias (solo salas privadas por código).