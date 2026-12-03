scoreboard players set #area_source area_tmp 0
execute if score @s sub_bardo matches 9.. run scoreboard players set #area_source area_tmp 1
execute as @a[distance=..16] run function clases:perks/area/bardo/1/apply
execute as @a[distance=17..] run function clases:perks/area/bardo/1/clear
