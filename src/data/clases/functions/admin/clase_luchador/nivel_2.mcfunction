tag @s add clases_sync
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills reset @s clases:cl_luchador
scoreboard players set @s cl_luchador 0
puffish_skills points set @s clases:cl_luchador 3
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills skills unlock @s clases:cl_luchador clase_1
puffish_skills skills unlock @s clases:cl_luchador clase_2
scoreboard players set @s cl_luchador 2
function clases:general/recalcular_jugador
tag @s remove clases_sync
