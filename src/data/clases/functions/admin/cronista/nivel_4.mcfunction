tag @s add clases_sync
tag @s add sub_cronista
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 12
puffish_skills skills unlock @s clases:cl_roleador cronista_1
puffish_skills skills unlock @s clases:cl_roleador cronista_2
puffish_skills skills unlock @s clases:cl_roleador cronista_3
puffish_skills skills unlock @s clases:cl_roleador cronista_4
tag @s remove clases_sync
scoreboard players set @s sub_cronista_roleador 4
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Cronista nivel 4", "color": "aqua"}
