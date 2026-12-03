tag @s add clases_sync
tag @s add sub_ingeniero_civil
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 6
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_1
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_2
puffish_skills skills unlock @s clases:cl_constructor ingeniero_civil_3
tag @s remove clases_sync
scoreboard players set @s sub_ingeniero_civil_constructor 3
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Ingeniero civil nivel 3", "color": "aqua"}
