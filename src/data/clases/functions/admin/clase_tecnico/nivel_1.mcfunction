tag @s add clases_sync
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills reset @s clases:cl_tecnico
scoreboard players set @s cl_tecnico 0
puffish_skills points set @s clases:cl_tecnico 1
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills skills unlock @s clases:cl_tecnico clase_1
scoreboard players set @s cl_tecnico 1
function clases:general/recalcular_jugador
tag @s remove clases_sync
