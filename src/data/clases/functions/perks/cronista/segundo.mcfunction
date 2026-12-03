scoreboard players remove @s[scores={cd_cronista_2=1..}] cd_cronista_2 1
scoreboard players remove @s[scores={cd_cronista_3=1..}] cd_cronista_3 1
scoreboard players remove @s[scores={cd_cronista_4=1..}] cd_cronista_4 1
scoreboard players remove @s[scores={cd_cronista_6=1..}] cd_cronista_6 1
scoreboard players remove @s[scores={cd_cronista_7=1..}] cd_cronista_7 1
scoreboard players remove @s[scores={cd_cronista_8=1..}] cd_cronista_8 1
scoreboard players remove @s[scores={cd_cronista_10=1..}] cd_cronista_10 1

# BEGIN generated percentage passives
execute if score @s sub_cronista matches 1..4 unless score @s apx_904590b44498 matches 10500 run execute if score @s apx_904590b44498 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 559d2a7a-c788-5232-b1fa-b25cbb38442a
execute if score @s sub_cronista matches 1..4 unless score @s apx_904590b44498 matches 10500 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 559d2a7a-c788-5232-b1fa-b25cbb38442a "clases_cronista_0" -0.05 multiply_base
execute if score @s sub_cronista matches 1..4 unless score @s apx_904590b44498 matches 10500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_904590b44498 10500
execute if score @s sub_cronista matches 5..8 unless score @s apx_904590b44498 matches 11000 run execute if score @s apx_904590b44498 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 559d2a7a-c788-5232-b1fa-b25cbb38442a
execute if score @s sub_cronista matches 5..8 unless score @s apx_904590b44498 matches 11000 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 559d2a7a-c788-5232-b1fa-b25cbb38442a "clases_cronista_0" -0.1 multiply_base
execute if score @s sub_cronista matches 5..8 unless score @s apx_904590b44498 matches 11000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_904590b44498 11000
execute if score @s sub_cronista matches 9..9 unless score @s apx_904590b44498 matches 11500 run execute if score @s apx_904590b44498 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 559d2a7a-c788-5232-b1fa-b25cbb38442a
execute if score @s sub_cronista matches 9..9 unless score @s apx_904590b44498 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 559d2a7a-c788-5232-b1fa-b25cbb38442a "clases_cronista_0" -0.15 multiply_base
execute if score @s sub_cronista matches 9..9 unless score @s apx_904590b44498 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_904590b44498 11500
execute if score @s sub_cronista matches 10..10 unless score @s apx_904590b44498 matches 12000 run execute if score @s apx_904590b44498 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 559d2a7a-c788-5232-b1fa-b25cbb38442a
execute if score @s sub_cronista matches 10..10 unless score @s apx_904590b44498 matches 12000 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 559d2a7a-c788-5232-b1fa-b25cbb38442a "clases_cronista_0" -0.2 multiply_base
execute if score @s sub_cronista matches 10..10 unless score @s apx_904590b44498 matches 12000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_904590b44498 12000
execute unless score @s sub_cronista matches 1.. if score @s apx_904590b44498 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 559d2a7a-c788-5232-b1fa-b25cbb38442a
execute unless score @s sub_cronista matches 1.. run scoreboard players set @s apx_904590b44498 0
# END generated percentage passives
