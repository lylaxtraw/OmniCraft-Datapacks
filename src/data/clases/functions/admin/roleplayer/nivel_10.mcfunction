tag @s add clases_sync
tag @s add sub_roleplayer
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 444
puffish_skills skills unlock @s clases:cl_roleador roleplayer_1
puffish_skills skills unlock @s clases:cl_roleador roleplayer_2
puffish_skills skills unlock @s clases:cl_roleador roleplayer_3
puffish_skills skills unlock @s clases:cl_roleador roleplayer_4
puffish_skills skills unlock @s clases:cl_roleador roleplayer_5
puffish_skills skills unlock @s clases:cl_roleador roleplayer_6
puffish_skills skills unlock @s clases:cl_roleador roleplayer_7
puffish_skills skills unlock @s clases:cl_roleador roleplayer_8
puffish_skills skills unlock @s clases:cl_roleador roleplayer_9
puffish_skills skills unlock @s clases:cl_roleador roleplayer_10
tag @s remove clases_sync
scoreboard players set @s sub_roleplayer_roleador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Roleplayer nivel 10", "color": "aqua"}
