scoreboard players remove @s[scores={cd_espeleologo_1=1..}] cd_espeleologo_1 1
scoreboard players remove @s[scores={cd_espeleologo_3=1..}] cd_espeleologo_3 1
scoreboard players remove @s[scores={cd_espeleologo_4=1..}] cd_espeleologo_4 1
scoreboard players remove @s[scores={cd_espeleologo_5=1..}] cd_espeleologo_5 1
scoreboard players remove @s[scores={cd_espeleologo_7=1..}] cd_espeleologo_7 1
scoreboard players remove @s[scores={cd_espeleologo_9=1..}] cd_espeleologo_9 1
scoreboard players remove @s[scores={cd_espeleologo_10=1..}] cd_espeleologo_10 1
execute if score @s sub_espeleologo matches 6..7 unless score @s ap_espeleologo_0 matches 1 run attribute @s puffish_attributes:fall_reduction modifier remove ccf7cc6c-748b-501e-bc07-63ef5e67f3de
execute if score @s sub_espeleologo matches 6..7 unless score @s ap_espeleologo_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:fall_reduction modifier add ccf7cc6c-748b-501e-bc07-63ef5e67f3de "clases_espeleologo" 0.1 multiply_base
execute if score @s sub_espeleologo matches 6..7 unless score @s ap_espeleologo_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_espeleologo_0 1
execute if score @s sub_espeleologo matches 8.. unless score @s ap_espeleologo_0 matches 2 run attribute @s puffish_attributes:fall_reduction modifier remove ccf7cc6c-748b-501e-bc07-63ef5e67f3de
execute if score @s sub_espeleologo matches 8.. unless score @s ap_espeleologo_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:fall_reduction modifier add ccf7cc6c-748b-501e-bc07-63ef5e67f3de "clases_espeleologo" 0.15 multiply_base
execute if score @s sub_espeleologo matches 8.. unless score @s ap_espeleologo_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_espeleologo_0 2

# BEGIN generated cave vision
execute if score @s sub_espeleologo matches 2.. run effect give @s minecraft:night_vision 3 0 true
# END generated cave vision

# BEGIN generated percentage passives
execute if score @s sub_espeleologo matches 10..10 unless score @s apx_6c1d36e336ab matches 13000 run execute if score @s apx_6c1d36e336ab matches 1.. run attribute @s puffish_attributes:mining_speed modifier remove 6c208064-e613-5b51-b514-225356b55afd
execute if score @s sub_espeleologo matches 10..10 unless score @s apx_6c1d36e336ab matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:mining_speed modifier add 6c208064-e613-5b51-b514-225356b55afd "clases_espeleologo_1" 0.2 multiply_base
execute if score @s sub_espeleologo matches 10..10 unless score @s apx_6c1d36e336ab matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_6c1d36e336ab 13000
execute unless score @s sub_espeleologo matches 10.. if score @s apx_6c1d36e336ab matches 1.. run attribute @s puffish_attributes:mining_speed modifier remove 6c208064-e613-5b51-b514-225356b55afd
execute unless score @s sub_espeleologo matches 10.. run scoreboard players set @s apx_6c1d36e336ab 0
# END generated percentage passives
