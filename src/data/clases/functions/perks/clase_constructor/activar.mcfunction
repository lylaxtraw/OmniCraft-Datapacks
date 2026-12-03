scoreboard players set @s cd_cls_active 10800
execute if score @s cl_constructor matches 4..6 run scoreboard players set @s cd_cls_active 21600
execute if score @s cl_constructor matches 7..9 run scoreboard players set @s cd_cls_active 43200
execute if score @s cl_constructor matches 10.. run scoreboard players set @s cd_cls_active 86400
execute if score @s cl_constructor matches 11.. run scoreboard players operation @s cd_cls_active -= @s cl_constructor
execute if score @s cl_constructor matches 11.. run scoreboard players add @s cd_cls_active 10
execute if score @s cl_constructor matches 1..3 run effect give @s minecraft:haste 30 0 true
execute if score @s cl_constructor matches 1..3 run effect give @s minecraft:night_vision 30 0 true
execute if score @s cl_constructor matches 4..6 run effect give @s minecraft:haste 60 0 true
execute if score @s cl_constructor matches 4..6 run effect give @s minecraft:night_vision 60 0 true
execute if score @s cl_constructor matches 7..9 run effect give @s minecraft:haste 120 0 true
execute if score @s cl_constructor matches 7..9 run effect give @s minecraft:night_vision 120 0 true
execute if score @s cl_constructor matches 10.. run effect give @s minecraft:haste 180 0 true
execute if score @s cl_constructor matches 10.. run effect give @s minecraft:night_vision 180 0 true
tellraw @s {"text":"Perk de clase activado: Manos de obra.","color":"green"}
title @s actionbar {"text":"Perk de clase activado","color":"green"}
