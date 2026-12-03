tag @s add clases_sync
tag @s add sub_alquimista
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 3
puffish_skills skills unlock @s clases:cl_tecnico alquimista_1
puffish_skills skills unlock @s clases:cl_tecnico alquimista_2
tag @s remove clases_sync
scoreboard players set @s sub_alquimista_tecnico 2
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Alquimista nivel 2", "color": "aqua"}
