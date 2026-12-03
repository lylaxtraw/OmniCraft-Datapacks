tag @s add clases_sync
tag @s add sub_bardo
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 444
puffish_skills skills unlock @s clases:cl_roleador bardo_1
puffish_skills skills unlock @s clases:cl_roleador bardo_2
puffish_skills skills unlock @s clases:cl_roleador bardo_3
puffish_skills skills unlock @s clases:cl_roleador bardo_4
puffish_skills skills unlock @s clases:cl_roleador bardo_5
puffish_skills skills unlock @s clases:cl_roleador bardo_6
puffish_skills skills unlock @s clases:cl_roleador bardo_7
puffish_skills skills unlock @s clases:cl_roleador bardo_8
puffish_skills skills unlock @s clases:cl_roleador bardo_9
puffish_skills skills unlock @s clases:cl_roleador bardo_10
tag @s remove clases_sync
scoreboard players set @s sub_bardo_roleador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Bardo nivel 10", "color": "aqua"}
