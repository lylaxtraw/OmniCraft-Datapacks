tag @s add clases_sync
tag @s add sub_comandante
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 12
puffish_skills skills unlock @s clases:cl_luchador comandante_1
puffish_skills skills unlock @s clases:cl_luchador comandante_2
puffish_skills skills unlock @s clases:cl_luchador comandante_3
puffish_skills skills unlock @s clases:cl_luchador comandante_4
tag @s remove clases_sync
scoreboard players set @s sub_comandante_luchador 4
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Comandante nivel 4", "color": "aqua"}
