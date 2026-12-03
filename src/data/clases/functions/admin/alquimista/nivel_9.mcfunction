tag @s add clases_sync
tag @s add sub_alquimista
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 246
puffish_skills skills unlock @s clases:cl_tecnico alquimista_1
puffish_skills skills unlock @s clases:cl_tecnico alquimista_2
puffish_skills skills unlock @s clases:cl_tecnico alquimista_3
puffish_skills skills unlock @s clases:cl_tecnico alquimista_4
puffish_skills skills unlock @s clases:cl_tecnico alquimista_5
puffish_skills skills unlock @s clases:cl_tecnico alquimista_6
puffish_skills skills unlock @s clases:cl_tecnico alquimista_7
puffish_skills skills unlock @s clases:cl_tecnico alquimista_8
puffish_skills skills unlock @s clases:cl_tecnico alquimista_9
tag @s remove clases_sync
scoreboard players set @s sub_alquimista_tecnico 9
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Alquimista nivel 9", "color": "aqua"}
