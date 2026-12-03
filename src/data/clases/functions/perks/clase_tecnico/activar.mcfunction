scoreboard players set @s cd_cls_active 10800
execute if score @s cl_tecnico matches 4..6 run scoreboard players set @s cd_cls_active 21600
execute if score @s cl_tecnico matches 7..9 run scoreboard players set @s cd_cls_active 43200
execute if score @s cl_tecnico matches 10.. run scoreboard players set @s cd_cls_active 86400
execute if score @s cl_tecnico matches 11.. run scoreboard players operation @s cd_cls_active -= @s cl_tecnico
execute if score @s cl_tecnico matches 11.. run scoreboard players add @s cd_cls_active 10
execute if score @s cl_tecnico matches 1..3 run effect give @s minecraft:haste 30 0 true
execute if score @s cl_tecnico matches 1..3 run effect give @s minecraft:speed 30 0 true
execute if score @s cl_tecnico matches 4..6 run effect give @s minecraft:haste 60 0 true
execute if score @s cl_tecnico matches 4..6 run effect give @s minecraft:speed 60 0 true
execute if score @s cl_tecnico matches 7..9 run effect give @s minecraft:haste 120 0 true
execute if score @s cl_tecnico matches 7..9 run effect give @s minecraft:speed 120 0 true
execute if score @s cl_tecnico matches 10.. run effect give @s minecraft:haste 180 0 true
execute if score @s cl_tecnico matches 10.. run effect give @s minecraft:speed 180 0 true
tellraw @s {"text":"Perk de clase activado: Ingenio técnico.","color":"green"}
title @s actionbar {"text":"Perk de clase activado","color":"green"}
