scoreboard players remove @s[scores={cd_tanque_2=1..}] cd_tanque_2 1
scoreboard players remove @s[scores={cd_tanque_3=1..}] cd_tanque_3 1
scoreboard players remove @s[scores={cd_tanque_4=1..}] cd_tanque_4 1
scoreboard players remove @s[scores={cd_tanque_6=1..}] cd_tanque_6 1
scoreboard players remove @s[scores={cd_tanque_7=1..}] cd_tanque_7 1
scoreboard players remove @s[scores={cd_tanque_8=1..}] cd_tanque_8 1
scoreboard players remove @s[scores={cd_tanque_10=1..}] cd_tanque_10 1
execute if score @s sub_tanque matches 1..4 unless score @s ap_tanque_0 matches 1 run attribute @s minecraft:generic.max_health modifier remove 62fd8bb7-575d-5420-ade4-17d225ff99e1
execute if score @s sub_tanque matches 1..4 unless score @s ap_tanque_0 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 62fd8bb7-575d-5420-ade4-17d225ff99e1 "clases_tanque" 2 add
execute if score @s sub_tanque matches 1..4 unless score @s ap_tanque_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_tanque_0 1
execute if score @s sub_tanque matches 5..8 unless score @s ap_tanque_0 matches 2 run attribute @s minecraft:generic.max_health modifier remove 62fd8bb7-575d-5420-ade4-17d225ff99e1
execute if score @s sub_tanque matches 5..8 unless score @s ap_tanque_0 matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 62fd8bb7-575d-5420-ade4-17d225ff99e1 "clases_tanque" 4 add
execute if score @s sub_tanque matches 5..8 unless score @s ap_tanque_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_tanque_0 2
execute if score @s sub_tanque matches 9..9 unless score @s ap_tanque_0 matches 3 run attribute @s minecraft:generic.max_health modifier remove 62fd8bb7-575d-5420-ade4-17d225ff99e1
execute if score @s sub_tanque matches 9..9 unless score @s ap_tanque_0 matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 62fd8bb7-575d-5420-ade4-17d225ff99e1 "clases_tanque" 6 add
execute if score @s sub_tanque matches 9..9 unless score @s ap_tanque_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_tanque_0 3
execute if score @s sub_tanque matches 10.. unless score @s ap_tanque_0 matches 4 run attribute @s minecraft:generic.max_health modifier remove 62fd8bb7-575d-5420-ade4-17d225ff99e1
execute if score @s sub_tanque matches 10.. unless score @s ap_tanque_0 matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 62fd8bb7-575d-5420-ade4-17d225ff99e1 "clases_tanque" 8 add
execute if score @s sub_tanque matches 10.. unless score @s ap_tanque_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_tanque_0 4
execute if score @s sub_tanque matches 5.. unless score @s ap_tanque_1 matches 1 run attribute @s minecraft:generic.knockback_resistance modifier remove 683bc59e-f6a9-59b5-9bf5-2ddce0c9c352
execute if score @s sub_tanque matches 5.. unless score @s ap_tanque_1 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.knockback_resistance modifier add 683bc59e-f6a9-59b5-9bf5-2ddce0c9c352 "clases_tanque" 0.1 add
execute if score @s sub_tanque matches 5.. unless score @s ap_tanque_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_tanque_1 1
