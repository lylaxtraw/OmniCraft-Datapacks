tag @s add clases_sync
tag @s add sub_comandante
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 444
puffish_skills skills unlock @s clases:cl_luchador comandante_1
puffish_skills skills unlock @s clases:cl_luchador comandante_2
puffish_skills skills unlock @s clases:cl_luchador comandante_3
puffish_skills skills unlock @s clases:cl_luchador comandante_4
puffish_skills skills unlock @s clases:cl_luchador comandante_5
puffish_skills skills unlock @s clases:cl_luchador comandante_6
puffish_skills skills unlock @s clases:cl_luchador comandante_7
puffish_skills skills unlock @s clases:cl_luchador comandante_8
puffish_skills skills unlock @s clases:cl_luchador comandante_9
puffish_skills skills unlock @s clases:cl_luchador comandante_10
tag @s remove clases_sync
scoreboard players set @s sub_comandante_luchador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Comandante nivel 10", "color": "aqua"}
