import { expect, test, type Page } from '@playwright/test';

const URL = 'http://127.0.0.1:4173';

async function codigoDeSala(admin: Page, tematica?: string): Promise<string> {
  await admin.goto(`${URL}/admin`);
  await expect(admin.locator('#quiz-select option')).toHaveCount(6);
  if (tematica) {
    await admin.locator('#quiz-select').selectOption({ label: `${tematica} (25 preguntas)` });
  }
  await admin.getByRole('button', { name: 'Crear sala' }).click();
  const bloques = admin.locator('.codigo-grande span');
  await expect(bloques).toHaveCount(6);
  return (await bloques.allTextContents()).join('');
}

async function unirse(page: Page, codigo: string, apodo: string, pin?: string) {
  await page.goto(`${URL}/jugar?codigo=${codigo}`);
  await page.locator('#codigo-sala').fill(codigo);
  await page.locator('#apodo').fill(apodo);
  if (pin) {
    await page.getByLabel('Recuperar mi apodo y puntaje con PIN').check();
    await page.locator('#pin-recuperar').fill(pin);
  }
  await page.getByRole('button', { name: 'Unirme a la sala' }).click();
}

test('flujo completo: lobby, inicio sincronizado, respuesta, resultado y avance automático', async ({
  browser,
}) => {
  const ctxAdmin = await browser.newContext({ viewport: { width: 1280, height: 800 } });
  const ctxJ1 = await browser.newContext({ viewport: { width: 390, height: 844 } });
  const ctxJ2 = await browser.newContext({ viewport: { width: 390, height: 844 } });
  const admin = await ctxAdmin.newPage();
  const j1 = await ctxJ1.newPage();
  const j2 = await ctxJ2.newPage();

  const respuestasPregunta: unknown[] = [];
  admin.on('response', async (res) => {
    if (/\/rest\/v1\/rpc\/(iniciar_partida|obtener_estado)/.test(res.url()) && res.ok()) {
      try {
        respuestasPregunta.push(await res.json());
      } catch {
        // respuesta vacía
      }
    }
  });

  const codigo = await codigoDeSala(admin);
  expect(codigo).toMatch(/^[ABCDEFGHJKMNPQRSTUVWXYZ23456789]{6}$/);
  await expect(admin.locator('.qr-caja svg')).toBeVisible();

  // El QR codifica /jugar?codigo=XXXXXX (sin '#') y la app precarga el código
  const ctxQr = await browser.newContext();
  const qrPage = await ctxQr.newPage();
  await qrPage.goto(`${URL}/jugar?codigo=${codigo}`);
  await expect(qrPage.locator('#codigo-sala')).toHaveValue(codigo);
  await ctxQr.close();

  await unirse(j1, codigo, 'Jorge Soto');
  await expect(j1.getByText('¡Todo listo, Jorge Soto!')).toBeVisible();
  const pin = (await j1.locator('.pin-numero').textContent())?.trim() ?? '';
  expect(pin).toMatch(/^\d{6}$/);

  // Apodo duplicado case-insensitive sin PIN
  const ctxExtra = await browser.newContext();
  const extra = await ctxExtra.newPage();
  await unirse(extra, codigo, '  jorge   soto  ');
  await expect(extra.getByRole('alert')).toContainText('ya está en la sala');
  await ctxExtra.close();

  await unirse(j2, codigo, 'Cristal 1955');
  await expect(admin.getByText('Jorge Soto')).toBeVisible();
  await expect(admin.getByText('Cristal 1955')).toBeVisible();

  await admin.getByRole('button', { name: '▶ Iniciar partida' }).click();
  await expect(admin.locator('.pregunta-tarjeta .enunciado')).toBeVisible();
  await expect(j1.locator('.pregunta-jugador .enunciado')).toBeVisible();
  await expect(j2.locator('.pregunta-jugador .enunciado')).toBeVisible();

  // Anti-trampas: la clave nunca sale del servidor durante PREGUNTA
  const estadosPregunta = respuestasPregunta.filter(
    (e) => (e as Record<string, unknown>)?.estado === 'PREGUNTA',
  );
  expect(estadosPregunta.length).toBeGreaterThan(0);
  for (const estado of estadosPregunta) {
    expect(estado).not.toHaveProperty('correcta_index');
    expect(JSON.stringify(estado)).not.toContain('admin_token');
  }

  await j1.locator('.boton-opcion').first().click();
  await expect(j1.getByText('Respuesta enviada')).toBeVisible();
  // bloqueo tras responder
  await expect(j1.locator('.boton-opcion')).toHaveCount(0);

  // Al ser el último en responder, cierra la ronda de inmediato → pasa a RESULTADO
  await j2.locator('.boton-opcion').nth(1).click();

  // Cierre por todos respondieron → RESULTADO en los 3 clientes
  await expect(admin.locator('.respuesta-correcta')).toBeVisible();
  await expect(j1.locator('.feedback')).toBeVisible();
  await expect(j2.locator('.feedback')).toBeVisible();

  // Avance automático tras 8 s (sin botones de salto en Admin)
  await expect(admin.locator('.pregunta-cabecera').getByText('Pregunta 2 de')).toBeVisible({
    timeout: 15_000,
  });
  await expect(j1.locator('.cabecera-pregunta-jugador').getByText('Pregunta 2 /')).toBeVisible({
    timeout: 15_000,
  });

  await ctxAdmin.close();
  await ctxJ1.close();
  await ctxJ2.close();
});

