tag @s add clases_sync
tag @s add sub_asesino
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 444
puffish_skills skills unlock @s clases:cl_luchador asesino_1
puffish_skills skills unlock @s clases:cl_luchador asesino_2
puffish_skills skills unlock @s clases:cl_luchador asesino_3
puffish_skills skills unlock @s clases:cl_luchador asesino_4
puffish_skills skills unlock @s clases:cl_luchador asesino_5
puffish_skills skills unlock @s clases:cl_luchador asesino_6
puffish_skills skills unlock @s clases:cl_luchador asesino_7
puffish_skills skills unlock @s clases:cl_luchador asesino_8
puffish_skills skills unlock @s clases:cl_luchador asesino_9
puffish_skills skills unlock @s clases:cl_luchador asesino_10
tag @s remove clases_sync
scoreboard players set @s sub_asesino_luchador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Asesino nivel 10", "color": "aqua"}
