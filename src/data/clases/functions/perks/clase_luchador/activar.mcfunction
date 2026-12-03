scoreboard players set @s cd_cls_active 10800
execute if score @s cl_luchador matches 4..6 run scoreboard players set @s cd_cls_active 21600
execute if score @s cl_luchador matches 7..9 run scoreboard players set @s cd_cls_active 43200
execute if score @s cl_luchador matches 10.. run scoreboard players set @s cd_cls_active 86400
execute if score @s cl_luchador matches 11.. run scoreboard players operation @s cd_cls_active -= @s cl_luchador
execute if score @s cl_luchador matches 11.. run scoreboard players add @s cd_cls_active 10
execute if score @s cl_luchador matches 1..3 run effect give @s minecraft:strength 30 0 true
execute if score @s cl_luchador matches 1..3 run effect give @s minecraft:resistance 30 0 true
execute if score @s cl_luchador matches 4..6 run effect give @s minecraft:strength 60 0 true
execute if score @s cl_luchador matches 4..6 run effect give @s minecraft:resistance 60 0 true
execute if score @s cl_luchador matches 7..9 run effect give @s minecraft:strength 120 0 true
execute if score @s cl_luchador matches 7..9 run effect give @s minecraft:resistance 120 0 true
execute if score @s cl_luchador matches 10.. run effect give @s minecraft:strength 180 0 true
execute if score @s cl_luchador matches 10.. run effect give @s minecraft:resistance 180 0 true
tellraw @s {"text":"Perk de clase activado: Espíritu de combate.","color":"green"}
title @s actionbar {"text":"Perk de clase activado","color":"green"}
