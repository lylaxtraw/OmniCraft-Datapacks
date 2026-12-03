tag @s add clases_sync
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills reset @s clases:cl_constructor
scoreboard players set @s cl_constructor 0
puffish_skills points set @s clases:cl_constructor 0
puffish_skills skills unlock @s clases:cl_constructor hub
scoreboard players set @s cl_constructor 0
function clases:general/recalcular_jugador
tag @s remove clases_sync
