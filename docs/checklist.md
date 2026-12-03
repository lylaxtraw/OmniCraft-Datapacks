# Checklist de validación — OmniCraft Datapack

## Estado de esta carpeta — 2026-12-03

- ZIP de entrega conservado sin cambios: `custom.zip`.
- SHA-256 del ZIP de entrega: `ab10aac82b14f4c10668f58b2e40cc9131e11d9c211cb0ac23d0a97701e17a2f`.
- La copia de trabajo más reciente es `custom/` (su `pack.mcmeta` se guardó después del ZIP). Sus 2.681 archivos coinciden byte a byte con el ZIP salvo la descripción de `pack.mcmeta`; el ZIP contiene `"Sistema de clases CherryStraw"` y `custom/` contiene `"CherryStraw's Custom Pack"`. No se ha generado ni promovido un ZIP candidato nuevo.
- Las pruebas estructurales del ZIP se ejecutan con `python3 -m unittest discover -s tests -v`. Un resultado correcto solo acredita estructura y contenido estático.
- Las casillas de esta checklist reflejan esta build y evidencias disponibles; las marcas heredadas de listas de trabajo anteriores no certifican esta versión.

## Evidencia y prioridades

| Prioridad | Área | Evidencia actual | Estado |
|---|---|---|---|
| 1 | Carga de Lootr | El log de Aternos del 2 dic. no pudo cargar `clases:lootr/inicio` por el ID inexistente `irons_spellbooks:wisewood_planks`. La tabla presente en el ZIP actual usa solo objetos vanilla. | Corregido estáticamente; repetir `/reload` y abrir cofres en Aternos. |
| 1 | RTP | El mismo log rechazó la antigua línea `scoreboard players random`. El ZIP actual usa predicados `minecraft:random_chance` y no contiene ese subcomando en la función RTP. | Corregido estáticamente; falta pulsar el botón en servidor y revisar log/worldborder. |
| 2 | Top 10 | La captura del 2 dic. muestra “A hologram with ID ... already exists!” para `top_general` y `top_casual`, además de “Invalid name or UUID”. Las funciones actuales llaman `eh delete` y `eh createscoreboard`, subcomandos documentados por [Elite Holograms](https://github.com/EliteScouter/EliteHolograms/wiki/Commands); la captura no confirma que la ruta funcione en la versión instalada. | Pendiente de diagnosticar permisos/versión y repetir en Aternos con IDs existentes y nuevos. |
| 2 | Spawn/claim | La captura muestra 40 posiciones de cofre omitidas y que la caja inicial no se colocó por estar ocupado el espacio. La configuración y acceso público de OPAC no están demostrados. | Pendiente en copia de mundo; confirmar posiciones libres, tamaño máximo y `Full access = Every`. |
| 3 | Lootr: acceso y botín | La captura muestra mensajes de recompensa de inicio/minero y denegaciones para subclases distintas; no confirma que todas las tablas carguen ni que el contenido persista con Lootr. | Prueba parcial; validar acceso positivo/negativo y botín real. |
| 3 | Conversión | La captura muestra rechazos por cooldown de 16 minutos; no demuestra límites, descuento, XP ni casos de error. | Pendiente de prueba integral. |
| 3 | GUI y onboarding | El log de CurseForge registra la carga de algunas pantallas FancyMenu; no demuestra navegación completa, onboarding ni estado tras reconectar. | Pendiente en cliente/servidor con el conjunto exacto de layouts. |
| 3 | AFK en TAB | No hay log/captura que pruebe activación y restauración del equipo/prefijo. | Pendiente. |

## Validación estática del ZIP actual

- [x] `python3 -m unittest discover -s tests -v` pasa localmente (7 pruebas). La ejecución remota de GitHub Actions aún no se ha observado.
- [x] Hay un solo ZIP en la raíz y se llama `custom.zip`.
- [x] El ZIP contiene `pack.mcmeta` y `data/` en la raíz, sin archivos externos.
- [x] El ZIP corresponde a pack format 15 (Minecraft Java 1.20.1).
- [x] La función RTP usa cuatro opciones cardinales y predicados JSON `minecraft:random_chance`; no usa `scoreboard players random`.
- [x] `clases:lootr/inicio` contiene objetos vanilla y no el ID que falló en el log de Aternos.
- [x] Las llamadas internas a funciones `clases:` del ZIP resuelven a archivos presentes.
- [ ] Validar todos los comandos y referencias con un servidor Forge 1.20.1 y los mods de Aternos. La validación JSON/ZIP no prueba el parser de comandos ni la carga de mods.

## Pruebas pendientes dentro de Minecraft/Aternos

- [ ] Instalar la build candidata en una copia de mundo; ejecutar `/reload` y comprobar que no haya errores de funciones, loot tables o predicados. Java 11 está disponible en este equipo; el servidor Minecraft 1.20.1 requiere Java 17, por lo que no se pudo iniciar un servidor local compatible.
- [ ] Lootr: abrir la caja universal y cofres de varias subclases con jugadores autorizados y no autorizados; confirmar inventario, contenido y logs sin errores de carga.
- [ ] RTP: pulsar varias veces; confirmar cuatro zonas, que `spreadplayers` complete y que el worldborder centrado en el spawn cubra los destinos.
- [ ] Top 10: crear y recrear los siete hologramas desde posiciones distintas; comprobar exactamente diez puestos, jugadores offline y actualización cada 30 segundos. Investigar los IDs duplicados y el mensaje de nombre/UUID de la captura.
- [ ] Spawn/claim: en una copia, ejecutar `clases:admin/spawn/generar` desde una ubicación despejada; probar con jugador sin OP la construcción dentro y fuera del claim. Revisar `maxSingleClaimActionSize`, acceso `Every`, spawn protection y worldborder.
- [ ] Onboarding: primera conexión, cierre/reapertura de clase-subclase y solicitud/omisión de horas; repetir tras reinicio y reconexión.
- [ ] Conversión: cantidades mínima/máxima, descuento exacto, XP, éxito, XP insuficiente y cooldown conectado.
- [ ] GUI: instalar las 157 definiciones/layouts de FancyMenu compatibles; probar navegación, resolución, entradas y acciones con usuario sin OP.
- [ ] AFK: `/trigger afk set 1` muestra `[AFK]` en TAB; `/trigger afk set 2` restaura el prefijo/equipo de clase o facción, incluso sin clase asignada.

## Promoción

No reemplazar `custom.zip` hasta que:

1. El candidato pase CRC, estructura, JSON, referencias y las pruebas automatizadas.
2. Se actualice en esta checklist el SHA-256 del archivo que realmente se vaya a entregar.
3. Las validaciones posibles en Minecraft/Aternos terminen; cualquier prueba no ejecutada debe permanecer explícitamente pendiente.

Hasta entonces, `custom.zip` permanece intacto y es el único ZIP de entrega en la raíz.
