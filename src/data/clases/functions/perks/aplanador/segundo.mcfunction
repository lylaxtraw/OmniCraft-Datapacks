execute unless score @s sub_aplanador matches 5.. run attribute @s puffish_attributes:mining_speed modifier remove e91d92e7-5cc8-5cc8-a8d2-a629ef5198c2
scoreboard players remove @s[scores={cd_aplanador_1=1..}] cd_aplanador_1 1
scoreboard players remove @s[scores={cd_aplanador_3=1..}] cd_aplanador_3 1
scoreboard players remove @s[scores={cd_aplanador_6=1..}] cd_aplanador_6 1
scoreboard players remove @s[scores={cd_aplanador_8=1..}] cd_aplanador_8 1
scoreboard players remove @s[scores={cd_aplanador_10=1..}] cd_aplanador_10 1

# BEGIN generated Aplanador mining speed
execute if score @s sub_aplanador matches 5..6 unless score @s ap_aplanador_0 matches 1 if score @s ap_aplanador_0 matches 1.. run attribute @s puffish_attributes:mining_speed modifier remove e91d92e7-5cc8-5cc8-a8d2-a629ef5198c2
execute if score @s sub_aplanador matches 5..6 unless score @s ap_aplanador_0 matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:mining_speed modifier add e91d92e7-5cc8-5cc8-a8d2-a629ef5198c2 "clases_aplanador" 0.05 multiply_base
execute if score @s sub_aplanador matches 5..6 unless score @s ap_aplanador_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_aplanador_0 1
execute if score @s sub_aplanador matches 7..9 unless score @s ap_aplanador_0 matches 2 if score @s ap_aplanador_0 matches 1.. run attribute @s puffish_attributes:mining_speed modifier remove e91d92e7-5cc8-5cc8-a8d2-a629ef5198c2
execute if score @s sub_aplanador matches 7..9 unless score @s ap_aplanador_0 matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:mining_speed modifier add e91d92e7-5cc8-5cc8-a8d2-a629ef5198c2 "clases_aplanador" 0.1 multiply_base
execute if score @s sub_aplanador matches 7..9 unless score @s ap_aplanador_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_aplanador_0 2
execute if score @s sub_aplanador matches 10.. unless score @s ap_aplanador_0 matches 4 if score @s ap_aplanador_0 matches 1.. run attribute @s puffish_attributes:mining_speed modifier remove e91d92e7-5cc8-5cc8-a8d2-a629ef5198c2
execute if score @s sub_aplanador matches 10.. unless score @s ap_aplanador_0 matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:mining_speed modifier add e91d92e7-5cc8-5cc8-a8d2-a629ef5198c2 "clases_aplanador" 0.2 multiply_base
execute if score @s sub_aplanador matches 10.. unless score @s ap_aplanador_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_aplanador_0 4
execute unless score @s sub_aplanador matches 5.. if score @s ap_aplanador_0 matches 1.. run attribute @s puffish_attributes:mining_speed modifier remove e91d92e7-5cc8-5cc8-a8d2-a629ef5198c2
execute unless score @s sub_aplanador matches 5.. run scoreboard players set @s ap_aplanador_0 0
# END generated Aplanador mining speed
