scoreboard players set #area_source area_tmp 0
execute if score @s sub_bardo matches 1.. run scoreboard players set #area_source area_tmp 1
execute if score @s sub_bardo matches 5.. run scoreboard players set #area_source area_tmp 2
execute if score @s sub_bardo matches 9.. run scoreboard players set #area_source area_tmp 3
execute if score @s sub_bardo matches 10.. run scoreboard players set #area_source area_tmp 4
execute as @a[distance=..16] run function clases:perks/area/bardo/0/apply
execute as @a[distance=17..] run function clases:perks/area/bardo/0/clear
