scoreboard players remove @s[scores={cd_domador_1=1..}] cd_domador_1 1
scoreboard players remove @s[scores={cd_domador_2=1..}] cd_domador_2 1
scoreboard players remove @s[scores={cd_domador_4=1..}] cd_domador_4 1
scoreboard players remove @s[scores={cd_domador_6=1..}] cd_domador_6 1
scoreboard players remove @s[scores={cd_domador_8=1..}] cd_domador_8 1
scoreboard players remove @s[scores={cd_domador_9=1..}] cd_domador_9 1
scoreboard players remove @s[scores={cd_domador_10=1..}] cd_domador_10 1
execute if score @s sub_domador matches 3..4 unless score @s ap_domador_0 matches 1 run attribute @s puffish_attributes:tamed_resistance modifier remove ffc72493-5587-5bab-8c4b-50b5a3fb84e0
execute if score @s sub_domador matches 3..4 unless score @s ap_domador_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:tamed_resistance modifier add ffc72493-5587-5bab-8c4b-50b5a3fb84e0 "clases_domador" 0.05 multiply_base
execute if score @s sub_domador matches 3..4 unless score @s ap_domador_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_domador_0 1
execute if score @s sub_domador matches 5..6 unless score @s ap_domador_0 matches 2 run attribute @s puffish_attributes:tamed_resistance modifier remove ffc72493-5587-5bab-8c4b-50b5a3fb84e0
execute if score @s sub_domador matches 5..6 unless score @s ap_domador_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:tamed_resistance modifier add ffc72493-5587-5bab-8c4b-50b5a3fb84e0 "clases_domador" 0.1 multiply_base
execute if score @s sub_domador matches 5..6 unless score @s ap_domador_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_domador_0 2
execute if score @s sub_domador matches 7..9 unless score @s ap_domador_0 matches 3 run attribute @s puffish_attributes:tamed_resistance modifier remove ffc72493-5587-5bab-8c4b-50b5a3fb84e0
execute if score @s sub_domador matches 7..9 unless score @s ap_domador_0 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:tamed_resistance modifier add ffc72493-5587-5bab-8c4b-50b5a3fb84e0 "clases_domador" 0.15 multiply_base
execute if score @s sub_domador matches 7..9 unless score @s ap_domador_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_domador_0 3
execute if score @s sub_domador matches 10.. unless score @s ap_domador_0 matches 4 run attribute @s puffish_attributes:tamed_resistance modifier remove ffc72493-5587-5bab-8c4b-50b5a3fb84e0
execute if score @s sub_domador matches 10.. unless score @s ap_domador_0 matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:tamed_resistance modifier add ffc72493-5587-5bab-8c4b-50b5a3fb84e0 "clases_domador" 0.2 multiply_base
execute if score @s sub_domador matches 10.. unless score @s ap_domador_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_domador_0 4
execute if score @s sub_domador matches 5..6 unless score @s ap_domador_1 matches 1 run attribute @s puffish_attributes:tamed_damage modifier remove a6fd73c3-8db2-5627-aa9b-8921cbc0532e
execute if score @s sub_domador matches 5..6 unless score @s ap_domador_1 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:tamed_damage modifier add a6fd73c3-8db2-5627-aa9b-8921cbc0532e "clases_domador" 0.1 multiply_base
execute if score @s sub_domador matches 5..6 unless score @s ap_domador_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_domador_1 1
execute if score @s sub_domador matches 7..9 unless score @s ap_domador_1 matches 2 run attribute @s puffish_attributes:tamed_damage modifier remove a6fd73c3-8db2-5627-aa9b-8921cbc0532e
execute if score @s sub_domador matches 7..9 unless score @s ap_domador_1 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:tamed_damage modifier add a6fd73c3-8db2-5627-aa9b-8921cbc0532e "clases_domador" 0.15 multiply_base
execute if score @s sub_domador matches 7..9 unless score @s ap_domador_1 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_domador_1 2
execute if score @s sub_domador matches 10.. unless score @s ap_domador_1 matches 3 run attribute @s puffish_attributes:tamed_damage modifier remove a6fd73c3-8db2-5627-aa9b-8921cbc0532e
execute if score @s sub_domador matches 10.. unless score @s ap_domador_1 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:tamed_damage modifier add a6fd73c3-8db2-5627-aa9b-8921cbc0532e "clases_domador" 0.2 multiply_base
execute if score @s sub_domador matches 10.. unless score @s ap_domador_1 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_domador_1 3
execute if score @s sub_domador matches 7.. unless score @s ap_domador_2 matches 1 run attribute @s puffish_attributes:mount_speed modifier remove bc8b1c9a-c727-5038-ad41-8f1a269145ac
execute if score @s sub_domador matches 7.. unless score @s ap_domador_2 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:mount_speed modifier add bc8b1c9a-c727-5038-ad41-8f1a269145ac "clases_domador" 0.05 multiply_base
execute if score @s sub_domador matches 7.. unless score @s ap_domador_2 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_domador_2 1
