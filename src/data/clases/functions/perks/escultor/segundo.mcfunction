scoreboard players remove @s[scores={cd_escultor_1=1..}] cd_escultor_1 1
scoreboard players remove @s[scores={cd_escultor_2=1..}] cd_escultor_2 1
scoreboard players remove @s[scores={cd_escultor_4=1..}] cd_escultor_4 1
scoreboard players remove @s[scores={cd_escultor_6=1..}] cd_escultor_6 1
scoreboard players remove @s[scores={cd_escultor_8=1..}] cd_escultor_8 1
scoreboard players remove @s[scores={cd_escultor_9=1..}] cd_escultor_9 1
scoreboard players remove @s[scores={cd_escultor_10=1..}] cd_escultor_10 1

# BEGIN generated percentage passives
execute if score @s sub_escultor matches 3..4 unless score @s apx_f9112b453412 matches 11500 run execute if score @s apx_f9112b453412 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1185dfc9-5da7-5655-b9be-54958a2031e9
execute if score @s sub_escultor matches 3..4 unless score @s apx_f9112b453412 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 1185dfc9-5da7-5655-b9be-54958a2031e9 "clases_escultor_0" 0.05 multiply_base
execute if score @s sub_escultor matches 3..4 unless score @s apx_f9112b453412 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f9112b453412 11500
execute if score @s sub_escultor matches 5..6 unless score @s apx_f9112b453412 matches 13000 run execute if score @s apx_f9112b453412 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1185dfc9-5da7-5655-b9be-54958a2031e9
execute if score @s sub_escultor matches 5..6 unless score @s apx_f9112b453412 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 1185dfc9-5da7-5655-b9be-54958a2031e9 "clases_escultor_0" 0.1 multiply_base
execute if score @s sub_escultor matches 5..6 unless score @s apx_f9112b453412 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f9112b453412 13000
execute if score @s sub_escultor matches 7..9 unless score @s apx_f9112b453412 matches 14500 run execute if score @s apx_f9112b453412 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1185dfc9-5da7-5655-b9be-54958a2031e9
execute if score @s sub_escultor matches 7..9 unless score @s apx_f9112b453412 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 1185dfc9-5da7-5655-b9be-54958a2031e9 "clases_escultor_0" 0.15 multiply_base
execute if score @s sub_escultor matches 7..9 unless score @s apx_f9112b453412 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f9112b453412 14500
execute if score @s sub_escultor matches 10..10 unless score @s apx_f9112b453412 matches 16000 run execute if score @s apx_f9112b453412 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1185dfc9-5da7-5655-b9be-54958a2031e9
execute if score @s sub_escultor matches 10..10 unless score @s apx_f9112b453412 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 1185dfc9-5da7-5655-b9be-54958a2031e9 "clases_escultor_0" 0.2 multiply_base
execute if score @s sub_escultor matches 10..10 unless score @s apx_f9112b453412 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f9112b453412 16000
execute unless score @s sub_escultor matches 3.. if score @s apx_f9112b453412 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 1185dfc9-5da7-5655-b9be-54958a2031e9
execute unless score @s sub_escultor matches 3.. run scoreboard players set @s apx_f9112b453412 0
execute if score @s sub_escultor matches 5..7 unless score @s apx_8e96a02b2bd0 matches 10500 run execute if score @s apx_8e96a02b2bd0 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 457ffce2-e9cf-5fb1-a0f0-e6be7e0f7a83
execute if score @s sub_escultor matches 5..7 unless score @s apx_8e96a02b2bd0 matches 10500 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 457ffce2-e9cf-5fb1-a0f0-e6be7e0f7a83 "clases_escultor_1" -0.05 multiply_base
execute if score @s sub_escultor matches 5..7 unless score @s apx_8e96a02b2bd0 matches 10500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_8e96a02b2bd0 10500
execute if score @s sub_escultor matches 8..9 unless score @s apx_8e96a02b2bd0 matches 10500 run execute if score @s apx_8e96a02b2bd0 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 457ffce2-e9cf-5fb1-a0f0-e6be7e0f7a83
execute if score @s sub_escultor matches 8..9 unless score @s apx_8e96a02b2bd0 matches 10500 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 457ffce2-e9cf-5fb1-a0f0-e6be7e0f7a83 "clases_escultor_1" -0.15 multiply_base
execute if score @s sub_escultor matches 8..9 unless score @s apx_8e96a02b2bd0 matches 10500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_8e96a02b2bd0 10500
execute if score @s sub_escultor matches 10..10 unless score @s apx_8e96a02b2bd0 matches 11000 run execute if score @s apx_8e96a02b2bd0 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 457ffce2-e9cf-5fb1-a0f0-e6be7e0f7a83
execute if score @s sub_escultor matches 10..10 unless score @s apx_8e96a02b2bd0 matches 11000 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 457ffce2-e9cf-5fb1-a0f0-e6be7e0f7a83 "clases_escultor_1" -0.2 multiply_base
execute if score @s sub_escultor matches 10..10 unless score @s apx_8e96a02b2bd0 matches 11000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_8e96a02b2bd0 11000
execute unless score @s sub_escultor matches 5.. if score @s apx_8e96a02b2bd0 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 457ffce2-e9cf-5fb1-a0f0-e6be7e0f7a83
execute unless score @s sub_escultor matches 5.. run scoreboard players set @s apx_8e96a02b2bd0 0
# END generated percentage passives
