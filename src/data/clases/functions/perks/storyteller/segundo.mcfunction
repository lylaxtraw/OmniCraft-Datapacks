scoreboard players remove @s[scores={cd_storyteller_1=1..}] cd_storyteller_1 1
scoreboard players remove @s[scores={cd_storyteller_2=1..}] cd_storyteller_2 1
scoreboard players remove @s[scores={cd_storyteller_5=1..}] cd_storyteller_5 1
scoreboard players remove @s[scores={cd_storyteller_6=1..}] cd_storyteller_6 1
scoreboard players remove @s[scores={cd_storyteller_7=1..}] cd_storyteller_7 1
scoreboard players remove @s[scores={cd_storyteller_9=1..}] cd_storyteller_9 1
scoreboard players remove @s[scores={cd_storyteller_10=1..}] cd_storyteller_10 1
execute if score @s sub_storyteller matches 3..3 unless score @s ap_storyteller_0 matches 1 run attribute @s puffish_attributes:experience modifier remove b610fff8-8c1c-584b-b0a3-3a14652ca12d
execute if score @s sub_storyteller matches 3..3 unless score @s ap_storyteller_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add b610fff8-8c1c-584b-b0a3-3a14652ca12d "clases_storyteller" 0.05 multiply_base
execute if score @s sub_storyteller matches 3..3 unless score @s ap_storyteller_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_storyteller_0 1
execute if score @s sub_storyteller matches 4..7 unless score @s ap_storyteller_0 matches 2 run attribute @s puffish_attributes:experience modifier remove b610fff8-8c1c-584b-b0a3-3a14652ca12d
execute if score @s sub_storyteller matches 4..7 unless score @s ap_storyteller_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add b610fff8-8c1c-584b-b0a3-3a14652ca12d "clases_storyteller" 0.1 multiply_base
execute if score @s sub_storyteller matches 4..7 unless score @s ap_storyteller_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_storyteller_0 2
execute if score @s sub_storyteller matches 8..9 unless score @s ap_storyteller_0 matches 3 run attribute @s puffish_attributes:experience modifier remove b610fff8-8c1c-584b-b0a3-3a14652ca12d
execute if score @s sub_storyteller matches 8..9 unless score @s ap_storyteller_0 matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add b610fff8-8c1c-584b-b0a3-3a14652ca12d "clases_storyteller" 0.15 multiply_base
execute if score @s sub_storyteller matches 8..9 unless score @s ap_storyteller_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_storyteller_0 3
execute if score @s sub_storyteller matches 10.. unless score @s ap_storyteller_0 matches 4 run attribute @s puffish_attributes:experience modifier remove b610fff8-8c1c-584b-b0a3-3a14652ca12d
execute if score @s sub_storyteller matches 10.. unless score @s ap_storyteller_0 matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add b610fff8-8c1c-584b-b0a3-3a14652ca12d "clases_storyteller" 0.2 multiply_base
execute if score @s sub_storyteller matches 10.. unless score @s ap_storyteller_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_storyteller_0 4
