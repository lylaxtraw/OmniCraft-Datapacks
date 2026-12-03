scoreboard players remove @s[scores={cd_asesino_2=1..}] cd_asesino_2 1
scoreboard players remove @s[scores={cd_asesino_3=1..}] cd_asesino_3 1
scoreboard players remove @s[scores={cd_asesino_4=1..}] cd_asesino_4 1
scoreboard players remove @s[scores={cd_asesino_6=1..}] cd_asesino_6 1
scoreboard players remove @s[scores={cd_asesino_7=1..}] cd_asesino_7 1
scoreboard players remove @s[scores={cd_asesino_8=1..}] cd_asesino_8 1
scoreboard players remove @s[scores={cd_asesino_10=1..}] cd_asesino_10 1
execute if score @s sub_asesino matches 1..4 unless score @s ap_asesino_0 matches 1 run attribute @s minecraft:generic.attack_speed modifier remove d2424098-1d32-50bf-9208-1ef2d43dfb5a
execute if score @s sub_asesino matches 1..4 unless score @s ap_asesino_0 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.attack_speed modifier add d2424098-1d32-50bf-9208-1ef2d43dfb5a "clases_asesino" 0.05 multiply_base
execute if score @s sub_asesino matches 1..4 unless score @s ap_asesino_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_asesino_0 1
execute if score @s sub_asesino matches 5..8 unless score @s ap_asesino_0 matches 2 run attribute @s minecraft:generic.attack_speed modifier remove d2424098-1d32-50bf-9208-1ef2d43dfb5a
execute if score @s sub_asesino matches 5..8 unless score @s ap_asesino_0 matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.attack_speed modifier add d2424098-1d32-50bf-9208-1ef2d43dfb5a "clases_asesino" 0.1 multiply_base
execute if score @s sub_asesino matches 5..8 unless score @s ap_asesino_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_asesino_0 2
execute if score @s sub_asesino matches 9..9 unless score @s ap_asesino_0 matches 3 run attribute @s minecraft:generic.attack_speed modifier remove d2424098-1d32-50bf-9208-1ef2d43dfb5a
execute if score @s sub_asesino matches 9..9 unless score @s ap_asesino_0 matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.attack_speed modifier add d2424098-1d32-50bf-9208-1ef2d43dfb5a "clases_asesino" 0.15 multiply_base
execute if score @s sub_asesino matches 9..9 unless score @s ap_asesino_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_asesino_0 3
execute if score @s sub_asesino matches 10.. unless score @s ap_asesino_0 matches 4 run attribute @s minecraft:generic.attack_speed modifier remove d2424098-1d32-50bf-9208-1ef2d43dfb5a
execute if score @s sub_asesino matches 10.. unless score @s ap_asesino_0 matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.attack_speed modifier add d2424098-1d32-50bf-9208-1ef2d43dfb5a "clases_asesino" 0.2 multiply_base
execute if score @s sub_asesino matches 10.. unless score @s ap_asesino_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_asesino_0 4
execute if score @s sub_asesino matches 5..8 unless score @s ap_asesino_1 matches 1 run attribute @s minecraft:generic.movement_speed modifier remove 0bdb8ce0-e6c9-5f6b-8010-e875cde2886f
execute if score @s sub_asesino matches 5..8 unless score @s ap_asesino_1 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add 0bdb8ce0-e6c9-5f6b-8010-e875cde2886f "clases_asesino" 0.03 multiply_base
execute if score @s sub_asesino matches 5..8 unless score @s ap_asesino_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_asesino_1 1
execute if score @s sub_asesino matches 9.. unless score @s ap_asesino_1 matches 2 run attribute @s minecraft:generic.movement_speed modifier remove 0bdb8ce0-e6c9-5f6b-8010-e875cde2886f
execute if score @s sub_asesino matches 9.. unless score @s ap_asesino_1 matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add 0bdb8ce0-e6c9-5f6b-8010-e875cde2886f "clases_asesino" 0.05 multiply_base
execute if score @s sub_asesino matches 9.. unless score @s ap_asesino_1 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_asesino_1 2
