scoreboard players set @s cd_cls_active 10800
execute if score @s cl_roleador matches 4..6 run scoreboard players set @s cd_cls_active 21600
execute if score @s cl_roleador matches 7..9 run scoreboard players set @s cd_cls_active 43200
execute if score @s cl_roleador matches 10.. run scoreboard players set @s cd_cls_active 86400
execute if score @s cl_roleador matches 11.. run scoreboard players operation @s cd_cls_active -= @s cl_roleador
execute if score @s cl_roleador matches 11.. run scoreboard players add @s cd_cls_active 10
execute if score @s cl_roleador matches 1..3 run effect give @s minecraft:luck 30 0 true
execute if score @s cl_roleador matches 1..3 run effect give @s minecraft:hero_of_the_village 30 0 true
execute if score @s cl_roleador matches 4..6 run effect give @s minecraft:luck 60 0 true
execute if score @s cl_roleador matches 4..6 run effect give @s minecraft:hero_of_the_village 60 0 true
execute if score @s cl_roleador matches 7..9 run effect give @s minecraft:luck 120 0 true
execute if score @s cl_roleador matches 7..9 run effect give @s minecraft:hero_of_the_village 120 0 true
execute if score @s cl_roleador matches 10.. run effect give @s minecraft:luck 180 0 true
execute if score @s cl_roleador matches 10.. run effect give @s minecraft:hero_of_the_village 180 0 true
tellraw @s {"text":"Perk de clase activado: Voz de la historia.","color":"green"}
title @s actionbar {"text":"Perk de clase activado","color":"green"}
