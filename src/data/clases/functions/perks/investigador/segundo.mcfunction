scoreboard players remove @s[scores={cd_investigador_1=1..}] cd_investigador_1 1
scoreboard players remove @s[scores={cd_investigador_2=1..}] cd_investigador_2 1
scoreboard players remove @s[scores={cd_investigador_4=1..}] cd_investigador_4 1
scoreboard players remove @s[scores={cd_investigador_6=1..}] cd_investigador_6 1
scoreboard players remove @s[scores={cd_investigador_8=1..}] cd_investigador_8 1
scoreboard players remove @s[scores={cd_investigador_9=1..}] cd_investigador_9 1
scoreboard players remove @s[scores={cd_investigador_10=1..}] cd_investigador_10 1

# BEGIN generated percentage passives
execute if score @s sub_investigador matches 3..4 unless score @s apx_957a88535903 matches 11500 run execute if score @s apx_957a88535903 matches 1.. run attribute @s puffish_attributes:resistance modifier remove da50a473-092d-5b88-b131-85191d93574c
execute if score @s sub_investigador matches 3..4 unless score @s apx_957a88535903 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:resistance modifier add da50a473-092d-5b88-b131-85191d93574c "clases_investigador_0" 0.05 multiply_base
execute if score @s sub_investigador matches 3..4 unless score @s apx_957a88535903 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_957a88535903 11500
execute if score @s sub_investigador matches 5..6 unless score @s apx_957a88535903 matches 13000 run execute if score @s apx_957a88535903 matches 1.. run attribute @s puffish_attributes:resistance modifier remove da50a473-092d-5b88-b131-85191d93574c
execute if score @s sub_investigador matches 5..6 unless score @s apx_957a88535903 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:resistance modifier add da50a473-092d-5b88-b131-85191d93574c "clases_investigador_0" 0.1 multiply_base
execute if score @s sub_investigador matches 5..6 unless score @s apx_957a88535903 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_957a88535903 13000
execute if score @s sub_investigador matches 7..9 unless score @s apx_957a88535903 matches 14500 run execute if score @s apx_957a88535903 matches 1.. run attribute @s puffish_attributes:resistance modifier remove da50a473-092d-5b88-b131-85191d93574c
execute if score @s sub_investigador matches 7..9 unless score @s apx_957a88535903 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:resistance modifier add da50a473-092d-5b88-b131-85191d93574c "clases_investigador_0" 0.15 multiply_base
execute if score @s sub_investigador matches 7..9 unless score @s apx_957a88535903 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_957a88535903 14500
execute if score @s sub_investigador matches 10..10 unless score @s apx_957a88535903 matches 16000 run execute if score @s apx_957a88535903 matches 1.. run attribute @s puffish_attributes:resistance modifier remove da50a473-092d-5b88-b131-85191d93574c
execute if score @s sub_investigador matches 10..10 unless score @s apx_957a88535903 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:resistance modifier add da50a473-092d-5b88-b131-85191d93574c "clases_investigador_0" 0.2 multiply_base
execute if score @s sub_investigador matches 10..10 unless score @s apx_957a88535903 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_957a88535903 16000
execute unless score @s sub_investigador matches 3.. if score @s apx_957a88535903 matches 1.. run attribute @s puffish_attributes:resistance modifier remove da50a473-092d-5b88-b131-85191d93574c
execute unless score @s sub_investigador matches 3.. run scoreboard players set @s apx_957a88535903 0
# END generated percentage passives
