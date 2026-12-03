execute unless score #area_source area_tmp matches 1.. run function clases:perks/sprint/logistico/0/clear
execute if score #area_source area_tmp matches 1 unless score @s as_logistico_0 matches 1 run function clases:perks/sprint/logistico/0/set_1
execute if score #area_source area_tmp matches 2 unless score @s as_logistico_0 matches 2 run function clases:perks/sprint/logistico/0/set_2
execute if score #area_source area_tmp matches 3 unless score @s as_logistico_0 matches 3 run function clases:perks/sprint/logistico/0/set_3
execute if score #area_source area_tmp matches 4 unless score @s as_logistico_0 matches 4 run function clases:perks/sprint/logistico/0/set_4
