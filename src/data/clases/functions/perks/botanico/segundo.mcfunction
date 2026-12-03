scoreboard players remove @s[scores={cd_botanico_1=1..}] cd_botanico_1 1
scoreboard players remove @s[scores={cd_botanico_3=1..}] cd_botanico_3 1
scoreboard players remove @s[scores={cd_botanico_4=1..}] cd_botanico_4 1
scoreboard players remove @s[scores={cd_botanico_5=1..}] cd_botanico_5 1
scoreboard players remove @s[scores={cd_botanico_8=1..}] cd_botanico_8 1
scoreboard players remove @s[scores={cd_botanico_9=1..}] cd_botanico_9 1
scoreboard players remove @s[scores={cd_botanico_10=1..}] cd_botanico_10 1
execute if score @s sub_botanico matches 2..5 unless score @s ap_botanico_0 matches 1 run attribute @s puffish_attributes:natural_regeneration modifier remove fc2d4d3f-21e8-5a28-8384-2ee5808b49b3
execute if score @s sub_botanico matches 2..5 unless score @s ap_botanico_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:natural_regeneration modifier add fc2d4d3f-21e8-5a28-8384-2ee5808b49b3 "clases_botanico" 0.05 multiply_base
execute if score @s sub_botanico matches 2..5 unless score @s ap_botanico_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_botanico_0 1
execute if score @s sub_botanico matches 6..6 unless score @s ap_botanico_0 matches 2 run attribute @s puffish_attributes:natural_regeneration modifier remove fc2d4d3f-21e8-5a28-8384-2ee5808b49b3
execute if score @s sub_botanico matches 6..6 unless score @s ap_botanico_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:natural_regeneration modifier add fc2d4d3f-21e8-5a28-8384-2ee5808b49b3 "clases_botanico" 0.1 multiply_base
execute if score @s sub_botanico matches 6..6 unless score @s ap_botanico_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_botanico_0 2
execute if score @s sub_botanico matches 7..9 unless score @s ap_botanico_0 matches 3 run attribute @s puffish_attributes:natural_regeneration modifier remove fc2d4d3f-21e8-5a28-8384-2ee5808b49b3
execute if score @s sub_botanico matches 7..9 unless score @s ap_botanico_0 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:natural_regeneration modifier add fc2d4d3f-21e8-5a28-8384-2ee5808b49b3 "clases_botanico" 0.15 multiply_base
execute if score @s sub_botanico matches 7..9 unless score @s ap_botanico_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_botanico_0 3
execute if score @s sub_botanico matches 10.. unless score @s ap_botanico_0 matches 4 run attribute @s puffish_attributes:natural_regeneration modifier remove fc2d4d3f-21e8-5a28-8384-2ee5808b49b3
execute if score @s sub_botanico matches 10.. unless score @s ap_botanico_0 matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:natural_regeneration modifier add fc2d4d3f-21e8-5a28-8384-2ee5808b49b3 "clases_botanico" 0.2 multiply_base
execute if score @s sub_botanico matches 10.. unless score @s ap_botanico_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_botanico_0 4
