scoreboard players set #top_timer hcfg 0
scoreboard players add #slot top_slot 1
execute if score #slot top_slot matches 7.. run scoreboard players set #slot top_slot 0
execute if score #slot top_slot matches 0 run scoreboard objectives setdisplay sidebar nivel_general
execute if score #slot top_slot matches 1 run scoreboard objectives setdisplay sidebar cl_constructor
execute if score #slot top_slot matches 2 run scoreboard objectives setdisplay sidebar cl_luchador
execute if score #slot top_slot matches 3 run scoreboard objectives setdisplay sidebar cl_roleador
execute if score #slot top_slot matches 4 run scoreboard objectives setdisplay sidebar cl_tecnico
execute if score #slot top_slot matches 5 run scoreboard objectives setdisplay sidebar cl_casual
execute if score #slot top_slot matches 6 run scoreboard objectives setdisplay sidebar cl_terreneitor
