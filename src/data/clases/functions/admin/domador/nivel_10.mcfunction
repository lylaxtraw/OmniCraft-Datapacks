tag @s add clases_sync
tag @s add sub_domador
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 444
puffish_skills skills unlock @s clases:cl_luchador domador_1
puffish_skills skills unlock @s clases:cl_luchador domador_2
puffish_skills skills unlock @s clases:cl_luchador domador_3
puffish_skills skills unlock @s clases:cl_luchador domador_4
puffish_skills skills unlock @s clases:cl_luchador domador_5
puffish_skills skills unlock @s clases:cl_luchador domador_6
puffish_skills skills unlock @s clases:cl_luchador domador_7
puffish_skills skills unlock @s clases:cl_luchador domador_8
puffish_skills skills unlock @s clases:cl_luchador domador_9
puffish_skills skills unlock @s clases:cl_luchador domador_10
tag @s remove clases_sync
scoreboard players set @s sub_domador_luchador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Domador de bestias nivel 10", "color": "aqua"}
