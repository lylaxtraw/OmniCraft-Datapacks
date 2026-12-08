scoreboard objectives setdisplay sidebar prank_req
tag @s add prank_viewer
tellraw @s {"text":"══ Solicitudes de cambio de prank (barra lateral: 1 pendiente, 2 programada; incluye jugadores desconectados) ══","color":"gold"}
execute unless entity @a[scores={prank_req=1..}] run tellraw @s {"text":"No hay solicitudes de jugadores conectados.","color":"gray"}
execute as @a[scores={prank_req=1..}] run function clases:admin/pranks/linea_solicitud
tag @s remove prank_viewer
