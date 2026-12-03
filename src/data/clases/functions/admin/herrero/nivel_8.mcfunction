tag @s add clases_sync
tag @s add sub_herrero
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 136
puffish_skills skills unlock @s clases:cl_luchador herrero_1
puffish_skills skills unlock @s clases:cl_luchador herrero_2
puffish_skills skills unlock @s clases:cl_luchador herrero_3
puffish_skills skills unlock @s clases:cl_luchador herrero_4
puffish_skills skills unlock @s clases:cl_luchador herrero_5
puffish_skills skills unlock @s clases:cl_luchador herrero_6
puffish_skills skills unlock @s clases:cl_luchador herrero_7
puffish_skills skills unlock @s clases:cl_luchador herrero_8
tag @s remove clases_sync
scoreboard players set @s sub_herrero_luchador 8
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Herrero nivel 8", "color": "aqua"}
