scoreboard players remove @s[scores={cd_herrero_1=1..}] cd_herrero_1 1
scoreboard players remove @s[scores={cd_herrero_2=1..}] cd_herrero_2 1
scoreboard players remove @s[scores={cd_herrero_5=1..}] cd_herrero_5 1
scoreboard players remove @s[scores={cd_herrero_6=1..}] cd_herrero_6 1
scoreboard players remove @s[scores={cd_herrero_7=1..}] cd_herrero_7 1
scoreboard players remove @s[scores={cd_herrero_9=1..}] cd_herrero_9 1
scoreboard players remove @s[scores={cd_herrero_10=1..}] cd_herrero_10 1

# BEGIN generated percentage passives
execute if score @s sub_herrero matches 3..3 unless score @s apx_308dd58de982 matches 10500 run execute if score @s apx_308dd58de982 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 9acf0151-8962-5477-8562-b4ecd411cd30
execute if score @s sub_herrero matches 3..3 unless score @s apx_308dd58de982 matches 10500 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 9acf0151-8962-5477-8562-b4ecd411cd30 "clases_herrero_0" -0.05 multiply_base
execute if score @s sub_herrero matches 3..3 unless score @s apx_308dd58de982 matches 10500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_308dd58de982 10500
execute if score @s sub_herrero matches 4..7 unless score @s apx_308dd58de982 matches 11000 run execute if score @s apx_308dd58de982 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 9acf0151-8962-5477-8562-b4ecd411cd30
execute if score @s sub_herrero matches 4..7 unless score @s apx_308dd58de982 matches 11000 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 9acf0151-8962-5477-8562-b4ecd411cd30 "clases_herrero_0" -0.1 multiply_base
execute if score @s sub_herrero matches 4..7 unless score @s apx_308dd58de982 matches 11000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_308dd58de982 11000
execute if score @s sub_herrero matches 8..9 unless score @s apx_308dd58de982 matches 11500 run execute if score @s apx_308dd58de982 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 9acf0151-8962-5477-8562-b4ecd411cd30
execute if score @s sub_herrero matches 8..9 unless score @s apx_308dd58de982 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 9acf0151-8962-5477-8562-b4ecd411cd30 "clases_herrero_0" -0.15 multiply_base
execute if score @s sub_herrero matches 8..9 unless score @s apx_308dd58de982 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_308dd58de982 11500
execute if score @s sub_herrero matches 10..10 unless score @s apx_308dd58de982 matches 12000 run execute if score @s apx_308dd58de982 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 9acf0151-8962-5477-8562-b4ecd411cd30
execute if score @s sub_herrero matches 10..10 unless score @s apx_308dd58de982 matches 12000 run execute store success score @s tmp run attribute @s puffish_attributes:repair_cost modifier add 9acf0151-8962-5477-8562-b4ecd411cd30 "clases_herrero_0" -0.2 multiply_base
execute if score @s sub_herrero matches 10..10 unless score @s apx_308dd58de982 matches 12000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_308dd58de982 12000
execute unless score @s sub_herrero matches 3.. if score @s apx_308dd58de982 matches 1.. run attribute @s puffish_attributes:repair_cost modifier remove 9acf0151-8962-5477-8562-b4ecd411cd30
execute unless score @s sub_herrero matches 3.. run scoreboard players set @s apx_308dd58de982 0
# END generated percentage passives
