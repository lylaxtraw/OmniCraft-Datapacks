tag @s add clases_sync
tag @s add sub_mercader
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 444
puffish_skills skills unlock @s clases:cl_roleador mercader_1
puffish_skills skills unlock @s clases:cl_roleador mercader_2
puffish_skills skills unlock @s clases:cl_roleador mercader_3
puffish_skills skills unlock @s clases:cl_roleador mercader_4
puffish_skills skills unlock @s clases:cl_roleador mercader_5
puffish_skills skills unlock @s clases:cl_roleador mercader_6
puffish_skills skills unlock @s clases:cl_roleador mercader_7
puffish_skills skills unlock @s clases:cl_roleador mercader_8
puffish_skills skills unlock @s clases:cl_roleador mercader_9
puffish_skills skills unlock @s clases:cl_roleador mercader_10
tag @s remove clases_sync
scoreboard players set @s sub_mercader_roleador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Mercader nivel 10", "color": "aqua"}
