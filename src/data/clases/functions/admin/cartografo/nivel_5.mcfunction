tag @s add clases_sync
tag @s add sub_cartografo
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 22
puffish_skills skills unlock @s clases:cl_roleador cartografo_1
puffish_skills skills unlock @s clases:cl_roleador cartografo_2
puffish_skills skills unlock @s clases:cl_roleador cartografo_3
puffish_skills skills unlock @s clases:cl_roleador cartografo_4
puffish_skills skills unlock @s clases:cl_roleador cartografo_5
tag @s remove clases_sync
scoreboard players set @s sub_cartografo_roleador 5
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Cartógrafo nivel 5", "color": "aqua"}
