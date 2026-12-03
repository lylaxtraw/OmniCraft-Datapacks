tag @s add clases_sync
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills reset @s clases:cl_roleador
scoreboard players set @s cl_roleador 0
puffish_skills points set @s clases:cl_roleador 1
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills skills unlock @s clases:cl_roleador clase_1
scoreboard players set @s cl_roleador 1
function clases:general/recalcular_jugador
tag @s remove clases_sync