test('pulsar Salir elimina al jugador del lobby en la vista del Admin', async ({ browser }) => {
  const ctxAdmin = await browser.newContext();
  const ctxJugador = await browser.newContext();
  const admin = await ctxAdmin.newPage();
  const jugador = await ctxJugador.newPage();

  const codigo = await codigoDeSala(admin, 'Partidos Históricos');
  await unirse(jugador, codigo, 'Sale del Lobby');
  await expect(jugador.getByText('¡Todo listo, Sale del Lobby!')).toBeVisible();
  await expect(admin.locator('.chips-jugadores li')).toHaveCount(1);
  await expect(admin.locator('.barra-acciones .pill').nth(1)).toContainText('1/15');

  // El Admin ve la cuenta regresiva de 5 min mientras la sala está vacía tras salir
  await jugador.getByRole('button', { name: 'Salir', exact: true }).click();
  await expect(jugador.getByRole('button', { name: 'Unirme a la sala' })).toBeVisible();
  await expect(admin.locator('.chips-jugadores li')).toHaveCount(0);
  await expect(admin.locator('.barra-acciones .pill').nth(1)).toContainText('0/15');
  await expect(admin.getByText('Esperando a que se unan los primeros jugadores…')).toBeVisible();
  await expect(admin.locator('.aviso-vacia')).toContainText('Tiempo restante');

  // Al volver a entrar, la sala deja de estar vacía y puede usar el mismo apodo
  await unirse(jugador, codigo, 'Sale del Lobby');
  await expect(jugador.getByText('¡Todo listo, Sale del Lobby!')).toBeVisible();
  await expect(admin.locator('.chips-jugadores li')).toHaveCount(1);
  await expect(admin.locator('.aviso-vacia')).toHaveCount(0);

  await ctxAdmin.close();
  await ctxJugador.close();
});

test('reclamar identidad con PIN desde otro dispositivo conserva apodo y puntaje', async ({
  browser,
}) => {
  const ctxAdmin = await browser.newContext();
  const ctxJ1 = await browser.newContext();
  const ctxReclamo = await browser.newContext();
  const admin = await ctxAdmin.newPage();
  const j1 = await ctxJ1.newPage();
  const reclamo = await ctxReclamo.newPage();

  const codigo = await codigoDeSala(admin);
  await unirse(j1, codigo, 'Alberto Gallardo');
  const pin = (await j1.locator('.pin-numero').textContent())?.trim() ?? '';
  expect(pin).toMatch(/^\d{6}$/);

  await unirse(reclamo, codigo, 'ALBERTO GALLARDO', pin);
  await expect(reclamo.getByText('¡Todo listo, Alberto Gallardo!')).toBeVisible();
  await expect(admin.getByText('Alberto Gallardo')).toBeVisible();
  await expect(admin.locator('.chips-jugadores li')).toHaveCount(1);

  await ctxAdmin.close();
  await ctxJ1.close();
  await ctxReclamo.close();
});
