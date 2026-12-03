scoreboard players remove @s[scores={cd_roleplayer_1=1..}] cd_roleplayer_1 1
scoreboard players remove @s[scores={cd_roleplayer_3=1..}] cd_roleplayer_3 1
scoreboard players remove @s[scores={cd_roleplayer_4=1..}] cd_roleplayer_4 1
scoreboard players remove @s[scores={cd_roleplayer_5=1..}] cd_roleplayer_5 1
scoreboard players remove @s[scores={cd_roleplayer_8=1..}] cd_roleplayer_8 1
scoreboard players remove @s[scores={cd_roleplayer_9=1..}] cd_roleplayer_9 1
scoreboard players remove @s[scores={cd_roleplayer_10=1..}] cd_roleplayer_10 1

# BEGIN generated percentage passives
execute if score @s sub_roleplayer matches 2..5 unless score @s apx_60f1de92f15e matches 11500 run execute if score @s apx_60f1de92f15e matches 1.. run attribute @s puffish_attributes:resistance modifier remove 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f
execute if score @s sub_roleplayer matches 2..5 unless score @s apx_60f1de92f15e matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:resistance modifier add 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f "clases_roleplayer_0" 0.05 multiply_base
execute if score @s sub_roleplayer matches 2..5 unless score @s apx_60f1de92f15e matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_60f1de92f15e 11500
execute if score @s sub_roleplayer matches 6..6 unless score @s apx_60f1de92f15e matches 13000 run execute if score @s apx_60f1de92f15e matches 1.. run attribute @s puffish_attributes:resistance modifier remove 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f
execute if score @s sub_roleplayer matches 6..6 unless score @s apx_60f1de92f15e matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:resistance modifier add 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f "clases_roleplayer_0" 0.1 multiply_base
execute if score @s sub_roleplayer matches 6..6 unless score @s apx_60f1de92f15e matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_60f1de92f15e 13000
execute if score @s sub_roleplayer matches 7..9 unless score @s apx_60f1de92f15e matches 14500 run execute if score @s apx_60f1de92f15e matches 1.. run attribute @s puffish_attributes:resistance modifier remove 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f
execute if score @s sub_roleplayer matches 7..9 unless score @s apx_60f1de92f15e matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:resistance modifier add 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f "clases_roleplayer_0" 0.15 multiply_base
execute if score @s sub_roleplayer matches 7..9 unless score @s apx_60f1de92f15e matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_60f1de92f15e 14500
execute if score @s sub_roleplayer matches 10..10 unless score @s apx_60f1de92f15e matches 16000 run execute if score @s apx_60f1de92f15e matches 1.. run attribute @s puffish_attributes:resistance modifier remove 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f
execute if score @s sub_roleplayer matches 10..10 unless score @s apx_60f1de92f15e matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:resistance modifier add 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f "clases_roleplayer_0" 0.2 multiply_base
execute if score @s sub_roleplayer matches 10..10 unless score @s apx_60f1de92f15e matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_60f1de92f15e 16000
execute unless score @s sub_roleplayer matches 2.. if score @s apx_60f1de92f15e matches 1.. run attribute @s puffish_attributes:resistance modifier remove 9f3abae7-d6ee-57fc-80f3-4053d4d7ed6f
execute unless score @s sub_roleplayer matches 2.. run scoreboard players set @s apx_60f1de92f15e 0
# END generated percentage passives
