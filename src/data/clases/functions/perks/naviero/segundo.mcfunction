scoreboard players remove @s[scores={cd_naviero_2=1..}] cd_naviero_2 1
scoreboard players remove @s[scores={cd_naviero_3=1..}] cd_naviero_3 1
scoreboard players remove @s[scores={cd_naviero_5=1..}] cd_naviero_5 1
scoreboard players remove @s[scores={cd_naviero_6=1..}] cd_naviero_6 1
scoreboard players remove @s[scores={cd_naviero_7=1..}] cd_naviero_7 1
scoreboard players remove @s[scores={cd_naviero_8=1..}] cd_naviero_8 1
scoreboard players remove @s[scores={cd_naviero_10=1..}] cd_naviero_10 1

# BEGIN generated Naviero water passives
execute if score @s sub_naviero matches 1.. run effect give @s minecraft:water_breathing 3 0 true
execute if score @s sub_naviero matches 4.. if predicate clases:underwater run effect give @s minecraft:haste 3 0 true
# END generated Naviero water passives

# BEGIN generated percentage passives
execute if score @s sub_naviero matches 9..9 unless score @s apx_b442abc02c8b matches 12500 run execute if score @s apx_b442abc02c8b matches 1.. run attribute @s forge:swim_speed modifier remove f4fda450-589b-5c01-8b30-5c2214a20b04
execute if score @s sub_naviero matches 9..9 unless score @s apx_b442abc02c8b matches 12500 run execute store success score @s tmp run attribute @s forge:swim_speed modifier add f4fda450-589b-5c01-8b30-5c2214a20b04 "clases_naviero_0" 0.15 multiply_base
execute if score @s sub_naviero matches 9..9 unless score @s apx_b442abc02c8b matches 12500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_b442abc02c8b 12500
execute if score @s sub_naviero matches 10..10 unless score @s apx_b442abc02c8b matches 14000 run execute if score @s apx_b442abc02c8b matches 1.. run attribute @s forge:swim_speed modifier remove f4fda450-589b-5c01-8b30-5c2214a20b04
execute if score @s sub_naviero matches 10..10 unless score @s apx_b442abc02c8b matches 14000 run execute store success score @s tmp run attribute @s forge:swim_speed modifier add f4fda450-589b-5c01-8b30-5c2214a20b04 "clases_naviero_0" 0.2 multiply_base
execute if score @s sub_naviero matches 10..10 unless score @s apx_b442abc02c8b matches 14000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_b442abc02c8b 14000
execute unless score @s sub_naviero matches 9.. if score @s apx_b442abc02c8b matches 1.. run attribute @s forge:swim_speed modifier remove f4fda450-589b-5c01-8b30-5c2214a20b04
execute unless score @s sub_naviero matches 9.. run scoreboard players set @s apx_b442abc02c8b 0
# END generated percentage passives
