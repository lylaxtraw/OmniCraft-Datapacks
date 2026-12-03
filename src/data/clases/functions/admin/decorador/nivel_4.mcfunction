tag @s add clases_sync
tag @s add sub_decorador
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 12
puffish_skills skills unlock @s clases:cl_constructor decorador_1
puffish_skills skills unlock @s clases:cl_constructor decorador_2
puffish_skills skills unlock @s clases:cl_constructor decorador_3
puffish_skills skills unlock @s clases:cl_constructor decorador_4
tag @s remove clases_sync
scoreboard players set @s sub_decorador_constructor 4
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Decorador nivel 4", "color": "aqua"}
