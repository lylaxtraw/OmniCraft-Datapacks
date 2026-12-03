execute unless entity @a[scores={hrequest=1..}] run tellraw @s {"text":"No hay solicitudes de horas pendientes.","color":"gray"}
execute if entity @a[scores={hrequest=1..}] run tellraw @s [{"text":"Solicitudes de horas pendientes: ","color":"yellow"},{"selector":"@a[scores={hrequest=1..}]"}]
tellraw @s {"text":"Para aprobar: /scoreboard players set <jugador> hreq <horas>, luego /scoreboard players set <jugador> hrequest 0.","color":"gold"}
