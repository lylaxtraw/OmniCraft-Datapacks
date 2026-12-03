tag @s add clases_sync
tag @s add sub_espeleologo
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 12
puffish_skills skills unlock @s clases:cl_constructor espeleologo_1
puffish_skills skills unlock @s clases:cl_constructor espeleologo_2
puffish_skills skills unlock @s clases:cl_constructor espeleologo_3
puffish_skills skills unlock @s clases:cl_constructor espeleologo_4
tag @s remove clases_sync
scoreboard players set @s sub_espeleologo_constructor 4
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Espeleólogo nivel 4", "color": "aqua"}
