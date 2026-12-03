tag @s add clases_sync
tag @s add sub_healer
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 444
puffish_skills skills unlock @s clases:cl_luchador healer_1
puffish_skills skills unlock @s clases:cl_luchador healer_2
puffish_skills skills unlock @s clases:cl_luchador healer_3
puffish_skills skills unlock @s clases:cl_luchador healer_4
puffish_skills skills unlock @s clases:cl_luchador healer_5
puffish_skills skills unlock @s clases:cl_luchador healer_6
puffish_skills skills unlock @s clases:cl_luchador healer_7
puffish_skills skills unlock @s clases:cl_luchador healer_8
puffish_skills skills unlock @s clases:cl_luchador healer_9
puffish_skills skills unlock @s clases:cl_luchador healer_10
tag @s remove clases_sync
scoreboard players set @s sub_healer_luchador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Healer nivel 10", "color": "aqua"}
