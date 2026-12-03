tag @s add clases_sync
tag @s add sub_builder
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 444
puffish_skills skills unlock @s clases:cl_constructor builder_1
puffish_skills skills unlock @s clases:cl_constructor builder_2
puffish_skills skills unlock @s clases:cl_constructor builder_3
puffish_skills skills unlock @s clases:cl_constructor builder_4
puffish_skills skills unlock @s clases:cl_constructor builder_5
puffish_skills skills unlock @s clases:cl_constructor builder_6
puffish_skills skills unlock @s clases:cl_constructor builder_7
puffish_skills skills unlock @s clases:cl_constructor builder_8
puffish_skills skills unlock @s clases:cl_constructor builder_9
puffish_skills skills unlock @s clases:cl_constructor builder_10
tag @s remove clases_sync
scoreboard players set @s sub_builder_constructor 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Builder nivel 10", "color": "aqua"}
