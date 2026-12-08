# Sistema de pranks

Jugador: `/trigger pranks` (o `/trigger pranks set 1`) abre el menú; `set 99` es el menú de chat.
Insignia `[P0]`..`[P6]` en chat y tab (equipos `p<N>…`, uno por nivel y por equipo base de clase/facción/AFK).

## Flujo
1. Primera elección: gratis e inmediata. Después, todo cambio pasa por el staff.
2. Solicitud (`prank_req` 1): aumentos solo con `#viernes` activo; avisa a `clases_staff`.
3. Staff programa dónde/cuándo (`prank_req` 2); el jugador recibe chat, título y pantalla actualizada.
4. Staff recibe el pago y aplica el cambio. Bajar desde P5 da 1 vale de inmunidad.
5. El jugador declara la inmunidad desde el menú (consume el vale); el staff la cierra al terminar el día.
6. Reportes: lista de jugadores conectados con botones; el staff ve el aviso y el contador `prank_rep_n`.

## Comandos del staff
- `/function clases:admin/pranks/menu` — panel en chat (o botón Staff en la pantalla).
- `/function clases:admin/pranks/viernes_on` / `viernes_off` — el datapack no conoce el día real.
- `/data modify storage clases:pranks tmp set value {donde:"Spawn, plaza norte",cuando:"Viernes 18:00"}`
  y luego `/execute as <jugador> run function clases:admin/pranks/programar`.
- `/execute as <jugador> run function clases:admin/pranks/aplicar` (tras recibir el pago) o `.../rechazar`.
- `.../solicitudes` (barra lateral con pendientes, incluye desconectados), `.../reportes`, `.../limpiar_reportes`, `.../inmunes`, `.../cerrar_inmunidades`.
- Registra tu aviso con `/function clases:admin/horas/registrar_staff` (misma etiqueta `clases_staff`).

## Costos (se calculan por nivel de diferencia)
Aumento: 3 stacks hierro, 10 carbón, 20 redstone, 20 lapislázuli, 10 cuarzo o 32 bloques de cobre (una opción, por nivel).
Bajar desde P5/P6: 64 bloques de diamante, 128 de oro o 16 de netherite por nivel (P5→P1 = x4).

## Regenerar
`python3 tools/gen_pranks.py && python3 tools/build.py` (las funciones de `pranks/` y `admin/pranks/` son generadas).
Pantallas: `generate_gui.py` y después `generate_gui_pranks.py`.
