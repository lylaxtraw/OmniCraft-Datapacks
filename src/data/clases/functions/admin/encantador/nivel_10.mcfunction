tag @s add clases_sync
tag @s add sub_encantador
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 444
puffish_skills skills unlock @s clases:cl_tecnico encantador_1
puffish_skills skills unlock @s clases:cl_tecnico encantador_2
puffish_skills skills unlock @s clases:cl_tecnico encantador_3
puffish_skills skills unlock @s clases:cl_tecnico encantador_4
puffish_skills skills unlock @s clases:cl_tecnico encantador_5
puffish_skills skills unlock @s clases:cl_tecnico encantador_6
puffish_skills skills unlock @s clases:cl_tecnico encantador_7
puffish_skills skills unlock @s clases:cl_tecnico encantador_8
puffish_skills skills unlock @s clases:cl_tecnico encantador_9
puffish_skills skills unlock @s clases:cl_tecnico encantador_10
tag @s remove clases_sync
scoreboard players set @s sub_encantador_tecnico 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Encantador nivel 10", "color": "aqua"}
