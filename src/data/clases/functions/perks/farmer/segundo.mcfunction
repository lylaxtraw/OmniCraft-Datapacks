scoreboard players remove @s[scores={cd_farmer_1=1..}] cd_farmer_1 1
scoreboard players remove @s[scores={cd_farmer_3=1..}] cd_farmer_3 1
scoreboard players remove @s[scores={cd_farmer_4=1..}] cd_farmer_4 1
scoreboard players remove @s[scores={cd_farmer_5=1..}] cd_farmer_5 1
scoreboard players remove @s[scores={cd_farmer_8=1..}] cd_farmer_8 1
scoreboard players remove @s[scores={cd_farmer_9=1..}] cd_farmer_9 1
scoreboard players remove @s[scores={cd_farmer_10=1..}] cd_farmer_10 1

# BEGIN generated percentage passives
execute if score @s sub_farmer matches 2..5 unless score @s apx_327e043654d2 matches 11500 run execute if score @s apx_327e043654d2 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1b54bdd6-faf7-5bec-83bc-50104692c2a3
execute if score @s sub_farmer matches 2..5 unless score @s apx_327e043654d2 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 1b54bdd6-faf7-5bec-83bc-50104692c2a3 "clases_farmer_0" 0.05 multiply_base
execute if score @s sub_farmer matches 2..5 unless score @s apx_327e043654d2 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_327e043654d2 11500
execute if score @s sub_farmer matches 6..6 unless score @s apx_327e043654d2 matches 13000 run execute if score @s apx_327e043654d2 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1b54bdd6-faf7-5bec-83bc-50104692c2a3
execute if score @s sub_farmer matches 6..6 unless score @s apx_327e043654d2 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 1b54bdd6-faf7-5bec-83bc-50104692c2a3 "clases_farmer_0" 0.1 multiply_base
execute if score @s sub_farmer matches 6..6 unless score @s apx_327e043654d2 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_327e043654d2 13000
execute if score @s sub_farmer matches 7..9 unless score @s apx_327e043654d2 matches 14500 run execute if score @s apx_327e043654d2 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1b54bdd6-faf7-5bec-83bc-50104692c2a3
execute if score @s sub_farmer matches 7..9 unless score @s apx_327e043654d2 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 1b54bdd6-faf7-5bec-83bc-50104692c2a3 "clases_farmer_0" 0.15 multiply_base
execute if score @s sub_farmer matches 7..9 unless score @s apx_327e043654d2 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_327e043654d2 14500
execute if score @s sub_farmer matches 10..10 unless score @s apx_327e043654d2 matches 16000 run execute if score @s apx_327e043654d2 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1b54bdd6-faf7-5bec-83bc-50104692c2a3
execute if score @s sub_farmer matches 10..10 unless score @s apx_327e043654d2 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 1b54bdd6-faf7-5bec-83bc-50104692c2a3 "clases_farmer_0" 0.2 multiply_base
execute if score @s sub_farmer matches 10..10 unless score @s apx_327e043654d2 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_327e043654d2 16000
execute unless score @s sub_farmer matches 2.. if score @s apx_327e043654d2 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1b54bdd6-faf7-5bec-83bc-50104692c2a3
execute unless score @s sub_farmer matches 2.. run scoreboard players set @s apx_327e043654d2 0
execute if score @s sub_farmer matches 7..10 unless score @s apx_1892d33ee3c7 matches 11500 run execute if score @s apx_1892d33ee3c7 matches 1.. run attribute @s puffish_attributes:experience modifier remove d1bd3119-d837-573a-a1d8-a416d090b0af
execute if score @s sub_farmer matches 7..10 unless score @s apx_1892d33ee3c7 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add d1bd3119-d837-573a-a1d8-a416d090b0af "clases_farmer_1" 0.05 multiply_base
execute if score @s sub_farmer matches 7..10 unless score @s apx_1892d33ee3c7 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_1892d33ee3c7 11500
execute unless score @s sub_farmer matches 7.. if score @s apx_1892d33ee3c7 matches 1.. run attribute @s puffish_attributes:experience modifier remove d1bd3119-d837-573a-a1d8-a416d090b0af
execute unless score @s sub_farmer matches 7.. run scoreboard players set @s apx_1892d33ee3c7 0
# END generated percentage passives
