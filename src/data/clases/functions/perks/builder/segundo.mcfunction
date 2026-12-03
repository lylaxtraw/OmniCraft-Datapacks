scoreboard players remove @s[scores={cd_builder_1=1..}] cd_builder_1 1
scoreboard players remove @s[scores={cd_builder_2=1..}] cd_builder_2 1
scoreboard players remove @s[scores={cd_builder_4=1..}] cd_builder_4 1
scoreboard players remove @s[scores={cd_builder_6=1..}] cd_builder_6 1
scoreboard players remove @s[scores={cd_builder_8=1..}] cd_builder_8 1
scoreboard players remove @s[scores={cd_builder_9=1..}] cd_builder_9 1
scoreboard players remove @s[scores={cd_builder_10=1..}] cd_builder_10 1
execute if score @s sub_builder matches 3..4 unless score @s ap_builder_0 matches 1 run attribute @s forge:block_reach modifier remove 463c30a0-2799-5b1a-b23b-2454e4d10076
execute if score @s sub_builder matches 3..4 unless score @s ap_builder_0 matches 1 run execute store success score @s tmp run attribute @s forge:block_reach modifier add 463c30a0-2799-5b1a-b23b-2454e4d10076 "clases_builder" 0.05 multiply_base
execute if score @s sub_builder matches 3..4 unless score @s ap_builder_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_builder_0 1
execute if score @s sub_builder matches 5..6 unless score @s ap_builder_0 matches 2 run attribute @s forge:block_reach modifier remove 463c30a0-2799-5b1a-b23b-2454e4d10076
execute if score @s sub_builder matches 5..6 unless score @s ap_builder_0 matches 2 run execute store success score @s tmp run attribute @s forge:block_reach modifier add 463c30a0-2799-5b1a-b23b-2454e4d10076 "clases_builder" 0.1 multiply_base
execute if score @s sub_builder matches 5..6 unless score @s ap_builder_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_builder_0 2
execute if score @s sub_builder matches 7..9 unless score @s ap_builder_0 matches 3 run attribute @s forge:block_reach modifier remove 463c30a0-2799-5b1a-b23b-2454e4d10076
execute if score @s sub_builder matches 7..9 unless score @s ap_builder_0 matches 3 run execute store success score @s tmp run attribute @s forge:block_reach modifier add 463c30a0-2799-5b1a-b23b-2454e4d10076 "clases_builder" 0.15 multiply_base
execute if score @s sub_builder matches 7..9 unless score @s ap_builder_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_builder_0 3
execute if score @s sub_builder matches 10.. unless score @s ap_builder_0 matches 4 run attribute @s forge:block_reach modifier remove 463c30a0-2799-5b1a-b23b-2454e4d10076
execute if score @s sub_builder matches 10.. unless score @s ap_builder_0 matches 4 run execute store success score @s tmp run attribute @s forge:block_reach modifier add 463c30a0-2799-5b1a-b23b-2454e4d10076 "clases_builder" 0.2 multiply_base
execute if score @s sub_builder matches 10.. unless score @s ap_builder_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_builder_0 4
execute if score @s sub_builder matches 7.. unless score @s ap_builder_1 matches 1 run attribute @s puffish_attributes:fall_reduction modifier remove ca861a1c-2599-53d8-b828-67a8f4d5b11e
execute if score @s sub_builder matches 7.. unless score @s ap_builder_1 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:fall_reduction modifier add ca861a1c-2599-53d8-b828-67a8f4d5b11e "clases_builder" 0.15 multiply_base
execute if score @s sub_builder matches 7.. unless score @s ap_builder_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_builder_1 1
