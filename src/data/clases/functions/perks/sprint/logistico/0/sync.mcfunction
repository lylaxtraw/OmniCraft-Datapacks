scoreboard players set #area_source area_tmp 0
execute if score @s sub_logistico matches 3.. if predicate clases:sprinting run scoreboard players set #area_source area_tmp 1
execute if score @s sub_logistico matches 5.. if predicate clases:sprinting run scoreboard players set #area_source area_tmp 2
execute if score @s sub_logistico matches 7.. if predicate clases:sprinting run scoreboard players set #area_source area_tmp 3
execute if score @s sub_logistico matches 10.. if predicate clases:sprinting run scoreboard players set #area_source area_tmp 4
execute as @s run function clases:perks/sprint/logistico/0/apply
