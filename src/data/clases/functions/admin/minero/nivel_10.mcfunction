tag @s add clases_sync
tag @s add sub_minero
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor minero_1
puffish_skills skills unlock @s clases:cl_constructor minero_2
puffish_skills skills unlock @s clases:cl_constructor minero_3
puffish_skills skills unlock @s clases:cl_constructor minero_4
puffish_skills skills unlock @s clases:cl_constructor minero_5
puffish_skills skills unlock @s clases:cl_constructor minero_6
puffish_skills skills unlock @s clases:cl_constructor minero_7
puffish_skills skills unlock @s clases:cl_constructor minero_8
puffish_skills skills unlock @s clases:cl_constructor minero_9
puffish_skills skills unlock @s clases:cl_constructor minero_10
tag @s remove clases_sync
scoreboard players set @s sub_minero_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Minero nivel 10", "color": "aqua"}
