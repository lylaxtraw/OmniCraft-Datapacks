scoreboard players remove @s[scores={cd_decorador_1=1..}] cd_decorador_1 1
scoreboard players remove @s[scores={cd_decorador_2=1..}] cd_decorador_2 1
scoreboard players remove @s[scores={cd_decorador_5=1..}] cd_decorador_5 1
scoreboard players remove @s[scores={cd_decorador_6=1..}] cd_decorador_6 1
scoreboard players remove @s[scores={cd_decorador_7=1..}] cd_decorador_7 1
scoreboard players remove @s[scores={cd_decorador_8=1..}] cd_decorador_8 1
scoreboard players remove @s[scores={cd_decorador_10=1..}] cd_decorador_10 1

# BEGIN generated percentage passives
execute if score @s sub_decorador matches 3..3 unless score @s apx_94621c5b2914 matches 11500 run execute if score @s apx_94621c5b2914 matches 1.. run attribute @s puffish_attributes:fortune modifier remove c399343d-7878-5b0f-b8a2-a10ad65d2bb3
execute if score @s sub_decorador matches 3..3 unless score @s apx_94621c5b2914 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c399343d-7878-5b0f-b8a2-a10ad65d2bb3 "clases_decorador_0" 0.05 multiply_base
execute if score @s sub_decorador matches 3..3 unless score @s apx_94621c5b2914 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_94621c5b2914 11500
execute if score @s sub_decorador matches 4..8 unless score @s apx_94621c5b2914 matches 13000 run execute if score @s apx_94621c5b2914 matches 1.. run attribute @s puffish_attributes:fortune modifier remove c399343d-7878-5b0f-b8a2-a10ad65d2bb3
execute if score @s sub_decorador matches 4..8 unless score @s apx_94621c5b2914 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c399343d-7878-5b0f-b8a2-a10ad65d2bb3 "clases_decorador_0" 0.1 multiply_base
execute if score @s sub_decorador matches 4..8 unless score @s apx_94621c5b2914 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_94621c5b2914 13000
execute if score @s sub_decorador matches 9..9 unless score @s apx_94621c5b2914 matches 14500 run execute if score @s apx_94621c5b2914 matches 1.. run attribute @s puffish_attributes:fortune modifier remove c399343d-7878-5b0f-b8a2-a10ad65d2bb3
execute if score @s sub_decorador matches 9..9 unless score @s apx_94621c5b2914 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c399343d-7878-5b0f-b8a2-a10ad65d2bb3 "clases_decorador_0" 0.15 multiply_base
execute if score @s sub_decorador matches 9..9 unless score @s apx_94621c5b2914 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_94621c5b2914 14500
execute if score @s sub_decorador matches 10..10 unless score @s apx_94621c5b2914 matches 16000 run execute if score @s apx_94621c5b2914 matches 1.. run attribute @s puffish_attributes:fortune modifier remove c399343d-7878-5b0f-b8a2-a10ad65d2bb3
execute if score @s sub_decorador matches 10..10 unless score @s apx_94621c5b2914 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c399343d-7878-5b0f-b8a2-a10ad65d2bb3 "clases_decorador_0" 0.2 multiply_base
execute if score @s sub_decorador matches 10..10 unless score @s apx_94621c5b2914 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_94621c5b2914 16000
execute unless score @s sub_decorador matches 3.. if score @s apx_94621c5b2914 matches 1.. run attribute @s puffish_attributes:fortune modifier remove c399343d-7878-5b0f-b8a2-a10ad65d2bb3
execute unless score @s sub_decorador matches 3.. run scoreboard players set @s apx_94621c5b2914 0
# END generated percentage passives
