scoreboard objectives setdisplay sidebar prank_rep_n
execute unless entity @a[scores={prank_rep_n=1..}] run tellraw @s {"text":"No hay reportes de jugadores conectados (la barra lateral incluye desconectados).","color":"gray"}
execute if entity @a[scores={prank_rep_n=1..}] run tellraw @s [{"text":"Jugadores reportados: ","color":"red"},{"selector":"@a[scores={prank_rep_n=1..}]"}]
