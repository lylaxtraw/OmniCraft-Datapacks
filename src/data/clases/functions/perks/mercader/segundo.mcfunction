scoreboard players remove @s[scores={cd_mercader_1=1..}] cd_mercader_1 1
scoreboard players remove @s[scores={cd_mercader_2=1..}] cd_mercader_2 1
scoreboard players remove @s[scores={cd_mercader_5=1..}] cd_mercader_5 1
scoreboard players remove @s[scores={cd_mercader_6=1..}] cd_mercader_6 1
scoreboard players remove @s[scores={cd_mercader_7=1..}] cd_mercader_7 1
scoreboard players remove @s[scores={cd_mercader_9=1..}] cd_mercader_9 1
scoreboard players remove @s[scores={cd_mercader_10=1..}] cd_mercader_10 1

# BEGIN generated percentage passives
execute if score @s sub_mercader matches 3..3 unless score @s apx_fe6775b31bc3 matches 11500 run execute if score @s apx_fe6775b31bc3 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 3315c010-1885-5120-bbeb-4d830a9ef811
execute if score @s sub_mercader matches 3..3 unless score @s apx_fe6775b31bc3 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 3315c010-1885-5120-bbeb-4d830a9ef811 "clases_mercader_0" 0.05 multiply_base
execute if score @s sub_mercader matches 3..3 unless score @s apx_fe6775b31bc3 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_fe6775b31bc3 11500
execute if score @s sub_mercader matches 4..7 unless score @s apx_fe6775b31bc3 matches 13000 run execute if score @s apx_fe6775b31bc3 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 3315c010-1885-5120-bbeb-4d830a9ef811
execute if score @s sub_mercader matches 4..7 unless score @s apx_fe6775b31bc3 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 3315c010-1885-5120-bbeb-4d830a9ef811 "clases_mercader_0" 0.1 multiply_base
execute if score @s sub_mercader matches 4..7 unless score @s apx_fe6775b31bc3 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_fe6775b31bc3 13000
execute if score @s sub_mercader matches 8..9 unless score @s apx_fe6775b31bc3 matches 14500 run execute if score @s apx_fe6775b31bc3 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 3315c010-1885-5120-bbeb-4d830a9ef811
execute if score @s sub_mercader matches 8..9 unless score @s apx_fe6775b31bc3 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 3315c010-1885-5120-bbeb-4d830a9ef811 "clases_mercader_0" 0.15 multiply_base
execute if score @s sub_mercader matches 8..9 unless score @s apx_fe6775b31bc3 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_fe6775b31bc3 14500
execute if score @s sub_mercader matches 10..10 unless score @s apx_fe6775b31bc3 matches 16000 run execute if score @s apx_fe6775b31bc3 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 3315c010-1885-5120-bbeb-4d830a9ef811
execute if score @s sub_mercader matches 10..10 unless score @s apx_fe6775b31bc3 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 3315c010-1885-5120-bbeb-4d830a9ef811 "clases_mercader_0" 0.2 multiply_base
execute if score @s sub_mercader matches 10..10 unless score @s apx_fe6775b31bc3 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_fe6775b31bc3 16000
execute unless score @s sub_mercader matches 3.. if score @s apx_fe6775b31bc3 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 3315c010-1885-5120-bbeb-4d830a9ef811
execute unless score @s sub_mercader matches 3.. run scoreboard players set @s apx_fe6775b31bc3 0
# END generated percentage passives
