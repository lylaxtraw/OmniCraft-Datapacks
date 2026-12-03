scoreboard players remove @s[scores={cd_cazador_jefes_1=1..}] cd_cazador_jefes_1 1
scoreboard players remove @s[scores={cd_cazador_jefes_3=1..}] cd_cazador_jefes_3 1
scoreboard players remove @s[scores={cd_cazador_jefes_5=1..}] cd_cazador_jefes_5 1
scoreboard players remove @s[scores={cd_cazador_jefes_6=1..}] cd_cazador_jefes_6 1
scoreboard players remove @s[scores={cd_cazador_jefes_7=1..}] cd_cazador_jefes_7 1
scoreboard players remove @s[scores={cd_cazador_jefes_8=1..}] cd_cazador_jefes_8 1
scoreboard players remove @s[scores={cd_cazador_jefes_10=1..}] cd_cazador_jefes_10 1
execute if score @s sub_cazador_jefes matches 2..3 unless score @s ap_cazador_jefes_0 matches 1 run attribute @s puffish_attributes:melee_damage modifier remove 31a27916-1fa5-5a42-8188-656dd7a2afd9
execute if score @s sub_cazador_jefes matches 2..3 unless score @s ap_cazador_jefes_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:melee_damage modifier add 31a27916-1fa5-5a42-8188-656dd7a2afd9 "clases_cazador_jefes" 0.05 multiply_base
execute if score @s sub_cazador_jefes matches 2..3 unless score @s ap_cazador_jefes_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_cazador_jefes_0 1
execute if score @s sub_cazador_jefes matches 4..9 unless score @s ap_cazador_jefes_0 matches 2 run attribute @s puffish_attributes:melee_damage modifier remove 31a27916-1fa5-5a42-8188-656dd7a2afd9
execute if score @s sub_cazador_jefes matches 4..9 unless score @s ap_cazador_jefes_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:melee_damage modifier add 31a27916-1fa5-5a42-8188-656dd7a2afd9 "clases_cazador_jefes" 0.1 multiply_base
execute if score @s sub_cazador_jefes matches 4..9 unless score @s ap_cazador_jefes_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_cazador_jefes_0 2
execute if score @s sub_cazador_jefes matches 10.. unless score @s ap_cazador_jefes_0 matches 3 run attribute @s puffish_attributes:melee_damage modifier remove 31a27916-1fa5-5a42-8188-656dd7a2afd9
execute if score @s sub_cazador_jefes matches 10.. unless score @s ap_cazador_jefes_0 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:melee_damage modifier add 31a27916-1fa5-5a42-8188-656dd7a2afd9 "clases_cazador_jefes" 0.2 multiply_base
execute if score @s sub_cazador_jefes matches 10.. unless score @s ap_cazador_jefes_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_cazador_jefes_0 3
execute if score @s sub_cazador_jefes matches 9.. unless score @s ap_cazador_jefes_1 matches 1 run attribute @s minecraft:generic.attack_damage modifier remove ab16c974-3354-54d4-b596-23a09f16f803
execute if score @s sub_cazador_jefes matches 9.. unless score @s ap_cazador_jefes_1 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add ab16c974-3354-54d4-b596-23a09f16f803 "clases_cazador_jefes" 0.15 multiply_base
execute if score @s sub_cazador_jefes matches 9.. unless score @s ap_cazador_jefes_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_cazador_jefes_1 1

# BEGIN generated percentage passives
execute if score @s sub_cazador_jefes matches 9..10 unless score @s apx_422cfd96a583 matches 11500 run execute if score @s apx_422cfd96a583 matches 1.. run attribute @s puffish_attributes:melee_resistance modifier remove 48e932b6-7a06-587a-92cc-771c85a6ad4a
execute if score @s sub_cazador_jefes matches 9..10 unless score @s apx_422cfd96a583 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:melee_resistance modifier add 48e932b6-7a06-587a-92cc-771c85a6ad4a "clases_cazador_jefes_2" 0.05 multiply_base
execute if score @s sub_cazador_jefes matches 9..10 unless score @s apx_422cfd96a583 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_422cfd96a583 11500
execute unless score @s sub_cazador_jefes matches 9.. if score @s apx_422cfd96a583 matches 1.. run attribute @s puffish_attributes:melee_resistance modifier remove 48e932b6-7a06-587a-92cc-771c85a6ad4a
execute unless score @s sub_cazador_jefes matches 9.. run scoreboard players set @s apx_422cfd96a583 0
# END generated percentage passives
