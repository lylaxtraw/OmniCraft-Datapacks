tag @s add clases_sync
tag @s add sub_naviero
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor naviero_1
puffish_skills skills unlock @s clases:cl_constructor naviero_2
puffish_skills skills unlock @s clases:cl_constructor naviero_3
puffish_skills skills unlock @s clases:cl_constructor naviero_4
puffish_skills skills unlock @s clases:cl_constructor naviero_5
puffish_skills skills unlock @s clases:cl_constructor naviero_6
puffish_skills skills unlock @s clases:cl_constructor naviero_7
puffish_skills skills unlock @s clases:cl_constructor naviero_8
puffish_skills skills unlock @s clases:cl_constructor naviero_9
puffish_skills skills unlock @s clases:cl_constructor naviero_10
tag @s remove clases_sync
scoreboard players set @s sub_naviero_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Naviero nivel 10", "color": "aqua"}
