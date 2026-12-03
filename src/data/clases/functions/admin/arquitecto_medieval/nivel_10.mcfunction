tag @s add clases_sync
tag @s add sub_arquitecto_medieval
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_1
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_2
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_3
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_4
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_5
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_6
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_7
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_8
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_9
puffish_skills skills unlock @s clases:cl_constructor arquitecto_medieval_10
tag @s remove clases_sync
scoreboard players set @s sub_arquitecto_medieval_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Arquitecto medieval nivel 10", "color": "aqua"}
