tag @s add clases_sync
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills reset @s clases:cl_roleador
scoreboard players set @s cl_roleador 0
puffish_skills points set @s clases:cl_roleador 12
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills skills unlock @s clases:cl_roleador clase_1
puffish_skills skills unlock @s clases:cl_roleador clase_2
puffish_skills skills unlock @s clases:cl_roleador clase_3
puffish_skills skills unlock @s clases:cl_roleador clase_4
scoreboard players set @s cl_roleador 4
function clases:general/recalcular_jugador
tag @s remove clases_sync
