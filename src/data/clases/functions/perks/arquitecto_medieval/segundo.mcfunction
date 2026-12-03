scoreboard players remove @s[scores={cd_arquitecto_medieval_1=1..}] cd_arquitecto_medieval_1 1
scoreboard players remove @s[scores={cd_arquitecto_medieval_3=1..}] cd_arquitecto_medieval_3 1
scoreboard players remove @s[scores={cd_arquitecto_medieval_4=1..}] cd_arquitecto_medieval_4 1
scoreboard players remove @s[scores={cd_arquitecto_medieval_5=1..}] cd_arquitecto_medieval_5 1
scoreboard players remove @s[scores={cd_arquitecto_medieval_8=1..}] cd_arquitecto_medieval_8 1
scoreboard players remove @s[scores={cd_arquitecto_medieval_9=1..}] cd_arquitecto_medieval_9 1
scoreboard players remove @s[scores={cd_arquitecto_medieval_10=1..}] cd_arquitecto_medieval_10 1
execute if score @s sub_arquitecto_medieval matches 2..5 unless score @s ap_arquitecto_medieval_0 matches 1 run attribute @s minecraft:generic.knockback_resistance modifier remove b3c3e9f6-1f4e-5bb9-9222-d2c48c6645f7
execute if score @s sub_arquitecto_medieval matches 2..5 unless score @s ap_arquitecto_medieval_0 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.knockback_resistance modifier add b3c3e9f6-1f4e-5bb9-9222-d2c48c6645f7 "clases_arquitecto_medieval" 0.05 add
execute if score @s sub_arquitecto_medieval matches 2..5 unless score @s ap_arquitecto_medieval_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquitecto_medieval_0 1
execute if score @s sub_arquitecto_medieval matches 6..6 unless score @s ap_arquitecto_medieval_0 matches 2 run attribute @s minecraft:generic.knockback_resistance modifier remove b3c3e9f6-1f4e-5bb9-9222-d2c48c6645f7
execute if score @s sub_arquitecto_medieval matches 6..6 unless score @s ap_arquitecto_medieval_0 matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.knockback_resistance modifier add b3c3e9f6-1f4e-5bb9-9222-d2c48c6645f7 "clases_arquitecto_medieval" 0.1 add
execute if score @s sub_arquitecto_medieval matches 6..6 unless score @s ap_arquitecto_medieval_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquitecto_medieval_0 2
execute if score @s sub_arquitecto_medieval matches 7..9 unless score @s ap_arquitecto_medieval_0 matches 3 run attribute @s minecraft:generic.knockback_resistance modifier remove b3c3e9f6-1f4e-5bb9-9222-d2c48c6645f7
execute if score @s sub_arquitecto_medieval matches 7..9 unless score @s ap_arquitecto_medieval_0 matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.knockback_resistance modifier add b3c3e9f6-1f4e-5bb9-9222-d2c48c6645f7 "clases_arquitecto_medieval" 0.15 add
execute if score @s sub_arquitecto_medieval matches 7..9 unless score @s ap_arquitecto_medieval_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquitecto_medieval_0 3
execute if score @s sub_arquitecto_medieval matches 10.. unless score @s ap_arquitecto_medieval_0 matches 4 run attribute @s minecraft:generic.knockback_resistance modifier remove b3c3e9f6-1f4e-5bb9-9222-d2c48c6645f7
execute if score @s sub_arquitecto_medieval matches 10.. unless score @s ap_arquitecto_medieval_0 matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.knockback_resistance modifier add b3c3e9f6-1f4e-5bb9-9222-d2c48c6645f7 "clases_arquitecto_medieval" 0.2 add
execute if score @s sub_arquitecto_medieval matches 10.. unless score @s ap_arquitecto_medieval_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_arquitecto_medieval_0 4
