scoreboard players remove @s[scores={cd_arquero_1=1..}] cd_arquero_1 1
scoreboard players remove @s[scores={cd_arquero_3=1..}] cd_arquero_3 1
scoreboard players remove @s[scores={cd_arquero_4=1..}] cd_arquero_4 1
scoreboard players remove @s[scores={cd_arquero_5=1..}] cd_arquero_5 1
scoreboard players remove @s[scores={cd_arquero_8=1..}] cd_arquero_8 1
scoreboard players remove @s[scores={cd_arquero_9=1..}] cd_arquero_9 1
scoreboard players remove @s[scores={cd_arquero_10=1..}] cd_arquero_10 1
execute if score @s sub_arquero matches 2..5 unless score @s ap_arquero_0 matches 1 run attribute @s puffish_attributes:ranged_damage modifier remove e0b0d161-62e8-5688-8c55-40d3f475ec5b
execute if score @s sub_arquero matches 2..5 unless score @s ap_arquero_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:ranged_damage modifier add e0b0d161-62e8-5688-8c55-40d3f475ec5b "clases_arquero" 0.05 multiply_base
execute if score @s sub_arquero matches 2..5 unless score @s ap_arquero_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquero_0 1
execute if score @s sub_arquero matches 6..6 unless score @s ap_arquero_0 matches 2 run attribute @s puffish_attributes:ranged_damage modifier remove e0b0d161-62e8-5688-8c55-40d3f475ec5b
execute if score @s sub_arquero matches 6..6 unless score @s ap_arquero_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:ranged_damage modifier add e0b0d161-62e8-5688-8c55-40d3f475ec5b "clases_arquero" 0.1 multiply_base
execute if score @s sub_arquero matches 6..6 unless score @s ap_arquero_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquero_0 2
execute if score @s sub_arquero matches 7..9 unless score @s ap_arquero_0 matches 3 run attribute @s puffish_attributes:ranged_damage modifier remove e0b0d161-62e8-5688-8c55-40d3f475ec5b
execute if score @s sub_arquero matches 7..9 unless score @s ap_arquero_0 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:ranged_damage modifier add e0b0d161-62e8-5688-8c55-40d3f475ec5b "clases_arquero" 0.15 multiply_base
execute if score @s sub_arquero matches 7..9 unless score @s ap_arquero_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquero_0 3
execute if score @s sub_arquero matches 10.. unless score @s ap_arquero_0 matches 4 run attribute @s puffish_attributes:ranged_damage modifier remove e0b0d161-62e8-5688-8c55-40d3f475ec5b
execute if score @s sub_arquero matches 10.. unless score @s ap_arquero_0 matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:ranged_damage modifier add e0b0d161-62e8-5688-8c55-40d3f475ec5b "clases_arquero" 0.2 multiply_base
execute if score @s sub_arquero matches 10.. unless score @s ap_arquero_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquero_0 4
execute if score @s sub_arquero matches 6.. unless score @s ap_arquero_1 matches 1 run attribute @s minecraft:generic.movement_speed modifier remove f7156871-d187-5cdb-83ae-5430d5318325
execute if score @s sub_arquero matches 6.. unless score @s ap_arquero_1 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add f7156871-d187-5cdb-83ae-5430d5318325 "clases_arquero" 0.03 multiply_base
execute if score @s sub_arquero matches 6.. unless score @s ap_arquero_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquero_1 1
