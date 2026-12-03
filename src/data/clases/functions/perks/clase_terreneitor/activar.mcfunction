scoreboard players set @s cd_cls_active 10800
execute if score @s cl_terreneitor matches 4..6 run scoreboard players set @s cd_cls_active 21600
execute if score @s cl_terreneitor matches 7..9 run scoreboard players set @s cd_cls_active 43200
execute if score @s cl_terreneitor matches 10.. run scoreboard players set @s cd_cls_active 86400
execute if score @s cl_terreneitor matches 11.. run scoreboard players operation @s cd_cls_active -= @s cl_terreneitor
execute if score @s cl_terreneitor matches 11.. run scoreboard players add @s cd_cls_active 10
execute if score @s cl_terreneitor matches 1..3 run effect give @s minecraft:haste 15 0 true
execute if score @s cl_terreneitor matches 1..3 run effect give @s minecraft:strength 15 0 true
execute if score @s cl_terreneitor matches 1..3 run effect give @s minecraft:luck 15 0 true
execute if score @s cl_terreneitor matches 1..3 run effect give @s minecraft:speed 15 0 true
execute if score @s cl_terreneitor matches 4..6 run effect give @s minecraft:haste 30 0 true
execute if score @s cl_terreneitor matches 4..6 run effect give @s minecraft:strength 30 0 true
execute if score @s cl_terreneitor matches 4..6 run effect give @s minecraft:luck 30 0 true
execute if score @s cl_terreneitor matches 4..6 run effect give @s minecraft:speed 30 0 true
execute if score @s cl_terreneitor matches 7..9 run effect give @s minecraft:haste 60 0 true
execute if score @s cl_terreneitor matches 7..9 run effect give @s minecraft:strength 60 0 true
execute if score @s cl_terreneitor matches 7..9 run effect give @s minecraft:luck 60 0 true
execute if score @s cl_terreneitor matches 7..9 run effect give @s minecraft:speed 60 0 true
execute if score @s cl_terreneitor matches 10.. run effect give @s minecraft:haste 90 0 true
execute if score @s cl_terreneitor matches 10.. run effect give @s minecraft:strength 90 0 true
execute if score @s cl_terreneitor matches 10.. run effect give @s minecraft:luck 90 0 true
execute if score @s cl_terreneitor matches 10.. run effect give @s minecraft:speed 90 0 true
tellraw @s {"text":"Perk de clase activado: Todoterreno.","color":"green"}
title @s actionbar {"text":"Perk de clase activado","color":"green"}
