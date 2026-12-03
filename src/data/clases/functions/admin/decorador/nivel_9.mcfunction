tag @s add clases_sync
tag @s add sub_decorador
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 246
puffish_skills skills unlock @s clases:cl_constructor decorador_1
puffish_skills skills unlock @s clases:cl_constructor decorador_2
puffish_skills skills unlock @s clases:cl_constructor decorador_3
puffish_skills skills unlock @s clases:cl_constructor decorador_4
puffish_skills skills unlock @s clases:cl_constructor decorador_5
puffish_skills skills unlock @s clases:cl_constructor decorador_6
puffish_skills skills unlock @s clases:cl_constructor decorador_7
puffish_skills skills unlock @s clases:cl_constructor decorador_8
puffish_skills skills unlock @s clases:cl_constructor decorador_9
tag @s remove clases_sync
scoreboard players set @s sub_decorador_constructor 9
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Decorador nivel 9", "color": "aqua"}
