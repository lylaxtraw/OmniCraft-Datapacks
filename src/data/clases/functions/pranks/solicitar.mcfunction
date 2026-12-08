scoreboard players set #ok hcfg 1
execute if score @s prank_sel = @s prank_lvl run tellraw @s {"text":"Ya estás en ese nivel.","color":"yellow"}
execute if score @s prank_sel = @s prank_lvl run scoreboard players set #ok hcfg 0
execute if score #ok hcfg matches 1 if score @s prank_req matches 1.. run tellraw @s {"text":"Ya tienes una solicitud en curso. Cancélala desde el menú de pranks si quieres pedir otra.","color":"yellow"}
execute if score #ok hcfg matches 1 if score @s prank_req matches 1.. run scoreboard players set #ok hcfg 0
execute if score #ok hcfg matches 1 if score @s prank_sel > @s prank_lvl unless score #viernes hcfg matches 1 run tellraw @s {"text":"Los aumentos de prank solo se pueden pedir los viernes. Si hoy es viernes, avisa al staff para que active el día.","color":"red"}
execute if score #ok hcfg matches 1 if score @s prank_sel > @s prank_lvl unless score #viernes hcfg matches 1 run scoreboard players set #ok hcfg 0
execute if score #ok hcfg matches 1 run function clases:pranks/crear_solicitud
