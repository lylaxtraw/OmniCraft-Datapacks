scoreboard players set #ok hcfg 1
execute unless score @s prank_req matches 1..2 run tellraw @a[tag=clases_staff] {"text":"Ese jugador no tiene una solicitud de cambio.","color":"red"}
execute unless score @s prank_req matches 1..2 run scoreboard players set #ok hcfg 0
execute if score #ok hcfg matches 1 run function clases:admin/pranks/aplicar_ok
