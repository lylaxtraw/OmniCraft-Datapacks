scoreboard players remove @s[scores={cd_cartografo_1=1..}] cd_cartografo_1 1
scoreboard players remove @s[scores={cd_cartografo_3=1..}] cd_cartografo_3 1
scoreboard players remove @s[scores={cd_cartografo_4=1..}] cd_cartografo_4 1
scoreboard players remove @s[scores={cd_cartografo_6=1..}] cd_cartografo_6 1
scoreboard players remove @s[scores={cd_cartografo_8=1..}] cd_cartografo_8 1
scoreboard players remove @s[scores={cd_cartografo_9=1..}] cd_cartografo_9 1
scoreboard players remove @s[scores={cd_cartografo_10=1..}] cd_cartografo_10 1
execute if score @s sub_cartografo matches 2..4 unless score @s ap_cartografo_0 matches 1 run attribute @s minecraft:generic.movement_speed modifier remove 8cf4f3b2-0452-5c91-a44c-4f30d416cd30
execute if score @s sub_cartografo matches 2..4 unless score @s ap_cartografo_0 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add 8cf4f3b2-0452-5c91-a44c-4f30d416cd30 "clases_cartografo" 0.03 multiply_base
execute if score @s sub_cartografo matches 2..4 unless score @s ap_cartografo_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_cartografo_0 1
execute if score @s sub_cartografo matches 5..6 unless score @s ap_cartografo_0 matches 2 run attribute @s minecraft:generic.movement_speed modifier remove 8cf4f3b2-0452-5c91-a44c-4f30d416cd30
execute if score @s sub_cartografo matches 5..6 unless score @s ap_cartografo_0 matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add 8cf4f3b2-0452-5c91-a44c-4f30d416cd30 "clases_cartografo" 0.06 multiply_base
execute if score @s sub_cartografo matches 5..6 unless score @s ap_cartografo_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_cartografo_0 2
execute if score @s sub_cartografo matches 7..9 unless score @s ap_cartografo_0 matches 3 run attribute @s minecraft:generic.movement_speed modifier remove 8cf4f3b2-0452-5c91-a44c-4f30d416cd30
execute if score @s sub_cartografo matches 7..9 unless score @s ap_cartografo_0 matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add 8cf4f3b2-0452-5c91-a44c-4f30d416cd30 "clases_cartografo" 0.09 multiply_base
execute if score @s sub_cartografo matches 7..9 unless score @s ap_cartografo_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_cartografo_0 3
execute if score @s sub_cartografo matches 10.. unless score @s ap_cartografo_0 matches 4 run attribute @s minecraft:generic.movement_speed modifier remove 8cf4f3b2-0452-5c91-a44c-4f30d416cd30
execute if score @s sub_cartografo matches 10.. unless score @s ap_cartografo_0 matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add 8cf4f3b2-0452-5c91-a44c-4f30d416cd30 "clases_cartografo" 0.2 multiply_base
execute if score @s sub_cartografo matches 10.. unless score @s ap_cartografo_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_cartografo_0 4
