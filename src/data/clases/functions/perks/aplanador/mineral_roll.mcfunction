execute if score @s sub_aplanador matches 2..3 run loot give @s loot clases:perks/aplanador/mineral_2
execute if score @s sub_aplanador matches 4..8 run loot give @s loot clases:perks/aplanador/mineral_4
execute if score @s sub_aplanador matches 9..9 run loot give @s loot clases:perks/aplanador/mineral_9
execute if score @s sub_aplanador matches 10.. run loot give @s loot clases:perks/aplanador/mineral_10
scoreboard players remove @s am_delta 1
execute if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
