tag @s add clases_sync
tag @s add sub_pvp
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 444
puffish_skills skills unlock @s clases:cl_luchador pvp_1
puffish_skills skills unlock @s clases:cl_luchador pvp_2
puffish_skills skills unlock @s clases:cl_luchador pvp_3
puffish_skills skills unlock @s clases:cl_luchador pvp_4
puffish_skills skills unlock @s clases:cl_luchador pvp_5
puffish_skills skills unlock @s clases:cl_luchador pvp_6
puffish_skills skills unlock @s clases:cl_luchador pvp_7
puffish_skills skills unlock @s clases:cl_luchador pvp_8
puffish_skills skills unlock @s clases:cl_luchador pvp_9
puffish_skills skills unlock @s clases:cl_luchador pvp_10
tag @s remove clases_sync
scoreboard players set @s sub_pvp_luchador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] PvP nivel 10", "color": "aqua"}
