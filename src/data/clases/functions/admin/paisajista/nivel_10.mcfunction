tag @s add clases_sync
tag @s add sub_paisajista
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor paisajista_1
puffish_skills skills unlock @s clases:cl_constructor paisajista_2
puffish_skills skills unlock @s clases:cl_constructor paisajista_3
puffish_skills skills unlock @s clases:cl_constructor paisajista_4
puffish_skills skills unlock @s clases:cl_constructor paisajista_5
puffish_skills skills unlock @s clases:cl_constructor paisajista_6
puffish_skills skills unlock @s clases:cl_constructor paisajista_7
puffish_skills skills unlock @s clases:cl_constructor paisajista_8
puffish_skills skills unlock @s clases:cl_constructor paisajista_9
puffish_skills skills unlock @s clases:cl_constructor paisajista_10
tag @s remove clases_sync
scoreboard players set @s sub_paisajista_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Paisajista nivel 10", "color": "aqua"}
