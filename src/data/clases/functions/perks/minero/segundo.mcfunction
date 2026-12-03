scoreboard players remove @s[scores={cd_minero_2=1..}] cd_minero_2 1
scoreboard players remove @s[scores={cd_minero_3=1..}] cd_minero_3 1
scoreboard players remove @s[scores={cd_minero_4=1..}] cd_minero_4 1
scoreboard players remove @s[scores={cd_minero_6=1..}] cd_minero_6 1
scoreboard players remove @s[scores={cd_minero_7=1..}] cd_minero_7 1
scoreboard players remove @s[scores={cd_minero_9=1..}] cd_minero_9 1
scoreboard players remove @s[scores={cd_minero_10=1..}] cd_minero_10 1
execute if score @s sub_minero matches 1..4 unless score @s ap_minero_0 matches 1 run attribute @s puffish_attributes:mining_speed modifier remove 44e2ff36-4d77-533c-b407-572aa2c213d8
execute if score @s sub_minero matches 1..4 unless score @s ap_minero_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:mining_speed modifier add 44e2ff36-4d77-533c-b407-572aa2c213d8 "clases_minero" 0.05 multiply_base
execute if score @s sub_minero matches 1..4 unless score @s ap_minero_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_minero_0 1
execute if score @s sub_minero matches 5..7 unless score @s ap_minero_0 matches 2 run attribute @s puffish_attributes:mining_speed modifier remove 44e2ff36-4d77-533c-b407-572aa2c213d8
execute if score @s sub_minero matches 5..7 unless score @s ap_minero_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:mining_speed modifier add 44e2ff36-4d77-533c-b407-572aa2c213d8 "clases_minero" 0.1 multiply_base
execute if score @s sub_minero matches 5..7 unless score @s ap_minero_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_minero_0 2
execute if score @s sub_minero matches 8..9 unless score @s ap_minero_0 matches 3 run attribute @s puffish_attributes:mining_speed modifier remove 44e2ff36-4d77-533c-b407-572aa2c213d8
execute if score @s sub_minero matches 8..9 unless score @s ap_minero_0 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:mining_speed modifier add 44e2ff36-4d77-533c-b407-572aa2c213d8 "clases_minero" 0.15 multiply_base
execute if score @s sub_minero matches 8..9 unless score @s ap_minero_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_minero_0 3
execute if score @s sub_minero matches 10.. unless score @s ap_minero_0 matches 4 run attribute @s puffish_attributes:mining_speed modifier remove 44e2ff36-4d77-533c-b407-572aa2c213d8
execute if score @s sub_minero matches 10.. unless score @s ap_minero_0 matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:mining_speed modifier add 44e2ff36-4d77-533c-b407-572aa2c213d8 "clases_minero" 0.2 multiply_base
execute if score @s sub_minero matches 10.. unless score @s ap_minero_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_minero_0 4
