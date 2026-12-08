tag @s add prank_reporter
scoreboard players operation #sel hcfg = @s prank_rep
scoreboard players set #found hcfg 0
execute as @a[tag=!prank_reporter] if score @s prank_pid = #sel hcfg run function clases:pranks/reportar_a
execute if score #found hcfg matches 0 run tellraw @s {"text":"Ese jugador ya no está conectado o la lista caducó. Abre de nuevo el reporte.","color":"red"}
scoreboard players reset @a prank_pid
tag @s remove prank_reporter
