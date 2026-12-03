tag @s add clases_sync
tag @s add sub_investigador
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 444
puffish_skills skills unlock @s clases:cl_roleador investigador_1
puffish_skills skills unlock @s clases:cl_roleador investigador_2
puffish_skills skills unlock @s clases:cl_roleador investigador_3
puffish_skills skills unlock @s clases:cl_roleador investigador_4
puffish_skills skills unlock @s clases:cl_roleador investigador_5
puffish_skills skills unlock @s clases:cl_roleador investigador_6
puffish_skills skills unlock @s clases:cl_roleador investigador_7
puffish_skills skills unlock @s clases:cl_roleador investigador_8
puffish_skills skills unlock @s clases:cl_roleador investigador_9
puffish_skills skills unlock @s clases:cl_roleador investigador_10
tag @s remove clases_sync
scoreboard players set @s sub_investigador_roleador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Investigador nivel 10", "color": "aqua"}
