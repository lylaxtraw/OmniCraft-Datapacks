scoreboard players remove @s[scores={cd_pve_1=1..}] cd_pve_1 1
scoreboard players remove @s[scores={cd_pve_2=1..}] cd_pve_2 1
scoreboard players remove @s[scores={cd_pve_5=1..}] cd_pve_5 1
scoreboard players remove @s[scores={cd_pve_6=1..}] cd_pve_6 1
scoreboard players remove @s[scores={cd_pve_7=1..}] cd_pve_7 1
scoreboard players remove @s[scores={cd_pve_8=1..}] cd_pve_8 1
scoreboard players remove @s[scores={cd_pve_10=1..}] cd_pve_10 1
execute if score @s sub_pve matches 3..3 unless score @s ap_pve_0 matches 1 run attribute @s puffish_attributes:melee_damage modifier remove 6983ed0b-d34c-5e95-920e-a7c04ca7631a
execute if score @s sub_pve matches 3..3 unless score @s ap_pve_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:melee_damage modifier add 6983ed0b-d34c-5e95-920e-a7c04ca7631a "clases_pve" 0.05 multiply_base
execute if score @s sub_pve matches 3..3 unless score @s ap_pve_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pve_0 1
execute if score @s sub_pve matches 4..8 unless score @s ap_pve_0 matches 2 run attribute @s puffish_attributes:melee_damage modifier remove 6983ed0b-d34c-5e95-920e-a7c04ca7631a
execute if score @s sub_pve matches 4..8 unless score @s ap_pve_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:melee_damage modifier add 6983ed0b-d34c-5e95-920e-a7c04ca7631a "clases_pve" 0.1 multiply_base
execute if score @s sub_pve matches 4..8 unless score @s ap_pve_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pve_0 2
execute if score @s sub_pve matches 9..9 unless score @s ap_pve_0 matches 3 run attribute @s puffish_attributes:melee_damage modifier remove 6983ed0b-d34c-5e95-920e-a7c04ca7631a
execute if score @s sub_pve matches 9..9 unless score @s ap_pve_0 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:melee_damage modifier add 6983ed0b-d34c-5e95-920e-a7c04ca7631a "clases_pve" 0.15 multiply_base
execute if score @s sub_pve matches 9..9 unless score @s ap_pve_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pve_0 3
execute if score @s sub_pve matches 10.. unless score @s ap_pve_0 matches 4 run attribute @s puffish_attributes:melee_damage modifier remove 6983ed0b-d34c-5e95-920e-a7c04ca7631a
execute if score @s sub_pve matches 10.. unless score @s ap_pve_0 matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:melee_damage modifier add 6983ed0b-d34c-5e95-920e-a7c04ca7631a "clases_pve" 0.2 multiply_base
execute if score @s sub_pve matches 10.. unless score @s ap_pve_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pve_0 4
execute if score @s sub_pve matches 9.. unless score @s ap_pve_1 matches 1 run attribute @s minecraft:generic.max_health modifier remove 678a2f6f-2853-54d5-a245-ac16f0a63209
execute if score @s sub_pve matches 9.. unless score @s ap_pve_1 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 678a2f6f-2853-54d5-a245-ac16f0a63209 "clases_pve" 2 add
execute if score @s sub_pve matches 9.. unless score @s ap_pve_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pve_1 1
