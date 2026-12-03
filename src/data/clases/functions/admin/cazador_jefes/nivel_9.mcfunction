tag @s add clases_sync
tag @s add sub_cazador_jefes
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 246
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_1
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_2
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_3
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_4
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_5
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_6
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_7
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_8
puffish_skills skills unlock @s clases:cl_luchador cazador_jefes_9
tag @s remove clases_sync
scoreboard players set @s sub_cazador_jefes_luchador 9
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Cazador de jefes nivel 9", "color": "aqua"}
