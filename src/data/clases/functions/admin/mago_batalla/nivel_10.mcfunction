tag @s add clases_sync
tag @s add sub_mago_batalla
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 444
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_1
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_2
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_3
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_4
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_5
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_6
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_7
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_8
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_9
puffish_skills skills unlock @s clases:cl_luchador mago_batalla_10
tag @s remove clases_sync
scoreboard players set @s sub_mago_batalla_luchador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Mago de batalla nivel 10", "color": "aqua"}
