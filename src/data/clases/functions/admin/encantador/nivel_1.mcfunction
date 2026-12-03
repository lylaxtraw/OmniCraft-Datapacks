tag @s add clases_sync
tag @s add sub_encantador
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 1
puffish_skills skills unlock @s clases:cl_tecnico encantador_1
tag @s remove clases_sync
scoreboard players set @s sub_encantador_tecnico 1
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Encantador nivel 1", "color": "aqua"}
