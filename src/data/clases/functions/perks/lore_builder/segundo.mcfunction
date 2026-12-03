scoreboard players remove @s[scores={cd_lore_builder_2=1..}] cd_lore_builder_2 1
scoreboard players remove @s[scores={cd_lore_builder_3=1..}] cd_lore_builder_3 1
scoreboard players remove @s[scores={cd_lore_builder_4=1..}] cd_lore_builder_4 1
scoreboard players remove @s[scores={cd_lore_builder_5=1..}] cd_lore_builder_5 1
scoreboard players remove @s[scores={cd_lore_builder_7=1..}] cd_lore_builder_7 1
scoreboard players remove @s[scores={cd_lore_builder_9=1..}] cd_lore_builder_9 1
scoreboard players remove @s[scores={cd_lore_builder_10=1..}] cd_lore_builder_10 1
execute if score @s sub_lore_builder matches 1..5 unless score @s ap_lore_builder_0 matches 1 run attribute @s minecraft:generic.luck modifier remove 984b8f20-209d-5880-885d-a5043dfe1f63
execute if score @s sub_lore_builder matches 1..5 unless score @s ap_lore_builder_0 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.luck modifier add 984b8f20-209d-5880-885d-a5043dfe1f63 "clases_lore_builder" 0.5 add
execute if score @s sub_lore_builder matches 1..5 unless score @s ap_lore_builder_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_lore_builder_0 1
execute if score @s sub_lore_builder matches 6..7 unless score @s ap_lore_builder_0 matches 2 run attribute @s minecraft:generic.luck modifier remove 984b8f20-209d-5880-885d-a5043dfe1f63
execute if score @s sub_lore_builder matches 6..7 unless score @s ap_lore_builder_0 matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.luck modifier add 984b8f20-209d-5880-885d-a5043dfe1f63 "clases_lore_builder" 1.0 add
execute if score @s sub_lore_builder matches 6..7 unless score @s ap_lore_builder_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_lore_builder_0 2
execute if score @s sub_lore_builder matches 8..9 unless score @s ap_lore_builder_0 matches 3 run attribute @s minecraft:generic.luck modifier remove 984b8f20-209d-5880-885d-a5043dfe1f63
execute if score @s sub_lore_builder matches 8..9 unless score @s ap_lore_builder_0 matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.luck modifier add 984b8f20-209d-5880-885d-a5043dfe1f63 "clases_lore_builder" 1.5 add
execute if score @s sub_lore_builder matches 8..9 unless score @s ap_lore_builder_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_lore_builder_0 3
execute if score @s sub_lore_builder matches 10.. unless score @s ap_lore_builder_0 matches 4 run attribute @s minecraft:generic.luck modifier remove 984b8f20-209d-5880-885d-a5043dfe1f63
execute if score @s sub_lore_builder matches 10.. unless score @s ap_lore_builder_0 matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.luck modifier add 984b8f20-209d-5880-885d-a5043dfe1f63 "clases_lore_builder" 2.0 add
execute if score @s sub_lore_builder matches 10.. unless score @s ap_lore_builder_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_lore_builder_0 4

