tag @s add clases_sync
tag @s add cl_terreneitor
puffish_skills category unlock @s clases:cl_terreneitor
puffish_skills skills reset @s clases:cl_terreneitor
scoreboard players set @s cl_terreneitor 0
puffish_skills points set @s clases:cl_terreneitor 0
puffish_skills skills unlock @s clases:cl_terreneitor hub
scoreboard players set @s cl_terreneitor 0
function clases:general/recalcular_jugador
tag @s remove clases_sync
