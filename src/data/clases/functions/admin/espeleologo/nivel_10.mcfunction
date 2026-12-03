tag @s add clases_sync
tag @s add sub_espeleologo
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor espeleologo_1
puffish_skills skills unlock @s clases:cl_constructor espeleologo_2
puffish_skills skills unlock @s clases:cl_constructor espeleologo_3
puffish_skills skills unlock @s clases:cl_constructor espeleologo_4
puffish_skills skills unlock @s clases:cl_constructor espeleologo_5
puffish_skills skills unlock @s clases:cl_constructor espeleologo_6
puffish_skills skills unlock @s clases:cl_constructor espeleologo_7
puffish_skills skills unlock @s clases:cl_constructor espeleologo_8
puffish_skills skills unlock @s clases:cl_constructor espeleologo_9
puffish_skills skills unlock @s clases:cl_constructor espeleologo_10
tag @s remove clases_sync
scoreboard players set @s sub_espeleologo_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Espeleólogo nivel 10", "color": "aqua"}