# BEGIN generated percentage passives
execute if score @s sub_lore_builder matches 1..5 unless score @s apx_be89168bc1ce matches 11500 run execute if score @s apx_be89168bc1ce matches 1.. run attribute @s puffish_attributes:fortune modifier remove c3157537-9d77-52ee-9a0e-7b1020e31516
execute if score @s sub_lore_builder matches 1..5 unless score @s apx_be89168bc1ce matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c3157537-9d77-52ee-9a0e-7b1020e31516 "clases_lore_builder_1" 0.05 multiply_base
execute if score @s sub_lore_builder matches 1..5 unless score @s apx_be89168bc1ce matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_be89168bc1ce 11500
execute if score @s sub_lore_builder matches 6..7 unless score @s apx_be89168bc1ce matches 13000 run execute if score @s apx_be89168bc1ce matches 1.. run attribute @s puffish_attributes:fortune modifier remove c3157537-9d77-52ee-9a0e-7b1020e31516
execute if score @s sub_lore_builder matches 6..7 unless score @s apx_be89168bc1ce matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c3157537-9d77-52ee-9a0e-7b1020e31516 "clases_lore_builder_1" 0.1 multiply_base
execute if score @s sub_lore_builder matches 6..7 unless score @s apx_be89168bc1ce matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_be89168bc1ce 13000
execute if score @s sub_lore_builder matches 8..9 unless score @s apx_be89168bc1ce matches 14500 run execute if score @s apx_be89168bc1ce matches 1.. run attribute @s puffish_attributes:fortune modifier remove c3157537-9d77-52ee-9a0e-7b1020e31516
execute if score @s sub_lore_builder matches 8..9 unless score @s apx_be89168bc1ce matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c3157537-9d77-52ee-9a0e-7b1020e31516 "clases_lore_builder_1" 0.15 multiply_base
execute if score @s sub_lore_builder matches 8..9 unless score @s apx_be89168bc1ce matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_be89168bc1ce 14500
execute if score @s sub_lore_builder matches 10..10 unless score @s apx_be89168bc1ce matches 16000 run execute if score @s apx_be89168bc1ce matches 1.. run attribute @s puffish_attributes:fortune modifier remove c3157537-9d77-52ee-9a0e-7b1020e31516
execute if score @s sub_lore_builder matches 10..10 unless score @s apx_be89168bc1ce matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c3157537-9d77-52ee-9a0e-7b1020e31516 "clases_lore_builder_1" 0.2 multiply_base
execute if score @s sub_lore_builder matches 10..10 unless score @s apx_be89168bc1ce matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_be89168bc1ce 16000
execute unless score @s sub_lore_builder matches 1.. if score @s apx_be89168bc1ce matches 1.. run attribute @s puffish_attributes:fortune modifier remove c3157537-9d77-52ee-9a0e-7b1020e31516
execute unless score @s sub_lore_builder matches 1.. run scoreboard players set @s apx_be89168bc1ce 0
execute if score @s sub_lore_builder matches 8..9 unless score @s apx_49fb81809bc2 matches 11500 run execute if score @s apx_49fb81809bc2 matches 1.. run attribute @s puffish_attributes:experience modifier remove fdc011e7-d00b-51ad-bcab-d2ae4d221899
execute if score @s sub_lore_builder matches 8..9 unless score @s apx_49fb81809bc2 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add fdc011e7-d00b-51ad-bcab-d2ae4d221899 "clases_lore_builder_2" 0.05 multiply_base
execute if score @s sub_lore_builder matches 8..9 unless score @s apx_49fb81809bc2 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_49fb81809bc2 11500
execute if score @s sub_lore_builder matches 10..10 unless score @s apx_49fb81809bc2 matches 12500 run execute if score @s apx_49fb81809bc2 matches 1.. run attribute @s puffish_attributes:experience modifier remove fdc011e7-d00b-51ad-bcab-d2ae4d221899
execute if score @s sub_lore_builder matches 10..10 unless score @s apx_49fb81809bc2 matches 12500 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add fdc011e7-d00b-51ad-bcab-d2ae4d221899 "clases_lore_builder_2" 0.05 multiply_base
execute if score @s sub_lore_builder matches 10..10 unless score @s apx_49fb81809bc2 matches 12500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_49fb81809bc2 12500
execute unless score @s sub_lore_builder matches 8.. if score @s apx_49fb81809bc2 matches 1.. run attribute @s puffish_attributes:experience modifier remove fdc011e7-d00b-51ad-bcab-d2ae4d221899
execute unless score @s sub_lore_builder matches 8.. run scoreboard players set @s apx_49fb81809bc2 0
# END generated percentage passives
