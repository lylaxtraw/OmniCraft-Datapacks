scoreboard players remove @s[scores={cd_encantador_2=1..}] cd_encantador_2 1
scoreboard players remove @s[scores={cd_encantador_3=1..}] cd_encantador_3 1
scoreboard players remove @s[scores={cd_encantador_4=1..}] cd_encantador_4 1
scoreboard players remove @s[scores={cd_encantador_5=1..}] cd_encantador_5 1
scoreboard players remove @s[scores={cd_encantador_7=1..}] cd_encantador_7 1
scoreboard players remove @s[scores={cd_encantador_9=1..}] cd_encantador_9 1
scoreboard players remove @s[scores={cd_encantador_10=1..}] cd_encantador_10 1

# BEGIN generated percentage passives
execute if score @s sub_encantador matches 1..5 unless score @s apx_6bd6a6702130 matches 11500 run execute if score @s apx_6bd6a6702130 matches 1.. run attribute @s puffish_attributes:fortune modifier remove ab62069e-0491-5dc1-9a76-353ec93a6734
execute if score @s sub_encantador matches 1..5 unless score @s apx_6bd6a6702130 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add ab62069e-0491-5dc1-9a76-353ec93a6734 "clases_encantador_0" 0.05 multiply_base
execute if score @s sub_encantador matches 1..5 unless score @s apx_6bd6a6702130 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_6bd6a6702130 11500
execute if score @s sub_encantador matches 6..7 unless score @s apx_6bd6a6702130 matches 13000 run execute if score @s apx_6bd6a6702130 matches 1.. run attribute @s puffish_attributes:fortune modifier remove ab62069e-0491-5dc1-9a76-353ec93a6734
execute if score @s sub_encantador matches 6..7 unless score @s apx_6bd6a6702130 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add ab62069e-0491-5dc1-9a76-353ec93a6734 "clases_encantador_0" 0.1 multiply_base
execute if score @s sub_encantador matches 6..7 unless score @s apx_6bd6a6702130 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_6bd6a6702130 13000
execute if score @s sub_encantador matches 8..9 unless score @s apx_6bd6a6702130 matches 14500 run execute if score @s apx_6bd6a6702130 matches 1.. run attribute @s puffish_attributes:fortune modifier remove ab62069e-0491-5dc1-9a76-353ec93a6734
execute if score @s sub_encantador matches 8..9 unless score @s apx_6bd6a6702130 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add ab62069e-0491-5dc1-9a76-353ec93a6734 "clases_encantador_0" 0.15 multiply_base
execute if score @s sub_encantador matches 8..9 unless score @s apx_6bd6a6702130 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_6bd6a6702130 14500
execute if score @s sub_encantador matches 10..10 unless score @s apx_6bd6a6702130 matches 16000 run execute if score @s apx_6bd6a6702130 matches 1.. run attribute @s puffish_attributes:fortune modifier remove ab62069e-0491-5dc1-9a76-353ec93a6734
execute if score @s sub_encantador matches 10..10 unless score @s apx_6bd6a6702130 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add ab62069e-0491-5dc1-9a76-353ec93a6734 "clases_encantador_0" 0.2 multiply_base
execute if score @s sub_encantador matches 10..10 unless score @s apx_6bd6a6702130 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_6bd6a6702130 16000
execute unless score @s sub_encantador matches 1.. if score @s apx_6bd6a6702130 matches 1.. run attribute @s puffish_attributes:fortune modifier remove ab62069e-0491-5dc1-9a76-353ec93a6734
execute unless score @s sub_encantador matches 1.. run scoreboard players set @s apx_6bd6a6702130 0
execute if score @s sub_encantador matches 8..10 unless score @s apx_244d463bf14b matches 11500 run execute if score @s apx_244d463bf14b matches 1.. run attribute @s puffish_attributes:experience modifier remove b2fb9069-f165-56b2-9b19-8fd12b78bcb7
execute if score @s sub_encantador matches 8..10 unless score @s apx_244d463bf14b matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add b2fb9069-f165-56b2-9b19-8fd12b78bcb7 "clases_encantador_1" 0.05 multiply_base
execute if score @s sub_encantador matches 8..10 unless score @s apx_244d463bf14b matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_244d463bf14b 11500
execute unless score @s sub_encantador matches 8.. if score @s apx_244d463bf14b matches 1.. run attribute @s puffish_attributes:experience modifier remove b2fb9069-f165-56b2-9b19-8fd12b78bcb7
execute unless score @s sub_encantador matches 8.. run scoreboard players set @s apx_244d463bf14b 0
# END generated percentage passives
