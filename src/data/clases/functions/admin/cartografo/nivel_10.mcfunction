tag @s add clases_sync
tag @s add sub_cartografo
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 444
puffish_skills skills unlock @s clases:cl_roleador cartografo_1
puffish_skills skills unlock @s clases:cl_roleador cartografo_2
puffish_skills skills unlock @s clases:cl_roleador cartografo_3
puffish_skills skills unlock @s clases:cl_roleador cartografo_4
puffish_skills skills unlock @s clases:cl_roleador cartografo_5
puffish_skills skills unlock @s clases:cl_roleador cartografo_6
puffish_skills skills unlock @s clases:cl_roleador cartografo_7
puffish_skills skills unlock @s clases:cl_roleador cartografo_8
puffish_skills skills unlock @s clases:cl_roleador cartografo_9
puffish_skills skills unlock @s clases:cl_roleador cartografo_10
tag @s remove clases_sync
scoreboard players set @s sub_cartografo_roleador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Cartógrafo nivel 10", "color": "aqua"}
