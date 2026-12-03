tag @s add clases_sync
tag @s add sub_escultor
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor escultor_1
puffish_skills skills unlock @s clases:cl_constructor escultor_2
puffish_skills skills unlock @s clases:cl_constructor escultor_3
puffish_skills skills unlock @s clases:cl_constructor escultor_4
puffish_skills skills unlock @s clases:cl_constructor escultor_5
puffish_skills skills unlock @s clases:cl_constructor escultor_6
puffish_skills skills unlock @s clases:cl_constructor escultor_7
puffish_skills skills unlock @s clases:cl_constructor escultor_8
puffish_skills skills unlock @s clases:cl_constructor escultor_9
puffish_skills skills unlock @s clases:cl_constructor escultor_10
tag @s remove clases_sync
scoreboard players set @s sub_escultor_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Escultor nivel 10", "color": "aqua"}
