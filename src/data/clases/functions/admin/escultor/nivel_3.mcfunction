tag @s add clases_sync
tag @s add sub_escultor
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 6
puffish_skills skills unlock @s clases:cl_constructor escultor_1
puffish_skills skills unlock @s clases:cl_constructor escultor_2
puffish_skills skills unlock @s clases:cl_constructor escultor_3
tag @s remove clases_sync
scoreboard players set @s sub_escultor_constructor 3
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Escultor nivel 3", "color": "aqua"}
