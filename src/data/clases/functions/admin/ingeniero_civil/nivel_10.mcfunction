tag @s add clases_sync
tag @s add sub_ingeniero_civil
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_1
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_2
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_3
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_4
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_5
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_6
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_7
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_8
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_9
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_10
tag @s remove clases_sync
scoreboard players set @s sub_ingeniero_civil_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Ingeniero civil nivel 10", "color": "aqua"}
