scoreboard players remove @s[scores={cd_machinery_1=1..}] cd_machinery_1 1
scoreboard players remove @s[scores={cd_machinery_3=1..}] cd_machinery_3 1
scoreboard players remove @s[scores={cd_machinery_4=1..}] cd_machinery_4 1
scoreboard players remove @s[scores={cd_machinery_5=1..}] cd_machinery_5 1
scoreboard players remove @s[scores={cd_machinery_8=1..}] cd_machinery_8 1
scoreboard players remove @s[scores={cd_machinery_9=1..}] cd_machinery_9 1
scoreboard players remove @s[scores={cd_machinery_10=1..}] cd_machinery_10 1
execute if score @s sub_machinery matches 2..5 unless score @s ap_machinery_0 matches 1 run attribute @s puffish_attributes:fortune modifier remove 76c0b056-10e3-598e-a56a-d5e21d5b8dbc
execute if score @s sub_machinery matches 2..5 unless score @s ap_machinery_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 76c0b056-10e3-598e-a56a-d5e21d5b8dbc "clases_machinery" 0.05 add
execute if score @s sub_machinery matches 2..5 unless score @s ap_machinery_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_machinery_0 1
execute if score @s sub_machinery matches 6..6 unless score @s ap_machinery_0 matches 2 run attribute @s puffish_attributes:fortune modifier remove 76c0b056-10e3-598e-a56a-d5e21d5b8dbc
execute if score @s sub_machinery matches 6..6 unless score @s ap_machinery_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 76c0b056-10e3-598e-a56a-d5e21d5b8dbc "clases_machinery" 0.1 add
execute if score @s sub_machinery matches 6..6 unless score @s ap_machinery_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_machinery_0 2
execute if score @s sub_machinery matches 7..9 unless score @s ap_machinery_0 matches 3 run attribute @s puffish_attributes:fortune modifier remove 76c0b056-10e3-598e-a56a-d5e21d5b8dbc
execute if score @s sub_machinery matches 7..9 unless score @s ap_machinery_0 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 76c0b056-10e3-598e-a56a-d5e21d5b8dbc "clases_machinery" 0.15 add
execute if score @s sub_machinery matches 7..9 unless score @s ap_machinery_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_machinery_0 3
execute if score @s sub_machinery matches 10.. unless score @s ap_machinery_0 matches 4 run attribute @s puffish_attributes:fortune modifier remove 76c0b056-10e3-598e-a56a-d5e21d5b8dbc
execute if score @s sub_machinery matches 10.. unless score @s ap_machinery_0 matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 76c0b056-10e3-598e-a56a-d5e21d5b8dbc "clases_machinery" 0.2 add
execute if score @s sub_machinery matches 10.. unless score @s ap_machinery_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_machinery_0 4
