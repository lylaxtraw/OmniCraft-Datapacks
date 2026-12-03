tag @s add clases_sync
tag @s add sub_asesino
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 1
puffish_skills skills unlock @s clases:cl_luchador asesino_1
tag @s remove clases_sync
scoreboard players set @s sub_asesino_luchador 1
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Asesino nivel 1", "color": "aqua"}
