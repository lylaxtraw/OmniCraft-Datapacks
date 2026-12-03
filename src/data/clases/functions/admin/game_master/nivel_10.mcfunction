tag @s add clases_sync
tag @s add sub_game_master
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 444
puffish_skills skills unlock @s clases:cl_roleador game_master_1
puffish_skills skills unlock @s clases:cl_roleador game_master_2
puffish_skills skills unlock @s clases:cl_roleador game_master_3
puffish_skills skills unlock @s clases:cl_roleador game_master_4
puffish_skills skills unlock @s clases:cl_roleador game_master_5
puffish_skills skills unlock @s clases:cl_roleador game_master_6
puffish_skills skills unlock @s clases:cl_roleador game_master_7
puffish_skills skills unlock @s clases:cl_roleador game_master_8
puffish_skills skills unlock @s clases:cl_roleador game_master_9
puffish_skills skills unlock @s clases:cl_roleador game_master_10
tag @s remove clases_sync
scoreboard players set @s sub_game_master_roleador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Game master nivel 10", "color": "aqua"}
