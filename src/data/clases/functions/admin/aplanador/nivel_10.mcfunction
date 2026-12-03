tag @s add clases_sync
tag @s add sub_aplanador
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor aplanador_1
puffish_skills skills unlock @s clases:cl_constructor aplanador_2
puffish_skills skills unlock @s clases:cl_constructor aplanador_3
puffish_skills skills unlock @s clases:cl_constructor aplanador_4
puffish_skills skills unlock @s clases:cl_constructor aplanador_5
puffish_skills skills unlock @s clases:cl_constructor aplanador_6
puffish_skills skills unlock @s clases:cl_constructor aplanador_7
puffish_skills skills unlock @s clases:cl_constructor aplanador_8
puffish_skills skills unlock @s clases:cl_constructor aplanador_9
puffish_skills skills unlock @s clases:cl_constructor aplanador_10
tag @s remove clases_sync
scoreboard players set @s sub_aplanador_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Aplanador nivel 10", "color": "aqua"}
